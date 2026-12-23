# Pattern match on `F32{data: Word(32n)}`.
type F32 is Data:

# Runtime primitive provided by the selected Bend backend.
# Inputs in order: `a: F32`.
# Result: `U32`.
law F32.to_u32:

# Runtime primitive provided by the selected Bend backend.
# Inputs in order: `a: F32, b: F32`.
# Result: `F32`.
law F32.add:

# Runtime primitive provided by the selected Bend backend.
# Inputs in order: `a: F32, b: F32`.
# Result: `F32`.
law F32.sub:

# Runtime primitive provided by the selected Bend backend.
# Inputs in order: `a: F32, b: F32`.
# Result: `F32`.
law F32.mul:

# Runtime primitive provided by the selected Bend backend.
# Inputs in order: `a: F32, b: F32`.
# Result: `F32`.
law F32.div:

# Runtime primitive provided by the selected Bend backend.
# Inputs in order: `a: F32, b: F32`.
# Result: `F32`.
law F32.mod:

# Runtime primitive provided by the selected Bend backend.
# Inputs in order: `a: F32, b: F32`.
# Result: `F32`.
law F32.pow:

# Runtime primitive provided by the selected Bend backend.
# Inputs in order: `a: F32, b: F32`.
# Result: `F32`.
law F32.atan2:

# Runtime primitive provided by the selected Bend backend.
# Inputs in order: `a: F32`.
# Result: `F32`.
law F32.neg:

# Runtime primitive provided by the selected Bend backend.
# Inputs in order: `a: F32`.
# Result: `F32`.
law F32.abs:

# Runtime primitive provided by the selected Bend backend.
# Inputs in order: `a: F32`.
# Result: `F32`.
law F32.sqrt:

# Runtime primitive provided by the selected Bend backend.
# Inputs in order: `a: F32`.
# Result: `F32`.
law F32.exp:

# Runtime primitive provided by the selected Bend backend.
# Inputs in order: `a: F32`.
# Result: `F32`.
law F32.log:

# Runtime primitive provided by the selected Bend backend.
# Inputs in order: `a: F32`.
# Result: `F32`.
law F32.log2:

# Runtime primitive provided by the selected Bend backend.
# Inputs in order: `a: F32`.
# Result: `F32`.
law F32.log10:

# Runtime primitive provided by the selected Bend backend.
# Inputs in order: `a: F32`.
# Result: `F32`.
law F32.sin:

# Runtime primitive provided by the selected Bend backend.
# Inputs in order: `a: F32`.
# Result: `F32`.
law F32.cos:

# Runtime primitive provided by the selected Bend backend.
# Inputs in order: `a: F32`.
# Result: `F32`.
law F32.tan:

# Runtime primitive provided by the selected Bend backend.
# Inputs in order: `a: F32`.
# Result: `F32`.
law F32.asin:

# Runtime primitive provided by the selected Bend backend.
# Inputs in order: `a: F32`.
# Result: `F32`.
law F32.acos:

# Runtime primitive provided by the selected Bend backend.
# Inputs in order: `a: F32`.
# Result: `F32`.
law F32.atan:

# Runtime primitive provided by the selected Bend backend.
# Inputs in order: `a: F32`.
# Result: `F32`.
law F32.sinh:

# Runtime primitive provided by the selected Bend backend.
# Inputs in order: `a: F32`.
# Result: `F32`.
law F32.cosh:

# Runtime primitive provided by the selected Bend backend.
# Inputs in order: `a: F32`.
# Result: `F32`.
law F32.tanh:

# Runtime primitive provided by the selected Bend backend.
# Inputs in order: `a: F32`.
# Result: `F32`.
law F32.floor:

# Runtime primitive provided by the selected Bend backend.
# Inputs in order: `a: F32`.
# Result: `F32`.
law F32.ceil:

# Runtime primitive provided by the selected Bend backend.
# Inputs in order: `a: F32`.
# Result: `F32`.
law F32.trunc:

