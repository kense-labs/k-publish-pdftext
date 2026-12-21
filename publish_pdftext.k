namespace publish_pdftext;

import std;
import .internal.publish_pdftext_core;

struct ExtractedText {
    ok:         bool = false,
    rc:         i64  = 0,
    char_count: i64  = 0,
}

inline fn pdftext_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "missing_bt_et_text_block"; }
    if rc == 2 { return "missing_font_tf_operator"; }
    if rc == 3 { return "unbalanced_pdf_string_literal"; }
    return "no_text_runs_extracted";
}

inline fn extract_text(stream: const u8[:]) -> ExtractedText {
    if publish_pdftext_core::find_t(stream, 0, "BT") < 0 || publish_pdftext_core::find_t(stream, 0, "ET") < 0 {
        return ExtractedText { ok: false, rc: 1, .. };
    }
    if publish_pdftext_core::find_t(stream, 0, "Tf") < 0 {
        return ExtractedText { ok: false, rc: 2, .. };
    }
    let chars, bal = publish_pdftext_core::count_paren_chars(stream);
    if !bal {
        return ExtractedText { ok: false, rc: 3, .. };
    }
    if chars <= 0 {
        return ExtractedText { ok: false, rc: 4, .. };
    }
    return ExtractedText { ok: true, rc: 0, char_count: chars };
}
