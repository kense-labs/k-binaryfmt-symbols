import std;
import binaryfmt_symbols from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let offs_arr = [0, 16];
    for oi in 0..2 {
        for b0 in 0..2 {
            for s0 in 0..4 {
                let offs = [offs_arr[oi], 2];
                let binds = [b0, 1];
                let shs = [s0, 1];
                let exp = offs_arr[oi] < 16 && s0 <= 2;
                let want_e = 1 + (if b0 == 1 && s0 > 0 { 1 } else { 0 });
                let r = binaryfmt_symbols::list_symbols(offs[..], binds[..], shs[..], 16, 2);
                let post = if exp { r.rc == 0 && r.exported == want_e } else { r.rc == 1 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
