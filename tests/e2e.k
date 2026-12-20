import std;
import pixels_integral from "..";

fn main() {
    let g: i64[16] = [
        1, 2, 3, 4,
        5, 6, 7, 8,
        9, 10, 11, 12,
        13, 14, 15, 16,
    ];
    let r = pixels_integral::prefix_area(g[..], 1, 1, 1, 1);
    assert(r.ok && r.rc == 0 && r.area_sum == 6 && r.pixel_count == 1);

    let e = pixels_integral::prefix_area(g[..], 2, 0, 1, 2);
    assert(!e.ok && e.rc == 2);
    assert(pixels_integral::integral_diagnostic(e.rc) == "invalid_query_rect");

    let full = pixels_integral::prefix_area(g[..], 0, 0, 3, 3);
    assert(full.ok && full.area_sum == 136 && full.pixel_count == 16);
    assert(pixels_integral::integral_diagnostic(0) == "ok");
    assert(pixels_integral::integral_diagnostic(1) == "invalid_grid_length");
    assert(pixels_integral::integral_diagnostic(2) == "invalid_query_rect");
    assert(pixels_integral::integral_diagnostic(99) == "unknown_error");
    let cov_s: i64[2] = [1, 2];
    let cov_e1 = pixels_integral::prefix_area(cov_s[..], 0, 0, 1, 1);
    assert(!cov_e1.ok && cov_e1.rc == 1);
    print("E2E OK");
}
