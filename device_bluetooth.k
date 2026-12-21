namespace device_bluetooth;

import std;
import .internal.device_bluetooth_core;

struct BtAdapter {
    radio_on: bool = true,
    paired:   bool = true,
    open_ch:  i64  = 0,
}

struct RfcommResult {
    ok:      bool = false,
    rc:      i64  = 0,
    channel: i64  = 0,
}

inline fn bluetooth_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "Bluetooth radio off or remote device not paired"; }
    if rc == 2 { return "RFCOMM channel out of 1..30 range"; }
    return "RFCOMM channel already open";
}

inline fn open_channel(bt: BtAdapter&, channel: i64) -> RfcommResult {
    if !bt.radio_on || !bt.paired {
        return RfcommResult { ok: false, rc: 1, channel: 0 };
    }
    if !device_bluetooth_core::rfcomm_channel_ok(channel) {
        return RfcommResult { ok: false, rc: 2, channel: 0 };
    }
    if bt.open_ch == channel {
        return RfcommResult { ok: false, rc: 3, channel: bt.open_ch };
    }
    bt.open_ch = channel;
    return RfcommResult { ok: true, rc: 0, channel: channel };
}
