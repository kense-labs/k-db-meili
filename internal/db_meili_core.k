namespace db_meili_core;

import std;

inline fn prefix_mismatches(doc: const u8[:], query: const u8[:]) -> i64 {
    if query.len == 0 || doc.len < query.len { return 999; }
    var diff: i64 = 0;
    for i in 0..query.len {
        if doc[i] != query[i] { diff += 1; }
    }
    return diff;
}
