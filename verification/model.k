import std;
import math;
import nn_rnn from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let hds = [0, 1, 2, 4];
    for hi in 0..4 {
        let hd = hds[hi];
        for sign in 0..2 {
            let hh = if hd < 1 { 1 } else { hd };
            var x:  f64[>..] = [if sign == 1 { 1.0 } else { -1.0 }];
            var hp: f64[>..] = [];
            var wx: f64[>..] = [];
            var wh: f64[>..] = [];
            var b:  f64[>..] = [];
            for i in 0..hh { hp.push(0.0); wx.push(1.0); b.push(0.0); }
            for i in 0..(hh * hh) { wh.push(0.1); }
            let res = nn_rnn::advance_state(x[..], hp[..], wx[..], wh[..], b[..], hd, 1);
            let expected = hd >= 1 && hd <= 4;
            let post = if expected {
                res.rc == 0 && abs(res.h[0]) <= 1.0 && (sign == 1 && res.h[0] > 0.0 || sign == 0 && res.h[0] < 0.0)
            } else {
                res.rc == 1
            };
            law(idx, expected, res.ok, post);
            idx += 1;
        }
    }
}
