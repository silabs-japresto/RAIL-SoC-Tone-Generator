/***************************************************************************//**
 * @file
 * @brief Line-based serial command interface for the tone generator.
 *
 * Commands are plain text lines over the VCOM port (115200 8N1), ended with
 * CR or LF. Every command answers with a single line that starts with "OK" or
 * "ERR", so scripts can drive it easily. Type "help" for the list.
 *
 * A channel argument can be written as:
 *   17      RF channel 0..39 (2402 + 2 * k MHz)
 *   b12     BLE channel index 0..39 (37/38/39 are advertising channels)
 *   2440    frequency in MHz (2402..2480, even)
 ******************************************************************************/

#include <ctype.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "sl_iostream.h"
#include "tone_generator.h"
#include "app_cli.h"

#define CLI_LINE_MAX      64
#define CLI_MAX_ARGS      6
#define WIFI_DWELL_US     1000u   // Hop period used to imitate a Wi-Fi channel.

static char line[CLI_LINE_MAX];
static size_t line_len = 0;

static void print_prompt(void)
{
  printf("> ");
  fflush(stdout);
}

static void print_ddbm(sl_rail_tx_power_t ddbm)
{
  int v = ddbm;
  printf("%s%d.%d dBm", (v < 0) ? "-" : "", abs(v) / 10, abs(v) % 10);
}

static uint8_t ble_to_rf(uint8_t ble)
{
  if (ble == 37) {
    return 0;
  } else if (ble == 38) {
    return 12;
  } else if (ble == 39) {
    return 39;
  }
  return (ble <= 10) ? (uint8_t)(ble + 1) : (uint8_t)(ble + 2);
}

static uint8_t rf_to_ble(uint8_t rf)
{
  if (rf == 0) {
    return 37;
  } else if (rf == 12) {
    return 38;
  } else if (rf == 39) {
    return 39;
  }
  return (rf < 12) ? (uint8_t)(rf - 1) : (uint8_t)(rf - 2);
}

// Parse an integer. Returns false if the text isn't a complete number.
static bool parse_long(const char *s, long *out)
{
  char *end;
  if (s == NULL || *s == '\0') {
    return false;
  }
  *out = strtol(s, &end, 10);
  return *end == '\0';
}

// Parse a channel argument (see the file header). Returns false if invalid.
static bool parse_channel(const char *s, uint8_t *rf)
{
  long v;
  if (s != NULL && (s[0] == 'b' || s[0] == 'B')) {
    if (!parse_long(s + 1, &v) || v < 0 || v > 39) {
      return false;
    }
    *rf = ble_to_rf((uint8_t)v);
    return true;
  }
  if (!parse_long(s, &v)) {
    return false;
  }
  if (v >= 0 && v < (long)TONE_NUM_CHANNELS) {
    *rf = (uint8_t)v;
    return true;
  }
  if (v >= 2402 && v <= 2480 && (v % 2) == 0) {
    *rf = (uint8_t)((v - 2402) / 2);
    return true;
  }
  return false;
}

// Parse a power in dBm with up to one decimal ("10", "-5.5") to deci-dBm.
static bool parse_power(const char *s, sl_rail_tx_power_t *ddbm)
{
  long whole = 0;
  long tenths = 0;
  bool negative = false;

  if (s == NULL || *s == '\0') {
    return false;
  }
  if (*s == '-' || *s == '+') {
    negative = (*s == '-');
    s++;
  }
  if (!isdigit((unsigned char)*s)) {
    return false;
  }
  while (isdigit((unsigned char)*s)) {
    whole = whole * 10 + (*s++ - '0');
    if (whole > 1000) {
      return false;
    }
  }
  if (*s == '.') {
    s++;
    if (!isdigit((unsigned char)*s)) {
      return false;
    }
    tenths = *s++ - '0';
    while (isdigit((unsigned char)*s)) {
      s++;   // Ignore further digits.
    }
  }
  if (*s != '\0') {
    return false;
  }
  long v = whole * 10 + tenths;
  *ddbm = (sl_rail_tx_power_t)(negative ? -v : v);
  return true;
}

static bool parse_mode(const char *s, tone_mode_t *mode)
{
  if (s == NULL || strcmp(s, "cw") == 0 || strcmp(s, "tone") == 0) {
    *mode = TONE_MODE_CW;
    return true;
  }
  if (strcmp(s, "pn9") == 0) {
    *mode = TONE_MODE_PN9;
    return true;
  }
  return false;
}

static const char *mode_name(tone_mode_t mode)
{
  return (mode == TONE_MODE_PN9) ? "pn9" : "cw";
}

