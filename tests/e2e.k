import std;
import device_bluetooth from "..";

fn main() {
    var bt = device_bluetooth::BtAdapter { radio_on: true, paired: true, open_ch: 0 };
    let r = device_bluetooth::open_channel(bt, 5);
    assert(r.ok && r.channel == 5 && bt.open_ch == 5);

    bt.paired = false;
    let np = device_bluetooth::open_channel(bt, 6);
    assert(!np.ok && np.rc == 1);
    assert(device_bluetooth::bluetooth_diagnostic(np.rc) == "Bluetooth radio off or remote device not paired");
    assert(device_bluetooth::bluetooth_diagnostic(2) == "RFCOMM channel out of 1..30 range");
    assert(device_bluetooth::bluetooth_diagnostic(99) == "RFCOMM channel already open");
    bt.paired = true;
    let e2 = device_bluetooth::open_channel(bt, 0);
    assert(!e2.ok && e2.rc == 2);
    let e3 = device_bluetooth::open_channel(bt, 5);
    assert(!e3.ok && e3.rc == 3);
    print("E2E OK");
}
