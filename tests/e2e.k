import std;
import db_meili from "..";

fn main() {
    let corpus = "apple|apply|apricot|banana";
    let r1 = db_meili::search_text(corpus, 1, "appl", 0);
    assert(r1.ok && r1.hits == 2 && r1.best_typos == 0);
    let r2 = db_meili::search_text(corpus, 2, "apxl", 1);
    assert(r2.ok && r2.hits == 2 && r2.best_typos == 1);

    let bad = db_meili::search_text(corpus, 3, "app", 4);
    assert(!bad.ok && bad.rc == 2 && bad.req_id == 3);
    assert(db_meili::meili_diagnostic(bad.rc) == "typo tolerance must be within 0..2");
    // edge coverage
    let inv = db_meili::search_text(corpus, 0, "app", 1);
    assert(!inv.ok && inv.rc == 1 && db_meili::meili_diagnostic(inv.rc) == "empty query or invalid request id");
    print("E2E OK");
}
