namespace wasm_trap;

import std;
import .internal.wasm_trap_core;

struct TrapInfo {
    ok:          bool = false,
    rc:          i64  = 0,
    code:        i64  = 0,
    pc:          i64  = 0,
    exit_code:   i64  = 0,
    recoverable: bool = false,
}

inline fn trap_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    return "unknown WASM trap code or negative instruction offset";
}

inline fn translate_trap(trap_code: i64, pc: i64) -> TrapInfo {
    let ec = wasm_trap_core::trap_exit_code(trap_code);
    if ec < 0 || pc < 0 {
        return TrapInfo { ok: false, rc: 1, .. };
    }
    let recoverable = trap_code == 5;
    return TrapInfo { ok: true, rc: 0, code: trap_code, pc: pc, exit_code: ec, recoverable: recoverable };
}
