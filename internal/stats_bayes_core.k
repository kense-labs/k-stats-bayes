namespace stats_bayes_core;

import std;

inline fn beta_var(a: f64, b: f64) -> f64 {
    let s = a + b;
    return (a * b) / (s * s * (s + 1.0));
}
