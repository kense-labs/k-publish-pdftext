namespace publish_pdftext_core;

import std;

fn find_t(hay: const u8[:], start: i64, needle: const u8[:]) -> i64 {
    if needle.len == 0 || start + needle.len > hay.len { return -1; }
    for i in start..(hay.len - needle.len + 1) {
        var ok = true;
        for j in 0..needle.len {
            if hay[i + j] != needle[j] { ok = false; break; }
        }
        if ok { return i; }
    }
    return -1;
}

fn count_paren_chars(s: const u8[:]) -> i64, bool {
    var total: i64 = 0;
    var in_p = false;
    for i in 0..s.len {
        if s[i] == 40 { in_p = true; }
        else if s[i] == 41 {
            if !in_p { return 0, false; }
            in_p = false;
        } else if in_p {
            total += 1;
        }
    }
    if in_p { return 0, false; }
    return total, true;
}
