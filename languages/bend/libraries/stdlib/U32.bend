# Pattern match on `U32{data: Word(32n)}`.
type U32 is Data:

# Returns `U32`. Call as `U32.inc(a)`.
def U32.inc(a: U32) -> U32:

# Returns `U32`. Call as `U32.add(a, b)`.
def U32.add(a: U32, b: U32) -> U32:

# Runtime primitive provided by the selected Bend backend.
# Inputs in order: `a: U32, b: U32`.
# Result: `{U32.add(a, b) == U32.add(b, a) : U32}`.
law U32.add_comm:

# Use `U32.add_comm(a, b)` with the types specified by the corresponding law.
def U32.add_comm(a, b):

# Returns `U32`. Call as `U32.sub(a, b)`.
def U32.sub(a: U32, b: U32) -> U32:

# Returns `U32`. Call as `U32.mul(a, b)`.
def U32.mul(a: U32, b: U32) -> U32:

# Returns `U32`. Call as `U32.not(a)`.
def U32.not(a: U32) -> U32:

# Returns `U32`. Call as `U32.and(a, b)`.
def U32.and(a: U32, b: U32) -> U32:

# Returns `U32`. Call as `U32.or(a, b)`.
def U32.or(a: U32, b: U32) -> U32:

# Returns `U32`. Call as `U32.xor(a, b)`.
def U32.xor(a: U32, b: U32) -> U32:

# Returns `U32`. Call as `U32.shl(a)`.
def U32.shl(a: U32) -> U32:

# Returns `U32`. Call as `U32.shr(a)`.
def U32.shr(a: U32) -> U32:

# Returns `U32`. Call as `U32.shln(a, n)`.
def U32.shln(a: U32, n: Nat) -> U32:

# Returns `U32`. Call as `U32.shrn(a, n)`.
def U32.shrn(a: U32, n: Nat) -> U32:

# Returns `Cmp`. Call as `U32.cmp(a, b)`.
def U32.cmp(a: U32, b: U32) -> Cmp:

# Returns `Bool`. Call as `U32.is_eq(a, b)`.
def U32.is_eq(a: U32, b: U32) -> Bool:

# Returns `Bool`. Call as `U32.is_ne(a, b)`.
def U32.is_ne(a: U32, b: U32) -> Bool:

# Returns `Bool`. Call as `U32.is_lt(a, b)`.
def U32.is_lt(a: U32, b: U32) -> Bool:

# Returns `Bool`. Call as `U32.is_le(a, b)`.
def U32.is_le(a: U32, b: U32) -> Bool:

# Returns `Bool`. Call as `U32.is_gt(a, b)`.
def U32.is_gt(a: U32, b: U32) -> Bool:

# Returns `Bool`. Call as `U32.is_ge(a, b)`.
def U32.is_ge(a: U32, b: U32) -> Bool:

# Returns `Bool`. Call as `U32.is_zero(a)`.
def U32.is_zero(a: U32) -> Bool:

# Returns `Nat`. Call as `U32.to_nat(a)`.
def U32.to_nat(a: U32) -> Nat:

# Returns `U32`. Call as `U32.from_nat(n)`.
def U32.from_nat(n: Nat) -> U32:

# Returns `Nat`. Call as `U32.log2.go(k, n, b)`.
def U32.log2.go(+k: Nat, +n: U32, b: Nat) -> Nat:

# Returns `Nat`. Call as `U32.log2(n)`.
def U32.log2(n: U32) -> Nat:

# Returns `Nat`. Call as `U32.popcount(n)`.
def U32.popcount(n: U32) -> Nat:

# 32 at 0
def U32.ctz(n: U32) -> Nat:

# Returns `Word(1n+p) & U32`. Call as `U32.divmod.go.fin(p, q, s, b, g)`.
def U32.divmod.go.fin(-p: Nat, q: Word(p), s: U32, b: U32, g: Bool) -> Word(1n+p) & U32:

# Returns `Word(1n+p) & U32`. Call as `U32.divmod.go.shl(p, q, b, ts)`.
def U32.divmod.go.shl(-p: Nat, q: Word(p), +b: U32, ts: Bool & Word(32n)) -> Word(1n+p) & U32:

