namespace nn_rnn_core;

import std;
import math;

inline fn tanh_stable(z: f64) -> f64 {
    if z > 20.0 { return 1.0; }
    if z < -20.0 { return -1.0; }
    let e2 = exp(2.0 * z);
    return (e2 - 1.0) / (e2 + 1.0);
}
