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
    print("E2E OK");
}
