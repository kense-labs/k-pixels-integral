namespace pixels_integral;

import std;
import .internal.pixels_integral_core;

struct IntegralResult {
    ok:          bool = false,
    rc:          i64  = 0,
    area_sum:    i64  = 0,
    pixel_count: i64  = 0,
}

inline fn integral_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_grid_length"; }
    if rc == 2 { return "invalid_query_rect"; }
    return "unknown_error";
}

inline fn prefix_area(grid: const i64[:], x1: i64, y1: i64, x2: i64, y2: i64) -> IntegralResult {
    if grid.len != 16 {
        return IntegralResult { ok: false, rc: 1, .. };
    }
    if x1 < 0 || y1 < 0 || x2 >= 4 || y2 >= 4 || x2 < x1 || y2 < y1 {
        return IntegralResult { ok: false, rc: 2, .. };
    }
    let sat = pixels_integral_core::build_sat_4x4(grid);
    let total = pixels_integral_core::query_sat_4x4(sat, x1, y1, x2, y2);
    let cnt = (x2 - x1 + 1) * (y2 - y1 + 1);
    return IntegralResult { ok: true, rc: 0, area_sum: total, pixel_count: cnt };
}
