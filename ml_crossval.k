namespace ml_crossval;

import std;
import .internal.ml_crossval_core;

struct FoldSplit {
    ok:          bool     = false,
    rc:          i64      = 0,
    train_count: i64      = 0,
    val_count:   i64      = 0,
    val_start:   i64      = 0,
    val_end:     i64      = 0,
    is_val:      bool[64] = [false; 64],
}

inline fn crossval_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "invalid n, k (2..n), or fold index (0..k-1)";
}

inline fn split_folds(n: i64, k: i64, fold: i64) -> FoldSplit {
    if k < 2 || n < k || n > 64 || fold < 0 || fold >= k {
        return FoldSplit { ok: false, rc: 1, .. };
    }
    var vs: i64 = 0;
    var ve: i64 = 0;
    ml_crossval_core::fold_bounds(n, k, fold, vs, ve);
    var out = FoldSplit {
        ok:          true,
        rc:          0,
        train_count: n - (ve - vs),
        val_count:   ve - vs,
        val_start:   vs,
        val_end:     ve,
        ..
    };
    for i in vs..ve { out.is_val[i & 63] = true; }
    return out;
}
