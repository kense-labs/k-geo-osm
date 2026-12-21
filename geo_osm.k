namespace geo_osm;

import std;
import .internal.geo_osm_core;

struct OsmMapSummary {
    ok:         bool = false,
    rc:         i64  = 0,
    node_count: i64  = 0,
    ref_count:  i64  = 0,
}

inline fn osm_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_node_id"; }
    if rc == 2 { return "node_coordinate_out_of_range"; }
    if rc == 3 { return "dangling_way_node_reference"; }
    return "empty_osm_dataset";
}

inline fn decode_map(node_ids: const i64[:], lats_e4: const i64[:], lons_e4: const i64[:], node_count: i64, way_refs: const i64[:], ref_count: i64) -> OsmMapSummary {
    if node_count <= 0 || node_count > node_ids.len || node_count > lats_e4.len || node_count > lons_e4.len {
        return OsmMapSummary { ok: false, rc: 4, .. };
    }
    for i in 0..node_count {
        if node_ids[i] <= 0 {
            return OsmMapSummary { ok: false, rc: 1, .. };
        }
        if !geo_osm_core::valid_coord(lats_e4[i], lons_e4[i]) {
            return OsmMapSummary { ok: false, rc: 2, .. };
        }
    }
    if ref_count < 0 || ref_count > way_refs.len {
        return OsmMapSummary { ok: false, rc: 3, .. };
    }
    for i in 0..ref_count {
        if !geo_osm_core::has_node(node_ids, node_count, way_refs[i]) {
            return OsmMapSummary { ok: false, rc: 3, .. };
        }
    }
    return OsmMapSummary { ok: true, rc: 0, node_count: node_count, ref_count: ref_count };
}
