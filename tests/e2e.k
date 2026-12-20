import std;
import graph_shortest from "..";

fn main() {
    var w: i64[64] = [0; 64];
    w[0 * 8 + 1] = 2; w[1 * 8 + 2] = 3; w[0 * 8 + 2] = 10;
    let r = graph_shortest::shortest_path(w[..], 3, 0, 2);
    assert(r.ok && r.reachable && r.distance == 5);

    let bad = graph_shortest::shortest_path(w[..], 3, 0, 9);
    assert(!bad.ok && bad.rc == 1);
    assert(graph_shortest::shortest_diagnostic(bad.rc) == "source or destination node does not exist");
    // diagnostic coverage
    assert(graph_shortest::shortest_diagnostic(0) == "ok");
    assert(graph_shortest::shortest_diagnostic(1) == "source or destination node does not exist");
    assert(graph_shortest::shortest_diagnostic(99) == "negative edge weight unsupported by Dijkstra");
    assert(graph_shortest::shortest_diagnostic(-1) == "negative edge weight unsupported by Dijkstra");
    // edge coverage
    var w_neg: i64[64] = [0; 64];
    w_neg[0 * 8 + 1] = -2;
    let e_neg = graph_shortest::shortest_path(w_neg[..], 3, 0, 1);
    assert(!e_neg.ok && e_neg.rc == 2);
    var w_disc: i64[64] = [0; 64];
    let r_unr = graph_shortest::shortest_path(w_disc[..], 3, 0, 2);
    assert(r_unr.ok && !r_unr.reachable && r_unr.distance == -1);
    print("E2E OK");
}
