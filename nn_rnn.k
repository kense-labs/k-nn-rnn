namespace nn_rnn;

import std;
import math;
import .internal.nn_rnn_core;

struct RnnState {
    ok:    bool   = false,
    rc:    i64    = 0,
    h_dim: i64    = 0,
    h:     f64[4] = [0.0; 4],
}

inline fn rnn_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid hidden or input dimension (1..4)"; }
    return "weight or state vector length mismatch";
}

inline fn advance_state(x: const f64[:], h_prev: const f64[:], wx: const f64[:], wh: const f64[:], b: const f64[:], h_dim: i64, x_dim: i64) -> RnnState {
    if h_dim < 1 || h_dim > 4 || x_dim < 1 || x_dim > 4 {
        return RnnState { ok: false, rc: 1, .. };
    }
    if x.len != x_dim || h_prev.len != h_dim || wx.len != h_dim * x_dim || wh.len != h_dim * h_dim || b.len != h_dim {
        return RnnState { ok: false, rc: 2, .. };
    }
    var lwx: f64[16] = [0.0; 16];
    var lwh: f64[16] = [0.0; 16];
    for idx in 0..wx.len { lwx[idx & 15] = wx[idx]; }
    for idx in 0..wh.len { lwh[idx & 15] = wh[idx]; }
    var out = RnnState { ok: true, rc: 0, h_dim: h_dim, .. };
    for i in 0..h_dim {
        let ix = i * x_dim;
        let ih = i * h_dim;
        var pre = b[i];
        for j in 0..x_dim { pre += lwx[(ix + j) & 15] * x[j]; }
        for j in 0..h_dim { pre += lwh[(ih + j) & 15] * h_prev[j]; }
        out.h[i] = nn_rnn_core::tanh_stable(pre);
    }
    return out;
}
