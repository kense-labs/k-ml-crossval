namespace ml_crossval_core;

import std;

inline fn fold_bounds(n: i64, k: i64, fold: i64, start: i64&, end: i64&) {
    let base = n / k;
    let rem = n % k;
    start = fold * base + (if fold < rem { fold } else { rem });
    let size = base + (if fold < rem { 1 } else { 0 });
    end = start + size;
}
