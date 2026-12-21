namespace stats_bayes;

import std;
import .internal.stats_bayes_core;

struct BetaPosterior {
    ok:       bool = false,
    rc:       i64  = 0,
    alpha:    f64  = 0.0,
    beta:     f64  = 0.0,
    mean:     f64  = 0.0,
    variance: f64  = 0.0,
}

inline fn bayes_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "invalid prior parameters or binomial counts";
}

inline fn update_posterior(alpha: f64, beta: f64, successes: i64, trials: i64) -> BetaPosterior {
    if alpha <= 0.0 || beta <= 0.0 || trials < 0 || successes < 0 || successes > trials {
        return BetaPosterior { ok: false, rc: 1, .. };
    }
    let pa = alpha + (successes * 1.0);
    let pb = beta + ((trials - successes) * 1.0);
    return BetaPosterior {
        ok:       true,
        rc:       0,
        alpha:    pa,
        beta:     pb,
        mean:     pa / (pa + pb),
        variance: stats_bayes_core::beta_var(pa, pb),
    };
}