# Returns `Word(1n+p) & U32`. Call as `U32.divmod.go.rec(p, a0, b, qr)`.
def U32.divmod.go.rec(-p: Nat, a0: Bool, +b: U32, qr: Word(p) & U32) -> Word(1n+p) & U32:

# Returns `Word(m) & U32`. Call as `U32.divmod.go(m, a, b)`.
def U32.divmod.go(m: Nat, a: Word(m), +b: U32) -> Word(m) & U32:

# Returns `U32`. Call as `U32.div.fin(qr)`.
def U32.div.fin(qr: Word(32n) & U32) -> U32:

# Returns `U32`. Call as `U32.div.if(aw, b, z)`.
def U32.div.if(aw: Word(32n), b: U32, z: Bool) -> U32:

# Returns `U32`. Call as `U32.div(a, b)`.
def U32.div(a: U32, b: U32) -> U32:

# Returns `U32`. Call as `U32.mod.fin(qr)`.
def U32.mod.fin(qr: Word(32n) & U32) -> U32:

# Returns `U32`. Call as `U32.mod.if(aw, b, z)`.
def U32.mod.if(aw: Word(32n), b: U32, z: Bool) -> U32:

# Returns `U32`. Call as `U32.mod(a, b)`.
def U32.mod(a: U32, b: U32) -> U32:

# Returns `U32`. Call as `U32.min(a, b)`.
def U32.min(a: U32, b: U32) -> U32:

# Returns `U32`. Call as `U32.max(a, b)`.
def U32.max(a: U32, b: U32) -> U32:

# Returns `U32`. Call as `U32.clamp(x, lo, hi)`.
def U32.clamp(x: U32, lo: U32, hi: U32) -> U32:

# Returns `U32`. Call as `U32.pow(a, n)`.
def U32.pow(+a: U32, n: Nat) -> U32:

# Returns `Bool`. Call as `U32.is_even(a)`.
def U32.is_even(a: U32) -> Bool:

# Runtime primitive provided by the selected Bend backend.
# Inputs in order: `a: U32`.
# Result: `F32`.
law U32.to_f32:

# Runtime primitive provided by the selected Bend backend.
# Inputs in order: `f : Nat, +n : U32, acc : String`.
# Result: `String`.
law U32.show.go:

# Returns `String`. Call as `U32.show.fin(g, acc, n, z)`.
def U32.show.fin(g: Nat, acc: String, +n: U32, z: Bool) -> String:

# Use `U32.show.go(f, n, acc)` with the types specified by the corresponding law.
def U32.show.go(f, n, acc):

# Returns `String`. Call as `U32.show.if(a, z)`.
def U32.show.if(a: U32, z: Bool) -> String:

# Returns `String`. Call as `U32.show(a)`.
def U32.show(a: U32) -> String:

# Runtime primitive provided by the selected Bend backend.
# Inputs in order: `s : String, +acc : U32`.
# Result: `Maybe<&2, U32>`.
law U32.read.go:

# Returns `Maybe<&2, U32>`. Call as `U32.read.if(t, n, ok)`.
def U32.read.if(t: String, n: U32, ok: Bool) -> Maybe<&2, U32>:

# Use `U32.read.go(s, acc)` with the types specified by the corresponding law.
def U32.read.go(s, acc):

# Returns `Maybe<&2, U32>`. Call as `U32.read(s)`.
def U32.read(s: String) -> Maybe<&2, U32>:

# Runtime primitive provided by the selected Bend backend.
# Inputs in order: `f : Nat, +n : U32, acc : String`.
# Result: `String`.
law U32.hex.go:

# Returns `String`. Call as `U32.hex.fin(g, acc, n, z)`.
def U32.hex.fin(g: Nat, acc: String, +n: U32, z: Bool) -> String:

# Use `U32.hex.go(f, n, acc)` with the types specified by the corresponding law.
def U32.hex.go(f, n, acc):

# a's hex digits, none for 0
def U32.hex(a: U32) -> String:
