import std;
import math;
import nn_rnn from "..";

fn main() {
    let x = [1.0, 0.5];
    let hp = [0.0, 0.0];
    let wx = [1.0, 0.0, 0.0, 1.0];
    let wh = [0.5, 0.0, 0.0, 0.5];
    let b = [0.0, 0.0];
    let r = nn_rnn::advance_state(x[..], hp[..], wx[..], wh[..], b[..], 2, 2);
    assert(r.ok && r.h[0] > 0.7 && r.h[0] < 0.8 && abs(r.h[1]) < 1.0);

    let bad = nn_rnn::advance_state(x[..], hp[..], wx[..], wh[..], b[..], 0, 2);
    assert(!bad.ok && bad.rc == 1);
    assert(nn_rnn::rnn_diagnostic(bad.rc) == "invalid hidden or input dimension (1..4)");

    let b2 = nn_rnn::advance_state(x[..], hp[..], wx[..], wh[..], b[..], 2, 3);
    assert(!b2.ok && b2.rc == 2);
    assert(nn_rnn::rnn_diagnostic(0) == "ok");
    assert(nn_rnn::rnn_diagnostic(2) == "weight or state vector length mismatch");
    print("E2E OK");
}
