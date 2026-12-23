# Pattern match on `False{}`, `True{}`.
type Bool is Data:

# Returns `Bool`. Call as `Bool.not(b)`.
def Bool.not(b: Bool) -> Bool:

# Returns `Bool`. Call as `Bool.and(a, b)`.
def Bool.and(a: Bool, b: Bool) -> Bool:

# Returns `Bool`. Call as `Bool.or(a, b)`.
def Bool.or(a: Bool, b: Bool) -> Bool:

# Returns `Bool`. Call as `Bool.xor(a, b)`.
def Bool.xor(a: Bool, b: Bool) -> Bool:

# Returns `Cmp`. Call as `Bool.cmp(a, b)`.
def Bool.cmp(a: Bool, b: Bool) -> Cmp:

# Returns `Bool & Bool`. Call as `Bool.full_add(a, b, c)`.
def Bool.full_add(a: Bool, +b: Bool, +c: Bool) -> Bool & Bool:

# Returns `A`. Call as `Bool.pick(A, c, a, b)`.
def Bool.pick(-A: Type, c: Bool, a: A, b: A) -> A:

# Returns `U32`. Call as `Bool.to_u32(b)`.
def Bool.to_u32(b: Bool) -> U32:

# Returns `String`. Call as `Bool.show(b)`.
def Bool.show(b: Bool) -> String:
