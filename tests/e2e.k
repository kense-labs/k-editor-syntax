import std;
import editor_syntax from "..";

fn main() {
    let r = editor_syntax::highlight_range("let x = 42 // ok", 0, 16);
    assert(r.ok && r.ident_bytes == 4 && r.digit_bytes == 2 && r.comment_bytes == 5);

    let bad = editor_syntax::highlight_range("abc", 2, 1);
    assert(!bad.ok && bad.rc == 1);
    assert(editor_syntax::syntax_diagnostic(bad.rc) == "invalid_highlight_range");

    let empty = editor_syntax::highlight_range("123", 1, 1);
    assert(empty.ok && empty.digit_bytes == 0);
    assert(editor_syntax::syntax_diagnostic(0) == "ok");
    assert(editor_syntax::syntax_diagnostic(1) == "invalid_highlight_range");
    assert(editor_syntax::syntax_diagnostic(99) == "unknown_error");
    print("E2E OK");
}
