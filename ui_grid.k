namespace ui_grid;

import std;
import .internal.ui_grid_core;

struct GridSpec {
    viewport_w: i64 = 120,
    gap:        i64 = 4,
    fixed_w:    i64 = 20,
    fr1:        i64 = 1,
    fr2:        i64 = 2,
}

struct GridResult {
    ok:     bool = false,
    rc:     i64  = 0,
    t0:     i64  = 0,
    t1:     i64  = 0,
    t2:     i64  = 0,
    used_w: i64  = 0,
}

inline fn grid_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_viewport_or_weights"; }
    if rc == 2 { return "grid_space_exhausted"; }
    return "unknown_error";
}

inline fn resolve_tracks(spec: GridSpec&) -> GridResult {
    if spec.viewport_w <= 0 || spec.gap < 0 || spec.fixed_w < 0 || spec.fr1 <= 0 || spec.fr2 <= 0 {
        return GridResult { ok: false, rc: 1, .. };
    }
    let gaps = ui_grid_core::track_gap_total(3, spec.gap);
    let usable = spec.viewport_w - gaps - spec.fixed_w;
    if usable < 0 {
        return GridResult { ok: false, rc: 2, .. };
    }
    let total_fr = spec.fr1 + spec.fr2;
    let w1 = ui_grid_core::distribute_fr(usable, spec.fr1, total_fr);
    let w2 = usable - w1;
    let used = spec.fixed_w + w1 + w2 + gaps;
    return GridResult { ok: true, rc: 0, t0: spec.fixed_w, t1: w1, t2: w2, used_w: used };
}
