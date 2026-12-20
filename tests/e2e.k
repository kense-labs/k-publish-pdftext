import std;
import publish_pdftext from "..";

fn main() {
    let s = "BT /F1 12 Tf 72 720 Td (Hello) Tj (PDF) Tj ET";
    let r = publish_pdftext::extract_text(s);
    assert(r.ok && r.char_count == 8);

    let no_font = publish_pdftext::extract_text("BT (Hello) Tj ET");
    assert(!no_font.ok && no_font.rc == 2);
    assert(publish_pdftext::pdftext_diagnostic(no_font.rc) == "missing_font_tf_operator");
    print("E2E OK");
}
