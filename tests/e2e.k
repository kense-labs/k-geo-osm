import std;
import geo_osm from "..";

fn main() {
    let ids:  const i64[3] = [101, 102, 103];
    let lats: const i64[3] = [312300, 312400, 312500];
    let lons: const i64[3] = [1214700, 1214800, 1214900];
    let refs: const i64[2] = [101, 103];
    let r = geo_osm::decode_map(ids[..], lats[..], lons[..], 3, refs[..], 2);
    assert(r.ok && r.node_count == 3 && r.ref_count == 2);

    let bad_refs: const i64[2] = [101, 999];
    let rb = geo_osm::decode_map(ids[..], lats[..], lons[..], 3, bad_refs[..], 2);
    assert(!rb.ok && rb.rc == 3);
    assert(geo_osm::osm_diagnostic(rb.rc) == "dangling_way_node_reference");

    let r0 = geo_osm::decode_map(ids[..], lats[..], lons[..], 2, refs[..], 1);
    assert(r0.ok && r0.node_count == 2 && r0.ref_count == 1);

    let b4 = geo_osm::decode_map(ids[..], lats[..], lons[..], 0, refs[..], 0);
    assert(!b4.ok && b4.rc == 4);
    let bad_ids: const i64[3] = [0, 102, 103];
    let b1 = geo_osm::decode_map(bad_ids[..], lats[..], lons[..], 3, refs[..], 2);
    assert(!b1.ok && b1.rc == 1);
    let b3_cnt = geo_osm::decode_map(ids[..], lats[..], lons[..], 3, refs[..], -1);
    assert(!b3_cnt.ok && b3_cnt.rc == 3);
    assert(geo_osm::osm_diagnostic(0) == "ok");
    assert(geo_osm::osm_diagnostic(1) == "invalid_node_id");
    assert(geo_osm::osm_diagnostic(4) == "empty_osm_dataset");
    print("E2E OK");
}
