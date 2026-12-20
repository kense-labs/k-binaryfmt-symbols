import std;
import binaryfmt_symbols from "..";

fn main() {
    let offs = [0, 4, 8];
    let binds = [1, 1, 0];
    let shs = [1, 0, 1]; // idx 0 global+defined, idx 1 global+undef, idx 2 local+defined
    let r = binaryfmt_symbols::list_symbols(offs[..], binds[..], shs[..], 16, 4);
    assert(r.ok && r.total == 3 && r.exported == 1);

    let bad_offs = [0, 20, 8];
    let bad = binaryfmt_symbols::list_symbols(bad_offs[..], binds[..], shs[..], 16, 4);
    assert(!bad.ok && bad.rc == 1);
    assert(binaryfmt_symbols::symbols_diagnostic(bad.rc) == "symbol table entry has out-of-bounds string offset or section index");
    let e1 = binaryfmt_symbols::list_symbols(offs[..], binds[..], shs[..], 0, 4);
    assert(!e1.ok && e1.rc == 1);
    print("E2E OK");
}
