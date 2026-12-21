namespace db_meili;

import std;
import .internal.db_meili_core;

struct SearchResult {
    ok:         bool = false,
    rc:         i64  = 0,
    req_id:     i64  = 0,
    hits:       i64  = 0,
    best_typos: i64  = -1,
}

inline fn meili_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "empty query or invalid request id"; }
    return "typo tolerance must be within 0..2";
}

// docs are pipe-separated ASCII words e.g. "apple|apply|banana"
inline fn search_text(corpus: const u8[:], req_id: i64, query: const u8[:], max_typos: i64) -> SearchResult {
    if req_id <= 0 || query.len == 0 {
        return SearchResult { ok: false, rc: 1, req_id: req_id, hits: 0, best_typos: -1 };
    }
    if max_typos < 0 || max_typos > 2 {
        return SearchResult { ok: false, rc: 2, req_id: req_id, hits: 0, best_typos: -1 };
    }
    var hits:  i64 = 0;
    var best:  i64 = 999;
    var start: i64 = 0;
    for i in 0..(corpus.len + 1) {
        if i == corpus.len || corpus[i] == 124 {
            if i > start {
                let d = db_meili_core::prefix_mismatches(corpus[start..i], query);
                if d <= max_typos {
                    hits += 1;
                    if d < best { best = d; }
                }
            }
            start = i + 1;
        }
    }
    return SearchResult { ok: true, rc: 0, req_id: req_id, hits: hits, best_typos: if hits > 0 { best } else { -1 } };
}
