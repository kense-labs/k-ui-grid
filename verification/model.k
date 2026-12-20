import std;
import ui_grid from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for vw_i in 0..4 {
        for gap in 0..3 {
            for fw_i in 0..2 {
                for fr_i in 0..2 {
                    let vw = if vw_i == 0 { 0 } else if vw_i == 1 { 15 } else if vw_i == 2 { 40 } else { 100 };
                    let fw = if fw_i == 0 { 10 } else { 24 };
                    let fr1 = if fr_i == 0 { 1 } else { 2 };
                    var s = ui_grid::GridSpec { viewport_w: vw, gap: gap * 4, fixed_w: fw, fr1: fr1, fr2: 2 };
                    let usable = vw - 2 * (gap * 4) - fw;
                    let exp = vw > 0 && usable >= 0;
                    let r = ui_grid::resolve_tracks(s);
                    let post = if exp {
                        r.rc == 0 && r.t0 == fw && r.t1 >= 0 && r.t2 >= 0 && r.used_w == vw
                    } else {
                        r.rc > 0 && r.used_w == 0
                    };
                    law(idx, exp, r.ok, post);
                    idx += 1;
                }
            }
        }
    }
}
