namespace graph_shortest;

import std;
import .internal.graph_shortest_core;

struct PathResult {
    ok:        bool = false,
    rc:        i64  = 0,
    reachable: bool = false,
    distance:  i64  = -1,
}

fn shortest_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "source or destination node does not exist"; }
    return "negative edge weight unsupported by Dijkstra";
}

// w[u*8+v] == 0 means no edge, > 0 is weight, < 0 invalid
fn shortest_path(w: const i64[:], n: i64, src: i64, dst: i64) -> PathResult {
    if n <= 0 || n > 8 || w.len < 64 || src < 0 || src >= n || dst < 0 || dst >= n {
        return PathResult { ok: false, rc: 1, reachable: false, distance: -1 };
    }
    if graph_shortest_core::has_negative(w, n) {
        return PathResult { ok: false, rc: 2, reachable: false, distance: -1 };
    }
    let inf: i64 = 1000000;
    var dist: i64[8]  = [1000000; 8];
    var used: bool[8] = [false; 8];
    dist[src] = 0;
    for step in 0..n {
        var u: i64 = -1;
        for i in 0..n {
            if !used[i] && dist[i] < inf && (u == -1 || dist[i] < dist[u]) { u = i; }
        }
        if u == -1 { break; }
        used[u] = true;
        for v in 0..n {
            let wt = w[u * 8 + v];
            if wt > 0 {
                let nd = dist[u] + wt;
                if nd < dist[v] { dist[v] = nd; }
            }
        }
    }
    if dist[dst] >= inf {
        return PathResult { ok: true, rc: 0, reachable: false, distance: -1 };
    }
    return PathResult { ok: true, rc: 0, reachable: true, distance: dist[dst] };
}
