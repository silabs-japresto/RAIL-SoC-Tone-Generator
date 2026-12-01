/***************************************************************************//**
 * @file
 * @brief Constant tone / PN9 stream generator on the 40 BLE RF channels.
 ******************************************************************************/

#ifndef TONE_GENERATOR_H
#define TONE_GENERATOR_H

#include <stdbool.h>
#include <stdint.h>
#include "sl_rail.h"

// RF channel k is 2402 + 2 * k MHz (BLE 1 Mbps PHY channel plan).
#define TONE_NUM_CHANNELS          40u
#define TONE_CHANNEL_MHZ(ch)       (2402u + 2u * (ch))

// TX power applied at start-up, in deci-dBm.
#define TONE_DEFAULT_POWER_DDBM    0

typedef enum {
  TONE_MODE_CW = 0,   // Unmodulated carrier: a single narrow spike.
  TONE_MODE_PN9,      // PN9-modulated stream: about as wide as a BLE signal.
} tone_mode_t;

typedef enum {
  TONE_STATE_IDLE = 0,
  TONE_STATE_FIXED,   // Transmitting on one channel.
  TONE_STATE_SWEEP,   // Stepping through a channel range.
} tone_state_t;

typedef struct {
  tone_state_t state;
  tone_mode_t mode;
  uint8_t channel;            // Channel currently transmitting.
  uint8_t sweep_first;
  uint8_t sweep_last;
  uint32_t dwell_us;
  sl_rail_tx_power_t power_ddbm;   // Power actually applied by RAIL.
} tone_status_t;

/// Initialize with the RAIL handle created by sl_rail_util_init.
void tone_init(sl_rail_handle_t handle);

/// Transmit continuously on one channel.
sl_rail_status_t tone_start(uint8_t channel, tone_mode_t mode);

/// Step through first..last (inclusive, wrapping), dwell_us per channel.
sl_rail_status_t tone_start_sweep(uint8_t first, uint8_t last,
                                  uint32_t dwell_us, tone_mode_t mode);

/// Stop transmitting and idle the radio.
void tone_stop(void);

/// Set TX power in deci-dBm. Applied immediately, even while transmitting.
/// Returns the power RAIL actually applied (limited by PA and channel).
sl_rail_tx_power_t tone_set_power(sl_rail_tx_power_t power_ddbm);

/// Advance the sweep and run pending calibrations. Call from the main loop.
void tone_process(void);

/// Called from the RAIL event callback (ISR context).
void tone_on_rail_event(sl_rail_events_t events);

void tone_get_status(tone_status_t *status);

#endif // TONE_GENERATOR_H
