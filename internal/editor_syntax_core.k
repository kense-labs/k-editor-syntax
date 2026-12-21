namespace editor_syntax_core;

inline fn is_digit(b: u8) -> bool { return b >= 48 && b <= 57; }
inline fn is_alpha(b: u8) -> bool { return (b >= 65 && b <= 90) || (b >= 97 && b <= 122) || b == 95; }
