import std;
import publish_pdftext from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    let docs: const u8[:][16] = [
        "BT /F1 12 Tf (Hi) Tj ET",
        "BT /F1 10 Tf (A) Tj (BC) Tj ET",
        "BT /F2 9 Tf (Hello World) Tj ET",
        "BT (Hi) Tj ET",
        "BT /F1 12 Tf (Hi) Tj",
        "/F1 12 Tf (Hi) Tj ET",
        "BT /F1 12 Tf () Tj ET",
        "BT /F1 12 Tf (unclosed ET",
        "",
        "BT /F1 12 Tf (X) Tj ET",
        "BT /F1 12 Tf (12345) Tj ET",
        "BT /F1 12 Tf )bad( ET",
        "BT /F1 12 Tf ET",
        "BT /F3 14 Tf (Kense) Tj ET",
        "BT (MissingFont) Tj ET",
        "BT /F1 8 Tf (a)(b)(c) ET",
    ];
    let exps: const bool[16] = [
        true, true, true,
        false, false, false, false, false, false,
        true, true, false, false, true, false, true,
    ];
    for i in 0..16 {
        let r = publish_pdftext::extract_text(docs[i]);
        let post = if exps[i] { r.rc == 0 && r.char_count >= 1 } else { r.rc > 0 };
        law(i, exps[i], r.ok, post);
    }
}
