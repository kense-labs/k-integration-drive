import std;
import integration_drive from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let ps = [0, 100, 1000, 1001];
    let offs = [0, 500];
    for pi in 4 {
        for oi in 2 {
            for lim in 2 {
                let st = if lim == 1 { 429 } else { 200 };
                let r = integration_drive::list_files(500, offs[oi], ps[pi], st, 9);
                let ok_in = ps[pi] >= 1 && ps[pi] <= 1000;
                let exp = ok_in && lim == 0;
                let post = if exp {
                    r.rc == 0 && r.has_next_token == (offs[oi] + r.files < 500)
                } else if ok_in && lim == 1 {
                    r.rc == 2 && r.retry_after_sec == 9
                } else {
                    r.rc == 1
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
