namespace editor_syntax;

import std;
import .internal.editor_syntax_core;

struct HighlightStats {
    ok:            bool = false,
    rc:            i64  = 0,
    ident_bytes:   i64  = 0,
    digit_bytes:   i64  = 0,
    comment_bytes: i64  = 0,
}

inline fn syntax_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_highlight_range"; }
    return "unknown_error";
}

inline fn highlight_range(src: const u8[:], start: i64, end: i64) -> HighlightStats {
    if start < 0 || end < start || end > src.len {
        return HighlightStats { ok: false, rc: 1, .. };
    }
    var id_b: i64 = 0;
    var dg_b: i64 = 0;
    var cm_b: i64 = 0;
    var in_comment = false;
    for i in start..end {
        let b = src[i];
        if !in_comment && b == 47 && i + 1 < end && src[i + 1] == 47 {
            in_comment = true;
        }
        if in_comment {
            cm_b += 1;
            if b == 10 { in_comment = false; }
        } else if editor_syntax_core::is_digit(b) {
            dg_b += 1;
        } else if editor_syntax_core::is_alpha(b) {
            id_b += 1;
        }
    }
    return HighlightStats { ok: true, rc: 0, ident_bytes: id_b, digit_bytes: dg_b, comment_bytes: cm_b };
}
