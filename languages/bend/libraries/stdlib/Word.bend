# Pattern match on `WNil{}`.
type Word.Nil is Data:

# Pattern match on `WCon{head: Bool, tail: Word(p)}`.
type Word.Con<-p: Nat> is Data:

# Returns `Data`. Call as `Word(n)`.
def Word(n: Nat) -> Data:

# Returns `Word(n)`. Call as `Word.zero(n)`.
def Word.zero(n: Nat) -> Word(n):

# Returns `Word(n)`. Call as `Word.not(n, w)`.
def Word.not(n: Nat, w: Word(n)) -> Word(n):

# Returns `Word(n)`. Call as `Word.and(n, a, b)`.
def Word.and(n: Nat, a: Word(n), b: Word(n)) -> Word(n):

# Returns `Word(n)`. Call as `Word.or(n, a, b)`.
def Word.or(n: Nat, a: Word(n), b: Word(n)) -> Word(n):

# Returns `Word(n)`. Call as `Word.xor(n, a, b)`.
def Word.xor(n: Nat, a: Word(n), b: Word(n)) -> Word(n):

# Returns `Word(n)`. Call as `Word.shl.put(n, c, w)`.
def Word.shl.put(n: Nat, c: Bool, w: Word(n)) -> Word(n):

# Returns `Word(n)`. Call as `Word.shl(n, w)`.
def Word.shl(n: Nat, w: Word(n)) -> Word(n):

# Returns `Bool & Word(1n+p)`. Call as `Word.shl.out.con(p, c, r)`.
def Word.shl.out.con(-p: Nat, c: Bool, r: Bool & Word(p)) -> Bool & Word(1n+p):

# Returns `Bool & Word(n)`. Call as `Word.shl.out(n, c, w)`.
def Word.shl.out(n: Nat, c: Bool, w: Word(n)) -> Bool & Word(n):

# Returns `Word(1n+n)`. Call as `Word.shr.pad(n, w)`.
def Word.shr.pad(n: Nat, w: Word(n)) -> Word(1n+n):

# Returns `Word(n)`. Call as `Word.shr(n, w)`.
def Word.shr(n: Nat, w: Word(n)) -> Word(n):

# Returns `Cmp`. Call as `Word.cmp.fin(ab, bb, t)`.
def Word.cmp.fin(ab: Bool, bb: Bool, t: Cmp) -> Cmp:

# Returns `Cmp`. Call as `Word.cmp(n, a, b)`.
def Word.cmp(n: Nat, a: Word(n), b: Word(n)) -> Cmp:

# Returns `Word(n)`. Call as `Word.inc(n, w)`.
def Word.inc(n: Nat, w: Word(n)) -> Word(n):

# Runtime primitive provided by the selected Bend backend.
# Inputs in order: `n: Nat, a: Word(n), b: Word(n), f: Bool, c: Bool`.
# Result: `Word(n)`.
law Word.adc:

# Returns `Word(1n+p)`. Call as `Word.adc.con(p, at, bt, f, sk)`.
def Word.adc.con(p: Nat, at: Word(p), bt: Word(p), f: Bool, sk: Bool & Bool) -> Word(1n+p):

# Use `Word.adc(n, a, b, f, c)` with the types specified by the corresponding law.
def Word.adc(n, a, b, f, c):

# Returns `Word(n)`. Call as `Word.add(n, a, b)`.
def Word.add(n: Nat, a: Word(n), b: Word(n)) -> Word(n):

# Returns `Word(n)`. Call as `Word.sub(n, a, b)`.
def Word.sub(n: Nat, a: Word(n), b: Word(n)) -> Word(n):

# Runtime primitive provided by the selected Bend backend.
# Inputs in order: `p : Nat, at : Word(p), bt : Word(p), k : Bool, -h : Bool`.
# Result: `{WCon{h, Word.adc(p, at, bt, False{}, k)}`.
# Inputs in order: `p : Nat, at : Word(p), bt : Word(p), k : Bool, -h : Bool`.
# Result: `== WCon{h, Word.adc(p, bt, at, False{}, k)} : Word.Con<p>}`.
law Word.add_comm.arm:

# Runtime primitive provided by the selected Bend backend.
# Inputs in order: `n: Nat, a: Word(n), b: Word(n), c: Bool`.
# Result: `{Word.adc(n, a, b, False{}, c) == Word.adc(n, b, a, False{}, c) : Word(n)}`.
law Word.add_comm.go:

# Use `Word.add_comm.arm(p, at, bt, k, h)` with the types specified by the corresponding law.
def Word.add_comm.arm(p, at, bt, k, h):

# Use `Word.add_comm.go(n, a, b, c)` with the types specified by the corresponding law.
def Word.add_comm.go(n, a, b, c):

# Runtime primitive provided by the selected Bend backend.
# Inputs in order: `n: Nat, a: Word(n), b: Word(n)`.
# Result: `{Word.add(n, a, b) == Word.add(n, b, a) : Word(n)}`.
law Word.add_comm:

# Use `Word.add_comm(n, a, b)` with the types specified by the corresponding law.
def Word.add_comm(n, a, b):

# Returns `Nat`. Call as `Word.to_nat(n, w)`.
def Word.to_nat(n: Nat, w: Word(n)) -> Nat:

# Returns `Word(n)`. Call as `Word.mul.go(n, m, a, b, acc)`.
def Word.mul.go(+n: Nat, m: Nat, a: Word(m), +b: Word(n), acc: Word(n)) -> Word(n):

# Returns `Word(n)`. Call as `Word.mul(n, a, b)`.
def Word.mul(+n: Nat, a: Word(n), b: Word(n)) -> Word(n):
