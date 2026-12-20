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
    print("E2E OK");
}
