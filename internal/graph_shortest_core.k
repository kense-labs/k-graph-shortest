namespace graph_shortest_core;

import std;

inline fn has_negative(w: const i64[:], n: i64) -> bool {
    let lim = if n < 0 { 0 } else if n > 8 { 8 } else { n };
    var sign_bits: i64 = 0;
    for u in 0..lim {
        let base = u * 8;
        let row = w[base..base + lim];
        for v in 0..lim {
            sign_bits |= row[v];
        }
    }
    return sign_bits < 0;
}
