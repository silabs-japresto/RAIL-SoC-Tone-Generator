/***************************************************************************//**
 * @file
 * @brief Constant tone / PN9 stream generator on the 40 BLE RF channels.
 *
 * The sl_rail_util_init instance "inst0" is configured for the BLE 1 Mbps PHY
 * (see the .slcp), so RAIL channel k is 2402 + 2 * k MHz. That's the same
 * channel plan the channel scanner uses, so channel numbers match on both
 * kits.
 *
 * sl_rail_start_tx_stream() transmits until it's stopped. To change channel,
 * stop the stream and start it again on the new channel.
 ******************************************************************************/

#include "sl_simple_led_instances.h"
#include "tone_generator.h"

static sl_rail_handle_t rail_handle;
static tone_status_t status;
static sl_rail_time_t next_hop_time;
static volatile bool cal_needed = false;

static sl_rail_stream_mode_t stream_mode(tone_mode_t mode)
{
  return (mode == TONE_MODE_PN9) ? SL_RAIL_STREAM_PN9_STREAM
         : SL_RAIL_STREAM_CARRIER_WAVE;
}

static void run_pending_calibration(void)
{
  if (cal_needed) {
    cal_needed = false;
    (void)sl_rail_calibrate(rail_handle, NULL, SL_RAIL_CAL_ALL_PENDING);
  }
}

static sl_rail_status_t start_stream(uint8_t channel, tone_mode_t mode)
{
  (void)sl_rail_stop_tx_stream(rail_handle);
  run_pending_calibration();

  sl_rail_status_t rc = sl_rail_start_tx_stream(rail_handle, channel,
                                                stream_mode(mode),
                                                SL_RAIL_TX_OPTIONS_DEFAULT);
  if (rc == SL_RAIL_STATUS_NO_ERROR) {
    status.channel = channel;
    status.mode = mode;
    // Some channels have a lower power limit, so read back what's applied.
    status.power_ddbm = sl_rail_get_tx_power_dbm(rail_handle);
    sl_led_turn_on(SL_SIMPLE_LED_INSTANCE(0));
  } else {
    status.state = TONE_STATE_IDLE;
    sl_led_turn_off(SL_SIMPLE_LED_INSTANCE(0));
  }
  return rc;
}

void tone_init(sl_rail_handle_t handle)
{
  rail_handle = handle;
  status.state = TONE_STATE_IDLE;
  status.mode = TONE_MODE_CW;
  status.channel = 0;
  status.power_ddbm = TONE_DEFAULT_POWER_DDBM;

  (void)sl_rail_config_events(rail_handle, SL_RAIL_EVENTS_ALL, SL_RAIL_EVENT_CAL_NEEDED);
  (void)tone_set_power(TONE_DEFAULT_POWER_DDBM);
}

sl_rail_status_t tone_start(uint8_t channel, tone_mode_t mode)
{
  if (channel >= TONE_NUM_CHANNELS) {
    return SL_RAIL_STATUS_INVALID_PARAMETER;
  }
  status.state = TONE_STATE_FIXED;
  return start_stream(channel, mode);
}

sl_rail_status_t tone_start_sweep(uint8_t first, uint8_t last,
                                  uint32_t dwell_us, tone_mode_t mode)
{
  if (first >= TONE_NUM_CHANNELS || last >= TONE_NUM_CHANNELS || dwell_us == 0) {
    return SL_RAIL_STATUS_INVALID_PARAMETER;
  }
  status.state = TONE_STATE_SWEEP;
  status.sweep_first = first;
  status.sweep_last = last;
  status.dwell_us = dwell_us;
  next_hop_time = sl_rail_get_time(rail_handle) + dwell_us;
  return start_stream(first, mode);
}

void tone_stop(void)
{
  (void)sl_rail_stop_tx_stream(rail_handle);
  status.state = TONE_STATE_IDLE;
  sl_led_turn_off(SL_SIMPLE_LED_INSTANCE(0));
}

sl_rail_tx_power_t tone_set_power(sl_rail_tx_power_t power_ddbm)
{
  (void)sl_rail_set_tx_power_dbm(rail_handle, power_ddbm);
  status.power_ddbm = sl_rail_get_tx_power_dbm(rail_handle);
  return status.power_ddbm;
}

void tone_process(void)
{
  if (status.state != TONE_STATE_SWEEP) {
    // Calibrate between transmissions only; don't interrupt a fixed tone.
    if (status.state == TONE_STATE_IDLE) {
      run_pending_calibration();
    }
    return;
  }

  sl_rail_time_t now = sl_rail_get_time(rail_handle);
  if ((int32_t)(now - next_hop_time) < 0) {
    return;
  }
  next_hop_time += status.dwell_us;
  if ((int32_t)(now - next_hop_time) >= 0) {
    // Fell behind (e.g. a very short dwell): resynchronize.
    next_hop_time = now + status.dwell_us;
  }

  uint8_t next;
  if (status.sweep_first <= status.sweep_last) {
    next = (status.channel >= status.sweep_last || status.channel < status.sweep_first)
           ? status.sweep_first : status.channel + 1;
  } else {
    // Wrapping range, e.g. 35..4 = 35, 36, ..., 39, 0, ..., 4.
    next = (status.channel == status.sweep_last) ? status.sweep_first
           : (uint8_t)((status.channel + 1) % TONE_NUM_CHANNELS);
  }
  (void)start_stream(next, status.mode);
}

void tone_on_rail_event(sl_rail_events_t events)
{
  if (events & SL_RAIL_EVENT_CAL_NEEDED) {
    cal_needed = true;
  }
}

void tone_get_status(tone_status_t *out)
{
  *out = status;
}
