import std;
import geo_osm from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let id_cands:  const i64[2] = [0, 10];
    let lat_cands: const i64[2] = [0, 950000];
    let ref_cands: const i64[4] = [10, 20, 99, -1];
    for ii in 0..2 {
        for li in 0..2 {
            for ri in 0..4 {
                let ids:  const i64[2] = [id_cands[ii], 20];
                let lats: const i64[2] = [lat_cands[li], 0];
                let lons: const i64[2] = [0, 100000];
                let refs: const i64[1] = [ref_cands[ri]];
                let id_ok = id_cands[ii] > 0;
                let coord_ok = lat_cands[li] <= 900000;
                let ref_ok = ref_cands[ri] == id_cands[ii] || ref_cands[ri] == 20;
                let exp = id_ok && coord_ok && ref_ok;
                let r = geo_osm::decode_map(ids[..], lats[..], lons[..], 2, refs[..], 1);
                let post = if exp { r.rc == 0 && r.node_count == 2 && r.ref_count == 1 } else { r.rc > 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
