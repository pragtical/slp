# Pattern match on `Zero{}`, `Succ{pred: Nat}`.
type Nat is Data:

# Returns `Nat`. Call as `Nat.double(n)`.
def Nat.double(n: Nat) -> Nat:

# Returns `Nat`. Call as `Nat.add(a, b)`.
def Nat.add(a: Nat, b: Nat) -> Nat:

# Returns `Nat`. Call as `Nat.sub(a, b)`.
def Nat.sub(a: Nat, b: Nat) -> Nat:

# Returns `Nat`. Call as `Nat.mul(a, b)`.
def Nat.mul(a: Nat, +b: Nat) -> Nat:

# Returns `Nat & Nat`. Call as `Nat.divmod.go(n, m, d, r)`.
def Nat.divmod.go(n: Nat, m: Nat, d: Nat, r: Nat) -> Nat & Nat:

# Returns `Nat & Nat`. Call as `Nat.divmod(a, b)`.
def Nat.divmod(a: Nat, b: Nat) -> Nat & Nat:

# Returns `Cmp`. Call as `Nat.cmp(a, b)`.
def Nat.cmp(a: Nat, b: Nat) -> Cmp:

# Returns `Bool`. Call as `Nat.is_lt(a, b)`.
def Nat.is_lt(a: Nat, b: Nat) -> Bool:

# Returns `Bool`. Call as `Nat.is_eq(a, b)`.
def Nat.is_eq(a: Nat, b: Nat) -> Bool:

# Returns `Bool`. Call as `Nat.is_ne(a, b)`.
def Nat.is_ne(a: Nat, b: Nat) -> Bool:

# Returns `Bool`. Call as `Nat.is_le(a, b)`.
def Nat.is_le(a: Nat, b: Nat) -> Bool:

# Returns `Bool`. Call as `Nat.is_gt(a, b)`.
def Nat.is_gt(a: Nat, b: Nat) -> Bool:

# Returns `Bool`. Call as `Nat.is_ge(a, b)`.
def Nat.is_ge(a: Nat, b: Nat) -> Bool:

# Returns `Nat`. Call as `Nat.min(a, b)`.
def Nat.min(+a: Nat, +b: Nat) -> Nat:

# Returns `Nat`. Call as `Nat.max(a, b)`.
def Nat.max(+a: Nat, +b: Nat) -> Nat:

# Runtime primitive provided by the selected Bend backend.
# Inputs in order: `a: Nat`.
# Result: `{Nat.is_ge(a, a) == True{} : Bool}`.
law Nat.ge_refl:

# Use `Nat.ge_refl(a)` with the types specified by the corresponding law.
def Nat.ge_refl(a):

# Runtime primitive provided by the selected Bend backend.
# Inputs in order: `+a: Nat, +b: Nat`.
# Result: `{Nat.is_ge(Nat.max(a, b), a) == True{} : Bool}`.
law Nat.max_ge_l:

# Use `Nat.max_ge_l(a, b)` with the types specified by the corresponding law.
def Nat.max_ge_l(a, b):

# Runtime primitive provided by the selected Bend backend.
# Inputs in order: `+a: Nat, +b: Nat`.
# Result: `{Nat.is_ge(Nat.max(a, b), b) == True{} : Bool}`.
law Nat.max_ge_r:

# Use `Nat.max_ge_r(a, b)` with the types specified by the corresponding law.
def Nat.max_ge_r(a, b):

# Nat.div and Nat.mod drop the other half of Nat.divmod as a Nat, which costs
# nothing, so C computes one division (Pair.fst and Pair.snd would drop it
# as a generic value, with a test that reads it)
def Nat.div.go(p: Nat & Nat) -> Nat:

# Returns `Nat`. Call as `Nat.div(a, b)`.
def Nat.div(a: Nat, b: Nat) -> Nat:

# Returns `Nat`. Call as `Nat.mod.go(p)`.
def Nat.mod.go(p: Nat & Nat) -> Nat:

# Returns `Nat`. Call as `Nat.mod(a, b)`.
def Nat.mod(a: Nat, b: Nat) -> Nat:

# Returns `Nat`. Call as `Nat.pow(a, b)`.
def Nat.pow(+a: Nat, b: Nat) -> Nat:

# Returns `Char & Nat`. Call as `Nat.show.put(qr)`.
def Nat.show.put(qr: Nat & Nat) -> Char & Nat:

# Runtime primitive provided by the selected Bend backend.
# Inputs in order: `f : Nat, n : Nat, acc : String`.
# Result: `String`.
law Nat.show.go:

# Returns `String`. Call as `Nat.show.fin(g, acc, dq)`.
def Nat.show.fin(g: Nat, acc: String, dq: Char & Nat) -> String:

# Use `Nat.show.go(f, n, acc)` with the types specified by the corresponding law.
def Nat.show.go(f, n, acc):

# Returns `String`. Call as `Nat.show(n)`.
def Nat.show(n: Nat) -> String:

# Runtime primitive provided by the selected Bend backend.
# Inputs in order: `s : String, +acc : Nat`.
# Result: `Maybe<&2, Nat>`.
law Nat.read.go:

# Returns `Maybe<&2, Nat>`. Call as `Nat.read.if(t, acc, d, ok)`.
def Nat.read.if(t: String, acc: Nat, d: U32, ok: Bool) -> Maybe<&2, Nat>:

# Use `Nat.read.go(s, acc)` with the types specified by the corresponding law.
def Nat.read.go(s, acc):

# 2^48-1 is the text 281474976710655. Past leading zeros, fewer than
# fifteen characters fit, the sixteenth rules it out, and exactly fifteen
# compare as text. Nat.read.go still refuses a non-digit. The gate is a def,
# not a Bool.pick: an argument is built before the call, and reading a string
# that does not fit would build a Nat past the bound. A law that reads
# "7" never builds the unary nat (each digit once divided it).
def Nat.read.trim(s: String) -> String:

# Returns `Cmp`. Call as `Nat.read.len_cmp(s, limit)`.
def Nat.read.len_cmp(s: String, limit: Nat) -> Cmp:

# Returns `Bool`. Call as `Nat.read.fits.cmp(s, size)`.
def Nat.read.fits.cmp(s: String, size: Cmp) -> Bool:

# Returns `Bool`. Call as `Nat.read.fits(s)`.
def Nat.read.fits(+s: String) -> Bool:

# Returns `Maybe<&2, Nat>`. Call as `Nat.read.gate(s, ok)`.
def Nat.read.gate(+s: String, ok: Bool) -> Maybe<&2, Nat>:

# Returns `Maybe<&2, Nat>`. Call as `Nat.read(s)`.
def Nat.read(s: String) -> Maybe<&2, Nat>:
