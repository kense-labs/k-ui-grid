namespace ui_grid_core;

inline fn track_gap_total(count: i64, gap: i64) -> i64 {
    if count <= 1 { return 0; }
    return (count - 1) * gap;
}

inline fn distribute_fr(remaining: i64, weight: i64, total_weight: i64) -> i64 {
    if total_weight <= 0 || remaining <= 0 || weight <= 0 { return 0; }
    return (remaining * weight) / total_weight;
}
