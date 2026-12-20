import std;
import math;
import stats_bayes from "..";

fn main() {
    let r = stats_bayes::update_posterior(1.0, 1.0, 3, 4);
    assert(r.ok && abs(r.alpha - 4.0) < 1.0e-12 && abs(r.beta - 2.0) < 1.0e-12 && abs(r.mean - (2.0 / 3.0)) < 1.0e-12);

    let bad = stats_bayes::update_posterior(1.0, 1.0, 5, 4);
    assert(!bad.ok && bad.rc == 1);
    assert(stats_bayes::bayes_diagnostic(bad.rc) == "invalid prior parameters or binomial counts");

    let all_s = stats_bayes::update_posterior(2.0, 2.0, 4, 4);
    assert(all_s.ok && abs(all_s.mean - 0.75) < 1.0e-12 && all_s.variance > 0.0);
    print("E2E OK");
}
