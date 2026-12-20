import std;
import pixels_integral from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let g: i64[16] = [2; 16];
    for x1 in 0..3 {
        for x2 in 0..4 {
            for y2 in 0..2 {
                let res = pixels_integral::prefix_area(g[..], x1, 0, x2, y2);
                let exp = x2 >= x1;
                let cnt = (x2 - x1 + 1) * (y2 + 1);
                let post = if exp {
                    res.rc == 0 && res.pixel_count == cnt && res.area_sum == cnt * 2
                } else {
                    res.rc > 0 && res.pixel_count == 0
                };
                law(idx, exp, res.ok, post);
                idx += 1;
            }
        }
    }
}
