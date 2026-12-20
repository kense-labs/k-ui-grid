import std;
import ui_grid from "..";

fn main() {
    var s = ui_grid::GridSpec { viewport_w: 118, gap: 4, fixed_w: 20, fr1: 1, fr2: 2 };
    let r = ui_grid::resolve_tracks(s);
    assert(r.ok && r.rc == 0 && r.t0 == 20 && r.t1 == 30 && r.t2 == 60 && r.used_w == 118);

    var narrow = ui_grid::GridSpec { viewport_w: 16, gap: 4, fixed_w: 20, fr1: 1, fr2: 1 };
    let e = ui_grid::resolve_tracks(narrow);
    assert(!e.ok && e.rc == 2);
    assert(ui_grid::grid_diagnostic(e.rc) == "grid_space_exhausted");

    var iso = ui_grid::GridSpec { viewport_w: 60, gap: 0, fixed_w: 0, fr1: 1, fr2: 1 };
    let r2 = ui_grid::resolve_tracks(iso);
    assert(r2.ok && r2.t1 == 30 && r2.t2 == 30);
    assert(ui_grid::grid_diagnostic(0) == "ok");
    assert(ui_grid::grid_diagnostic(1) == "invalid_viewport_or_weights");
    assert(ui_grid::grid_diagnostic(2) == "grid_space_exhausted");
    assert(ui_grid::grid_diagnostic(99) == "unknown_error");
    var cov_s_1 = ui_grid::GridSpec { viewport_w: 0, gap: 4, fixed_w: 20, fr1: 1, fr2: 2 };
    let cov_r_1 = ui_grid::resolve_tracks(cov_s_1);
    assert(!cov_r_1.ok && cov_r_1.rc == 1);
    print("E2E OK");
}
