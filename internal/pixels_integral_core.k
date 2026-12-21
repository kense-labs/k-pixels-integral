namespace pixels_integral_core;

import std;

inline fn build_sat_4x4(grid: const i64[:]) -> i64[32] {
    var g: i64[16] = [0; 16];
    for i in 0..grid.len { g[i & 15] = grid[i]; }
    var sat: i64[32] = [0; 32];
    for y in 1..5 {
        let r0 = (y - 1) * 5;
        let r1 = y * 5;
        let gr = (y - 1) << 2;
        for x in 1..5 {
            let v = g[(gr + x - 1) & 15];
            sat[(r1 + x) & 31] = v + sat[(r0 + x) & 31] + sat[(r1 + x - 1) & 31] - sat[(r0 + x - 1) & 31];
        }
    }
    return sat;
}

inline fn query_sat_4x4(sat: const i64[32]&, x1: i64, y1: i64, x2: i64, y2: i64) -> i64 {
    let r2 = (y2 + 1) * 5;
    let r1 = y1 * 5;
    let a = sat[(r2 + x2 + 1) & 31];
    let b = sat[(r1 + x2 + 1) & 31];
    let c = sat[(r2 + x1) & 31];
    let d = sat[(r1 + x1) & 31];
    return a - b - c + d;
}
