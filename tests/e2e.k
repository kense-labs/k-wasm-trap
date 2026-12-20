import std;
import wasm_trap from "..";

fn main() {
    let t = wasm_trap::translate_trap(5, 1024);
    assert(t.ok && t.exit_code == 133 && t.recoverable && t.pc == 1024);
    let oob = wasm_trap::translate_trap(3, 40);
    assert(oob.ok && oob.exit_code == 131 && !oob.recoverable);

    let bad = wasm_trap::translate_trap(0, 10);
    assert(!bad.ok && bad.rc == 1);
    assert(wasm_trap::trap_diagnostic(bad.rc) == "unknown WASM trap code or negative instruction offset");
    print("E2E OK");
}
