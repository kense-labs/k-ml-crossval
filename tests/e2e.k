import std;
import ml_crossval from "..";

fn main() {
    let f0 = ml_crossval::split_folds(10, 3, 0);
    let f1 = ml_crossval::split_folds(10, 3, 1);
    let f2 = ml_crossval::split_folds(10, 3, 2);
    assert(f0.ok && f1.ok && f2.ok && (f0.val_count + f1.val_count + f2.val_count) == 10);
    assert(f0.val_start == 0 && f0.val_end == 4 && f1.val_start == 4 && f1.val_end == 7 && f2.val_start == 7 && f2.val_end == 10);

    let bad = ml_crossval::split_folds(10, 3, 3);
    assert(!bad.ok && bad.rc == 1);
    assert(ml_crossval::crossval_diagnostic(bad.rc) == "invalid n, k (2..n), or fold index (0..k-1)");
    print("E2E OK");
}
