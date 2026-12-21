namespace binaryfmt_symbols;

import std;
import .internal.binaryfmt_symbols_core;

struct SymbolSummary {
    ok:       bool = false,
    rc:       i64  = 0,
    total:    i64  = 0,
    exported: i64  = 0,
}

inline fn symbols_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "symbol table entry has out-of-bounds string offset or section index";
}

// Each symbol: (str_off, bind: 0=local/1=global, shndx: 0=undef/>0=defined)
inline fn list_symbols(str_offs: const i64[:], binds: const i64[:], shndxs: const i64[:], strtab_len: i64, nsec: i64) -> SymbolSummary {
    if str_offs.len != binds.len || str_offs.len != shndxs.len || strtab_len <= 0 || nsec <= 0 {
        return SymbolSummary { ok: false, rc: 1, .. };
    }
    var exported: i64 = 0;
    for i in 0..str_offs.len {
        let off = str_offs[i];
        let bind = binds[i];
        let shndx = shndxs[i];
        if !binaryfmt_symbols_core::str_off_ok(off, strtab_len) || shndx < 0 || shndx > nsec {
            return SymbolSummary { ok: false, rc: 1, .. };
        }
        if bind == 1 && shndx > 0 { exported += 1; }
    }
    return SymbolSummary { ok: true, rc: 0, total: str_offs.len, exported: exported };
}
