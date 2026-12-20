namespace device_bluetooth_core;

import std;

fn rfcomm_channel_ok(ch: i64) -> bool {
    return ch >= 1 && ch <= 30;
}