static void print_channel(uint8_t rf)
{
  printf("RF %u (BLE %u, %u MHz)", (unsigned)rf, (unsigned)rf_to_ble(rf),
         (unsigned)TONE_CHANNEL_MHZ(rf));
}

static void report_start(sl_rail_status_t rc)
{
  if (rc != SL_RAIL_STATUS_NO_ERROR) {
    printf("ERR RAIL status %d\r\n", (int)rc);
  }
}

static void cmd_help(void)
{
  printf("OK commands:\r\n"
         "  tone <ch>                         unmodulated carrier (narrow spike)\r\n"
         "  pn9 <ch>                          PN9-modulated stream (~BLE width)\r\n"
         "  sweep <first> <last> <dwell_ms> [cw|pn9]\r\n"
         "                                    step through a channel range\r\n"
         "  wifi <1-13>                       imitate a 20 MHz Wi-Fi channel\r\n"
         "  zigbee <11-26>                    imitate an 802.15.4 channel (PN9)\r\n"
         "  power <dBm>                       set TX power, e.g. 0, 10, -5.5\r\n"
         "  stop                              stop transmitting\r\n"
         "  status                            show the current state\r\n"
         "  <ch> = RF 0-39 | b<BLE index> | <MHz>, e.g. 17, b15, 2436\r\n");
}

static void cmd_status(void)
{
  tone_status_t st;
  tone_get_status(&st);
  printf("OK ");
  switch (st.state) {
    case TONE_STATE_FIXED:
      printf("%s on ", mode_name(st.mode));
      print_channel(st.channel);
      break;
    case TONE_STATE_SWEEP:
      printf("sweep %s RF %u..%u dwell %lu us, now ", mode_name(st.mode),
             (unsigned)st.sweep_first, (unsigned)st.sweep_last,
             (unsigned long)st.dwell_us);
      print_channel(st.channel);
      break;
    default:
      printf("idle");
      break;
  }
  printf(", power ");
  print_ddbm(st.power_ddbm);
  printf("\r\n");
}

static void cmd_fixed(int argc, char **argv, tone_mode_t mode)
{
  uint8_t rf;
  if (argc != 2 || !parse_channel(argv[1], &rf)) {
    printf("ERR usage: %s <ch>\r\n", argv[0]);
    return;
  }
  sl_rail_status_t rc = tone_start(rf, mode);
  if (rc == SL_RAIL_STATUS_NO_ERROR) {
    tone_status_t st;
    tone_get_status(&st);
    printf("OK %s on ", mode_name(mode));
    print_channel(rf);
    printf(" at ");
    print_ddbm(st.power_ddbm);
    printf("\r\n");
  }
  report_start(rc);
}

static void cmd_sweep(int argc, char **argv)
{
  uint8_t first, last;
  long dwell_ms;
  tone_mode_t mode;
  if (argc < 4 || argc > 5
      || !parse_channel(argv[1], &first) || !parse_channel(argv[2], &last)
      || !parse_long(argv[3], &dwell_ms) || dwell_ms < 1 || dwell_ms > 600000
      || !parse_mode(argc == 5 ? argv[4] : NULL, &mode)) {
    printf("ERR usage: sweep <first> <last> <dwell_ms 1-600000> [cw|pn9]\r\n");
    return;
  }
  sl_rail_status_t rc = tone_start_sweep(first, last, (uint32_t)dwell_ms * 1000u, mode);
  if (rc == SL_RAIL_STATUS_NO_ERROR) {
    printf("OK sweep %s RF %u..%u, %ld ms per channel\r\n", mode_name(mode),
           (unsigned)first, (unsigned)last, dwell_ms);
  }
  report_start(rc);
}

static void cmd_wifi(int argc, char **argv)
{
  long ch;
  if (argc != 2 || !parse_long(argv[1], &ch) || ch < 1 || ch > 13) {
    printf("ERR usage: wifi <1-13>\r\n");
    return;
  }
  // 20 MHz wide, centred on 2407 + 5 * ch MHz. Hop a PN9 stream across the
  // RF channels inside that band so the whole band shows energy.
  long center = 2407 + 5 * ch;
  long lo = center - 9;   // Keep the hop inside the band edges.
  long hi = center + 9;
  uint8_t first = (uint8_t)((lo - 2402 + 1) / 2);
  uint8_t last = (uint8_t)((hi - 2402) / 2);
  if (last >= TONE_NUM_CHANNELS) {
    last = TONE_NUM_CHANNELS - 1;
  }
  sl_rail_status_t rc = tone_start_sweep(first, last, WIFI_DWELL_US, TONE_MODE_PN9);
  if (rc == SL_RAIL_STATUS_NO_ERROR) {
    printf("OK wifi %ld (%ld MHz): pn9 hop RF %u..%u (%u-%u MHz), %u us per channel\r\n",
           ch, center, (unsigned)first, (unsigned)last,
           (unsigned)TONE_CHANNEL_MHZ(first), (unsigned)TONE_CHANNEL_MHZ(last),
           (unsigned)WIFI_DWELL_US);
  }
  report_start(rc);
}

