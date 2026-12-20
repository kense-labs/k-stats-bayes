import std;
import math;
import stats_bayes from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let alphas = [0.0, 1.0, 2.0];
    for ai in 0..3 {
        let a = alphas[ai];
        for s in 0..5 {
            let res = stats_bayes::update_posterior(a, 1.0, s, 3);
            let exp = a > 0.0 && s <= 3;
            let post = if exp {
                res.rc == 0 && res.mean > 0.0 && res.mean < 1.0 && res.variance > 0.0 && abs(res.alpha - (a + s * 1.0)) < 1.0e-12
            } else {
                res.rc == 1
            };
            law(idx, exp, res.ok, post);
            idx += 1;
        }
    }
}
