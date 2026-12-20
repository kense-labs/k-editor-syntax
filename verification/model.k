import std;
import editor_syntax from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    let src: const u8[:] = "ab12 //c";
    for s_i in 0..4 {
        for e_i in 0..6 {
            let s = s_i - 1;
            let e = e_i * 2;
            let exp = s >= 0 && e >= s && e <= src.len;
            let r = editor_syntax::highlight_range(src, s, e);
            var ed: i64 = 0;
            if exp {
                var cm = false;
                for i in s..e {
                    if !cm && src[i] == 47 && i + 1 < e && src[i + 1] == 47 { cm = true; }
                    if !cm && src[i] >= 48 && src[i] <= 57 { ed += 1; }
                }
            }
            let post = if exp {
                r.rc == 0 && r.digit_bytes == ed && (r.ident_bytes + r.digit_bytes + r.comment_bytes) <= (e - s)
            } else {
                r.rc == 1 && r.digit_bytes == 0
            };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
