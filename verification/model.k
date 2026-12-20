import std;
import ml_crossval from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let ns = [2, 5, 10];
    for ni in 0..3 {
        let n = ns[ni];
        for f in -1..5 {
            let res = ml_crossval::split_folds(n, 3, f);
            let expected = n >= 3 && f >= 0 && f < 3;
            var post = !expected && res.rc == 1;
            if expected {
                var vc: i64 = 0;
                for i in 0..n { if res.is_val[i] { vc += 1; } }
                post = res.rc == 0 && vc == res.val_count && (res.train_count + res.val_count) == n && res.val_count > 0;
            }
            law(idx, expected, res.ok, post);
            idx += 1;
        }
    }
}
