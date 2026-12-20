namespace graph_shortest_core;

import std;

fn has_negative(w: const i64[:], n: i64) -> bool {
    for u in 0..n {
        for v in 0..n {
            if w[u * 8 + v] < 0 { return true; }
        }
    }
    return false;
}
