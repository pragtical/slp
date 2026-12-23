# Pattern match on `SNil{}`, `SCon{head: Char, tail: String}`.
type String is Data:

# Returns `String`. Call as `String.append(a, b)`.
def String.append(a: String, b: String) -> String:

# Returns `(String & String) & Cmp`. Call as `String.cmp.rec(h1b, h2b, rr)`.
def String.cmp.rec(h1b: Char, h2b: Char, rr: (String & String) & Cmp) -> (String & String) & Cmp:

# Runtime primitive provided by the selected Bend backend.
# Inputs in order: `a: String, b: String`.
# Result: `(String & String) & Cmp`.
law String.cmp:

# Returns `(String & String) & Cmp`. Call as `String.cmp.fin(t1, t2, hc)`.
def String.cmp.fin(t1: String, t2: String, hc: (Char & Char) & Cmp) -> (String & String) & Cmp:

# Use `String.cmp(a, b)` with the types specified by the corresponding law.
def String.cmp(a, b):

# Runtime primitive provided by the selected Bend backend.
# Inputs in order: `a: String, b: String`.
# Result: `Bool`.
law String.eq:

# Settle the heads before opening the tails, so unequal heads decide even
# when the tails are unknown (in a proof).
def String.eq.go(t1: String, t2: String, same: Bool) -> Bool:

# Use `String.eq(a, b)` with the types specified by the corresponding law.
def String.eq(a, b):

# Count the elements of a string. Use the result as a natural number.
def String.length(s: String) -> Nat:

# Returns `Bool`. Call as `String.is_empty(s)`.
def String.is_empty(s: String) -> Bool:

# Returns `String`. Call as `String.reverse.go(s, acc)`.
def String.reverse.go(s: String, acc: String) -> String:

# Returns `String`. Call as `String.reverse(s)`.
def String.reverse(s: String) -> String:

# c is the order of the chars so far: the walk is one tail call per char
# and builds nothing (String.cmp rebuilds both strings for its callers).
def String.order.go(a: String, b: String, c: Cmp) -> Cmp:

# Returns `Cmp`. Call as `String.order(a, b)`.
def String.order(a: String, b: String) -> Cmp:

# Returns `Bool`. Call as `String.is_lt(a, b)`.
def String.is_lt(a: String, b: String) -> Bool:

# Returns `Bool`. Call as `String.is_le(a, b)`.
def String.is_le(a: String, b: String) -> Bool:

# Returns `Bool`. Call as `String.is_gt(a, b)`.
def String.is_gt(a: String, b: String) -> Bool:

# Returns `Bool`. Call as `String.is_ge(a, b)`.
def String.is_ge(a: String, b: String) -> Bool:

# Runtime primitive provided by the selected Bend backend.
# Inputs in order: `s: String, p: String`.
# Result: `Bool`.
law String.starts_with:

# Runtime primitive provided by the selected Bend backend.
# Inputs in order: `p: String, s: String`.
# Result: `Bool`.
law String.starts_with.go:

# Returns `Bool`. Call as `String.starts_with.go.if(pt, t, same)`.
def String.starts_with.go.if(pt: String, t: String, same: Bool) -> Bool:

# Match the prefix first so an exhausted prefix never inspects the tail.
def String.starts_with.go(p, s):

# Use `String.starts_with(s, p)` with the types specified by the corresponding law.
def String.starts_with(s, p):

# Counts like String.length, but in a loop, so a long s holds no frames.
def String.ends_with.len(s: String, n: Nat) -> Nat:

# A p longer than s drops nothing, so String.eq fails on it.
def String.ends_with(s: String, p: String) -> Bool:

# Runtime primitive provided by the selected Bend backend.
# Inputs in order: `+s: String, +p: String`.
# Result: `Bool`.
law String.contains:

# Returns `Bool`. Call as `String.contains.if(t, p, here)`.
def String.contains.if(t: String, p: String, here: Bool) -> Bool:

# Returns `Bool`. Call as `String.contains.pre(p, s, same)`.
def String.contains.pre(p: String, s: String, same: Bool) -> Bool:

# Returns `Bool`. Call as `String.contains.at(p, h, t)`.
def String.contains.at(p: String, h: Char, t: String) -> Bool:

# Use `String.contains(s, p)` with the types specified by the corresponding law.
def String.contains(s, p):

# Returns `String`. Call as `String.take(s, n)`.
def String.take(s: String, n: Nat) -> String:

# Returns `String`. Call as `String.drop(s, n)`.
def String.drop(s: String, n: Nat) -> String:

# Returns `Maybe<&2, Char>`. Call as `String.get(s, n)`.
def String.get(s: String, n: Nat) -> Maybe<&2, Char>:

# Returns `List<&2, Char>`. Call as `String.to_list(s)`.
def String.to_list(s: String) -> List<&2, Char>:

# Returns `String`. Call as `String.from_list(cs)`.
def String.from_list(cs: List<&2, Char>) -> String:

# Returns `String`. Call as `String.concat(xs)`.
def String.concat(xs: List<&2, String>) -> String:

# Returns `String`. Call as `String.join.go(xs, h, sep)`.
def String.join.go(xs: List<&2, String>, h: String, +sep: String) -> String:

# Returns `String`. Call as `String.join(xs, sep)`.
def String.join(xs: List<&2, String>, +sep: String) -> String:

# Returns `List<&2, String>`. Call as `String.split.push(c, ps)`.
def String.split.push(c: Char, ps: List<&2, String>) -> List<&2, String>:

# Returns `List<&2, String>`. Call as `String.split.fin(c, r, cut)`.
def String.split.fin(c: Char, r: List<&2, String>, cut: Bool) -> List<&2, String>:

# Returns `List<&2, String>`. Call as `String.split(s, sep)`.
def String.split(s: String, +sep: Char) -> List<&2, String>:

# Returns `List<&2, String>`. Call as `String.lines(s)`.
def String.lines(s: String) -> List<&2, String>:

# Returns `String`. Call as `String.repeat(s, n)`.
def String.repeat(+s: String, n: Nat) -> String:

# Returns `String`. Call as `String.to_upper(s)`.
def String.to_upper(s: String) -> String:

# Returns `String`. Call as `String.to_lower(s)`.
def String.to_lower(s: String) -> String:

# Runtime primitive provided by the selected Bend backend.
# Inputs in order: `s: String`.
# Result: `String`.
law String.trim_start:

# Returns `String`. Call as `String.trim_start.if(t, h, space)`.
def String.trim_start.if(t: String, h: Char, space: Bool) -> String:

# Use `String.trim_start(s)` with the types specified by the corresponding law.
def String.trim_start(s):

# Returns `String`. Call as `String.trim_end(s)`.
def String.trim_end(s: String) -> String:

# Returns `String`. Call as `String.trim(s)`.
def String.trim(s: String) -> String:

# Returns `String`. Call as `String.quote.go(s, acc)`.
def String.quote.go(s: String, acc: String) -> String:

# Returns `String`. Call as `String.quote(s)`.
def String.quote(s: String) -> String:
