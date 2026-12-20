namespace geo_osm_core;

import std;

fn has_node(ids: const i64[:], n: i64, target: i64) -> bool {
    for i in 0..n {
        if ids[i] == target { return true; }
    }
    return false;
}

fn valid_coord(lat_e4: i64, lon_e4: i64) -> bool {
    return lat_e4 >= -900000 && lat_e4 <= 900000 && lon_e4 >= -1800000 && lon_e4 <= 1800000;
}
