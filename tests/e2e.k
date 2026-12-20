import std;
import publish_pdftext from "..";

fn main() {
    let s = "BT /F1 12 Tf 72 720 Td (Hello) Tj (PDF) Tj ET";
    let r = publish_pdftext::extract_text(s);
    assert(r.ok && r.char_count == 8);

    let no_font = publish_pdftext::extract_text("BT (Hello) Tj ET");
    assert(!no_font.ok && no_font.rc == 2);
    assert(publish_pdftext::pdftext_diagnostic(no_font.rc) == "missing_font_tf_operator");

    let b1 = publish_pdftext::extract_text("/F1 12 Tf (Hi)");
    assert(!b1.ok && b1.rc == 1);
    let b3 = publish_pdftext::extract_text("BT /F1 12 Tf (Unclosed ET");
    assert(!b3.ok && b3.rc == 3);
    let b4 = publish_pdftext::extract_text("BT /F1 12 Tf () ET");
    assert(!b4.ok && b4.rc == 4);
    assert(publish_pdftext::pdftext_diagnostic(0) == "ok");
    assert(publish_pdftext::pdftext_diagnostic(1) == "missing_bt_et_text_block");
    assert(publish_pdftext::pdftext_diagnostic(3) == "unbalanced_pdf_string_literal");
    assert(publish_pdftext::pdftext_diagnostic(4) == "no_text_runs_extracted");
    print("E2E OK");
}