# Runtime primitive provided by the selected Bend backend.
# Inputs in order: `a: F32, b: F32`.
# Result: `Bool`.
law F32.is_eq:

# Runtime primitive provided by the selected Bend backend.
# Inputs in order: `a: F32, b: F32`.
# Result: `Bool`.
law F32.is_ne:

# Runtime primitive provided by the selected Bend backend.
# Inputs in order: `a: F32, b: F32`.
# Result: `Bool`.
law F32.is_lt:

# Runtime primitive provided by the selected Bend backend.
# Inputs in order: `a: F32, b: F32`.
# Result: `Bool`.
law F32.is_le:

# Runtime primitive provided by the selected Bend backend.
# Inputs in order: `a: F32, b: F32`.
# Result: `Bool`.
law F32.is_gt:

# Runtime primitive provided by the selected Bend backend.
# Inputs in order: `a: F32, b: F32`.
# Result: `Bool`.
law F32.is_ge:

# Runtime primitive provided by the selected Bend backend.
# Inputs in order: `a: F32`.
# Result: `String`.
law F32.show:

# Runtime primitive provided by the selected Bend backend.
# Inputs in order: `a: F32`.
# Result: `U32`.
law F32.bits:

# Runtime primitive provided by the selected Bend backend.
# Inputs in order: `s: String`.
# Result: `Maybe<&2, F32>`.
law F32.read:

# Returns `F32`. Call as `F32.min(a, b)`.
def F32.min(a: F32, b: F32) -> F32:

# Returns `F32`. Call as `F32.max(a, b)`.
def F32.max(a: F32, b: F32) -> F32:

# Returns `F32`. Call as `F32.clamp(x, lo, hi)`.
def F32.clamp(x: F32, lo: F32, hi: F32) -> F32:

# At t = 0 and t = 1 return that endpoint as is, keeping signed zero and never
# multiplying the other one (an infinite endpoint would give NaN). Between them
# the weighted sum avoids overflowing b - a for finite endpoints of opposite
# signs.
def F32.lerp(a: F32, b: F32, t: F32) -> F32:

# Returns `F32`. Call as `F32.lerp.zero(a, b, t, zero)`.
def F32.lerp.zero(a: F32, b: F32, +t: F32, zero: Bool) -> F32:

# Returns `F32`. Call as `F32.lerp.one(a, b, t, one)`.
def F32.lerp.one(a: F32, b: F32, +t: F32, one: Bool) -> F32:

# Returns `F32`. Call as `F32.square(a)`.
def F32.square(a: F32) -> F32:

# Outside [2^-60, 2^60] the squares would overflow or underflow, so scale
# both sides by a power of two first; inside, the scale is 1 and exact.
def F32.hypot(a: F32, b: F32) -> F32:

# A rounded zero keeps the input sign, including at the negative half.
def F32.round.zero(a: F32, r: F32, zero: Bool) -> F32:

# Returns `F32`. Call as `F32.round(a)`.
def F32.round(a: F32) -> F32:

# Returns `F32`. Call as `F32.pi()`.
def F32.pi() -> F32:

# The full Nat conversion is intrinsic on every backend, like U32.to_f32.
# Inputs in order: `n: Nat`.
# Result: `F32`.
law F32.from_nat:

# Preserve the direct cast below 2^32; wider Nats need both word halves.
# Past 2^48-1 no Nat fits, so the direct cast gives 0.
def F32.to_nat.wide(+a: F32, wide: Bool) -> Nat:

# Returns `Nat`. Call as `F32.to_nat(a)`.
def F32.to_nat(a: F32) -> Nat:

# F32.show with a point before an e, or at the end, when it has none
def F32.show.dot(s: String) -> String:

# Returns `String`. Call as `F32.show.dot.at(c, t, stop, e)`.
def F32.show.dot.at(+c: U32, t: String, stop: Bool, e: Bool) -> String:
