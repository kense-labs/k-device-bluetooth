import std;
import device_bluetooth from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let chs = [0, 1, 5, 30, 31];
    for rad in 0..2 {
        for prd in 0..2 {
            for ci in 0..5 {
                let ch = chs[ci];
                var bt = device_bluetooth::BtAdapter { radio_on: rad == 1, paired: prd == 1, open_ch: 5 };
                let exp = rad == 1 && prd == 1 && ch >= 1 && ch <= 30 && ch != 5;
                let r = device_bluetooth::open_channel(bt, ch);
                let post = if exp { r.rc == 0 && bt.open_ch == ch } else { r.rc > 0 && bt.open_ch == 5 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
