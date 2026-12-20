namespace pixels_integral_core;

import std;

fn build_sat_4x4(grid: const i64[:]) -> i64[25] {
    var sat: i64[25] = [0; 25];
    for y in 1..5 {
        for x in 1..5 {
            let v = grid[(y - 1) * 4 + (x - 1)];
            sat[y * 5 + x] = v + sat[(y - 1) * 5 + x] + sat[y * 5 + (x - 1)] - sat[(y - 1) * 5 + (x - 1)];
        }
    }
    return sat;
}

fn query_sat_4x4(sat: const i64[:], x1: i64, y1: i64, x2: i64, y2: i64) -> i64 {
    let a = sat[(y2 + 1) * 5 + (x2 + 1)];
    let b = sat[y1 * 5 + (x2 + 1)];
    let c = sat[(y2 + 1) * 5 + x1];
    let d = sat[y1 * 5 + x1];
    return a - b - c + d;
}
