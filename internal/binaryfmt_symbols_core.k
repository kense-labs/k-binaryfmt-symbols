namespace binaryfmt_symbols_core;

import std;

inline fn str_off_ok(off: i64, strtab_len: i64) -> bool {
    return off >= 0 && off < strtab_len;
}
