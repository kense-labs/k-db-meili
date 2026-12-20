import std;
import db_meili from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    let corpus = "cat|car|bat|dog";
    var idx: i64 = 0;
    for mt in 0..4 {
        for qi in 0..5 {
            var q: const u8[:] = "";
            if qi == 0 { q = ""; }
            else if qi == 1 { q = "cat"; }
            else if qi == 2 { q = "cxt"; }
            else if qi == 3 { q = "xxx"; }
            else { q = "ca"; }
            let exp = qi > 0 && mt <= 2;
            var wh: i64 = 0;
            var wb: i64 = -1;
            if exp {
                if qi == 1 {
                    if mt == 0 { wh = 1; wb = 0; }
                    else if mt == 1 { wh = 3; wb = 0; }
                    else { wh = 3; wb = 0; }
                } else if qi == 2 {
                    if mt == 0 { wh = 0; wb = -1; }
                    else if mt == 1 { wh = 1; wb = 1; }
                    else { wh = 3; wb = 1; }
                } else if qi == 3 {
                    wh = 0; wb = -1;
                } else {
                    if mt == 0 { wh = 2; wb = 0; }
                    else if mt == 1 { wh = 3; wb = 0; }
                    else { wh = 4; wb = 0; }
                }
            }
            let r = db_meili::search_text(corpus, 6, q, mt);
            let post = if exp { r.rc == 0 && r.hits == wh && r.best_typos == wb } else { r.rc > 0 && r.hits == 0 && r.req_id == 6 };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
