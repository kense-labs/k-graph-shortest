import std;
import graph_shortest from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for w02 in 0..3 {
        for w01 in 0..3 {
            for neg in 0..2 {
                for dst in 0..4 {
                    if neg == 1 && (w02 > 0 || w01 > 0) { continue; }
                    var w: i64[64] = [0; 64];
                    w[0 * 8 + 1] = if neg == 1 { -1 } else { w01 * 2 };
                    w[1 * 8 + 2] = 3;
                    w[0 * 8 + 2] = w02 * 4;
                    let exp = dst < 3 && neg == 0;
                    var wreach = false;
                    var wdist: i64 = -1;
                    if exp {
                        if dst == 0 { wreach = true; wdist = 0; }
                        else if dst == 1 {
                            if w01 > 0 { wreach = true; wdist = w01 * 2; }
                        } else {
                            let d_dir = if w02 > 0 { w02 * 4 } else { 999 };
                            let d_via = if w01 > 0 { w01 * 2 + 3 } else { 999 };
                            let b = if d_dir < d_via { d_dir } else { d_via };
                            if b < 999 { wreach = true; wdist = b; }
                        }
                    }
                    let r = graph_shortest::shortest_path(w[..], 3, 0, dst);
                    let post = if exp { r.rc == 0 && r.reachable == wreach && r.distance == wdist } else { r.rc > 0 && !r.reachable };
                    law(idx, exp, r.ok, post);
                    idx += 1;
                }
            }
        }
    }
}