static void cmd_zigbee(int argc, char **argv)
{
  long ch;
  if (argc != 2 || !parse_long(argv[1], &ch) || ch < 11 || ch > 26) {
    printf("ERR usage: zigbee <11-26>\r\n");
    return;
  }
  // 802.15.4 channel n is at 2405 + 5 * (n - 11) MHz. Use the nearest RF
  // channel: always 1 MHz off, since RF channels are on even MHz.
  long mhz = 2405 + 5 * (ch - 11);
  uint8_t rf = (uint8_t)((mhz - 2402 + 1) / 2);
  if (rf >= TONE_NUM_CHANNELS) {
    rf = TONE_NUM_CHANNELS - 1;
  }
  sl_rail_status_t rc = tone_start(rf, TONE_MODE_PN9);
  if (rc == SL_RAIL_STATUS_NO_ERROR) {
    printf("OK zigbee %ld (%ld MHz): pn9 on ", ch, mhz);
    print_channel(rf);
    printf("\r\n");
  }
  report_start(rc);
}

static void cmd_power(int argc, char **argv)
{
  sl_rail_tx_power_t ddbm;
  if (argc != 2 || !parse_power(argv[1], &ddbm)) {
    printf("ERR usage: power <dBm>, e.g. power 0 or power -5.5\r\n");
    return;
  }
  sl_rail_tx_power_t applied = tone_set_power(ddbm);
  printf("OK power ");
  print_ddbm(applied);
  if (applied != ddbm) {
    printf(" (requested ");
    print_ddbm(ddbm);
    printf(", nearest setting the PA supports)");
  }
  printf("\r\n");
}

static void run_command(char *text)
{
  char *argv[CLI_MAX_ARGS];
  int argc = 0;

  for (char *tok = strtok(text, " \t"); tok != NULL && argc < CLI_MAX_ARGS;
       tok = strtok(NULL, " \t")) {
    for (char *c = tok; *c; c++) {
      *c = (char)tolower((unsigned char)*c);
    }
    argv[argc++] = tok;
  }
  if (argc == 0) {
    return;
  }

  if (strcmp(argv[0], "help") == 0 || strcmp(argv[0], "?") == 0) {
    cmd_help();
  } else if (strcmp(argv[0], "tone") == 0 || strcmp(argv[0], "cw") == 0) {
    cmd_fixed(argc, argv, TONE_MODE_CW);
  } else if (strcmp(argv[0], "pn9") == 0) {
    cmd_fixed(argc, argv, TONE_MODE_PN9);
  } else if (strcmp(argv[0], "sweep") == 0) {
    cmd_sweep(argc, argv);
  } else if (strcmp(argv[0], "wifi") == 0) {
    cmd_wifi(argc, argv);
  } else if (strcmp(argv[0], "zigbee") == 0) {
    cmd_zigbee(argc, argv);
  } else if (strcmp(argv[0], "power") == 0) {
    cmd_power(argc, argv);
  } else if (strcmp(argv[0], "stop") == 0) {
    tone_stop();
    printf("OK stopped\r\n");
  } else if (strcmp(argv[0], "status") == 0) {
    cmd_status();
  } else {
    printf("ERR unknown command '%s', type help\r\n", argv[0]);
  }
}

void app_cli_init(void)
{
  printf("\r\nRAIL tone generator ready (RF channel k = 2402 + 2k MHz). Type help.\r\n");
  print_prompt();
}

void app_cli_process(void)
{
  char c;
  size_t n;

  // Non-blocking read: returns immediately when no byte is pending.
  while (sl_iostream_read(SL_IOSTREAM_STDIN, &c, 1, &n) == SL_STATUS_OK && n == 1) {
    if (c == '\r' || c == '\n') {
      if (line_len == 0) {
        continue;   // Ignore the LF of a CRLF pair and empty lines.
      }
      printf("\r\n");
      line[line_len] = '\0';
      run_command(line);
      line_len = 0;
      print_prompt();
    } else if (c == '\b' || c == 0x7F) {
      if (line_len > 0) {
        line_len--;
        printf("\b \b");
        fflush(stdout);
      }
    } else if (isprint((unsigned char)c) && line_len < CLI_LINE_MAX - 1) {
      line[line_len++] = c;
      putchar(c);   // Echo for interactive terminals.
      fflush(stdout);
    }
  }
}
