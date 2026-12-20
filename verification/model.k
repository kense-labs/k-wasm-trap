import std;
import wasm_trap from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for tc in 0..8 {
        for pc in -1..3 {
            let exp = tc >= 1 && tc <= 6 && pc >= 0;
            let r = wasm_trap::translate_trap(tc, pc);
            let post = if exp {
                r.rc == 0 && r.exit_code == 128 + tc && r.recoverable == (tc == 5) && r.pc == pc
            } else {
                r.rc == 1
            };
            law(idx, exp, r.ok, post);
            idx += 1;
        }
    }
}
