namespace wasm_trap_core;

import std;

// 1=unreachable, 2=div_by_zero, 3=oob_memory, 4=stack_overflow, 5=fuel_exhausted, 6=indirect_type
inline fn trap_exit_code(code: i64) -> i64 {
    if code < 1 || code > 6 { return -1; }
    return 128 + code;
}
