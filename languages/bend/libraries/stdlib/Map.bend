# Pattern match on `MTip{}`, `MLeaf{key: String, val: V}`, `MNode{pos: Nat, lo: Map<a, V>, hi: Map<a, V>}`.
type Map<a, -V: Kind(a)> is Kind(a):

# Returns `Bool`. Call as `Map.bit.u(x, k)`.
def Map.bit.u(x: U32, k: Nat) -> Bool:

# Returns `Char & Bool`. Call as `Map.bit.chr(c, off)`.
def Map.bit.chr(c: Char, off: Nat) -> Char & Bool:

# Returns `String & Bool`. Call as `Map.bit.go.chr(t, r)`.
def Map.bit.go.chr(t: String, r: Char & Bool) -> String & Bool:

# Returns `String & Bool`. Call as `Map.bit.go.rec(c, r)`.
def Map.bit.go.rec(c: Char, r: String & Bool) -> String & Bool:

# Returns `String & Bool`. Call as `Map.bit.go(key, ci, off)`.
def Map.bit.go(key: String, ci: Nat, off: Nat) -> String & Bool:

# Returns `String & Bool`. Call as `Map.bit.at(key, co)`.
def Map.bit.at(key: String, co: Nat & Nat) -> String & Bool:

# Returns `String & Bool`. Call as `Map.bit(key, pos)`.
def Map.bit(key: String, pos: Nat) -> String & Bool:

# Runtime primitive provided by the selected Bend backend.
# Inputs in order: `n: Nat, +x: U32`.
# Result: `Nat`.
law Map.msb.u:

# Returns `Nat`. Call as `Map.msb.u.if(p, x2, z)`.
def Map.msb.u.if(p: Nat, x2: U32, z: Bool) -> Nat:

# Use `Map.msb.u(n, x)` with the types specified by the corresponding law.
def Map.msb.u(n, x):

# Returns `Nat`. Call as `Map.diff.chr(x)`.
def Map.diff.chr(x: U32) -> Nat:

# Returns `Nat & Bool`. Call as `Map.diff.step(x, y)`.
def Map.diff.step(x: Char, y: Char) -> Nat & Bool:

# Runtime primitive provided by the selected Bend backend.
# Inputs in order: `a: String, b: String, n: Nat`.
# Result: `Maybe<&2, Nat>`.
law Map.diff:

# Map.diff walks two keys once: None if they are equal, else the bit where
# they first differ (n is the bits before a and b).
def Map.diff.fin(xt: String, yt: String, n: Nat, rc: Nat & Bool) -> Maybe<&2, Nat>:

# Use `Map.diff(a, b, n)` with the types specified by the corresponding law.
def Map.diff(a, b, n):

# Returns `Map<a, V>`. Call as `Map.new(a, V)`.
def Map.new(a, -V: Kind(a)) -> Map<a, V>:

# Map.upd.go, Map.ins.go, Map.has.go and Map.pop.go take the node they are
# in, whole, and the key's bit at it: the child they descend into is that
# node's field, a node rebuilt
def Map.ins.splice.bit( a, -V: Kind(a), x: V, rest: Map<a, V>, pb: Nat, kb: String & Bool ) -> Map<a, V>:

# Returns `Map<a, V>`. Call as `Map.ins.splice(a, V, p, key, x, rest)`.
def Map.ins.splice( a, -V: Kind(a), +p: Nat, key: String, x: V, rest: Map<a, V> ) -> Map<a, V>:

# t says whether the key splits deeper than node: else it goes above
def Map.ins.go( -a: Quant, -V: Kind(a), node: Map<a, V>, x: V, +p: Nat, kb: String & Bool, t: Bool ) -> Map<a, V>:

# Returns `Map<a, V>`. Call as `Map.ins(a, V, m, key, x, p)`.
def Map.ins( -a: Quant, -V: Kind(a), m: Map<a, V>, key: String, x: V, +p: Nat ) -> Map<a, V>:

# Returns `Map<a, V> & R`. Call as `Map.lo(a, V, R, p2, hi, r0)`.
def Map.lo( a, -V: Kind(a), -R: Type, p2: Nat, hi: Map<a, V>, r0: Map<a, V> & R ) -> Map<a, V> & R:

# Returns `Map<a, V> & R`. Call as `Map.hi(a, V, R, p2, lo, r0)`.
def Map.hi( a, -V: Kind(a), -R: Type, p2: Nat, lo: Map<a, V>, r0: Map<a, V> & R ) -> Map<a, V> & R:

# Map.set walks to the nearest leaf once: a leaf with the same key takes x
# there and the walk hands back None; else it hands back x, the key and the
# bit where the key leaves the leaf's, for Map.ins (no bit at a tip: x
# becomes the whole map).
def Map.upd.fin( -a: Quant, -V: Kind(a), v: V, x: V, k: String, key: String, d: Maybe<&2, Nat> ) -> Map<a, V> & Maybe<a, V> & String & Maybe<&2, Nat>:

# Returns `Map<a, V> & Maybe<a, V> & String & Maybe<&2, Nat>`. Call as `Map.upd.leaf(a, V, v, x, k, key)`.
def Map.upd.leaf(-a: Quant, -V: Kind(a), v: V, x: V, +k: String, +key: String) -> Map<a, V> & Maybe<a, V> & String & Maybe<&2, Nat>:

# Returns `Map<a, V> & Maybe<a, V> & String & Maybe<&2, Nat>`. Call as `Map.upd.go(a, V, node, x, kb)`.
def Map.upd.go(-a: Quant, -V: Kind(a), node: Map<a, V>, x: V, kb: String & Bool) -> Map<a, V> & Maybe<a, V> & String & Maybe<&2, Nat>:

# Returns `Map<a, V>`. Call as `Map.set.fin(a, V, r)`.
def Map.set.fin(a, -V: Kind(a), r: Map<a, V> & Maybe<a, V> & String & Maybe<&2, Nat>) -> Map<a, V>:

# Returns `Map<a, V>`. Call as `Map.set(a, V, m, key, x)`.
def Map.set(a, -V: Kind(a), m: Map<a, V>, key: String, x: V) -> Map<a, V>:

# Returns `Map<a, V> & Bool`. Call as `Map.has.leaf(a, V, v, key, k)`.
def Map.has.leaf(a, -V: Kind(a), v: V, key: String, +k: String) -> Map<a, V> & Bool:

# Returns `Map<a, V> & Bool`. Call as `Map.has.go(a, V, node, kb)`.
def Map.has.go(-a: Quant, -V: Kind(a), node: Map<a, V>, kb: String & Bool) -> Map<a, V> & Bool:

# Returns `Map<a, V> & Bool`. Call as `Map.has(a, V, m, key)`.
def Map.has(-a: Quant, -V: Kind(a), m: Map<a, V>, key: String) -> Map<a, V> & Bool:

# Returns `Map<&2, V> & V`. Call as `Map.get.leaf.eq(V, d, v, k, found)`.
def Map.get.leaf.eq(-V: Data, d: V, +v: V, k: String, found: Bool) -> Map<&2, V> & V:

# Returns `Map<&2, V> & V`. Call as `Map.get.leaf(V, d, v, key, k)`.
def Map.get.leaf(-V: Data, d: V, +v: V, key: String, +k: String) -> Map<&2, V> & V:

# Map.get.go carries a cursor into the key: trie positions only grow on the
# way down, so each level drops the characters between its position and the
# child's instead of walking the key's shared prefix from its head again.
def Map.get.bit(rest: String, off: Nat) -> Bool:

# Most steps down the trie move 0 or 1 characters: those skip String.drop,
# which rebuilds the head on a 0 step and recurses on a 1 step
def Map.get.skip(n: Nat, s: String) -> String:

# Returns `Map<&2, V> & V`. Call as `Map.get.go(V, node, d, key, rest, ci, b)`.
def Map.get.go( -V: Data, node: Map<&2, V>, d: V, key: String, +rest: String, ci: Nat, b: Bool ) -> Map<&2, V> & V:

# Returns `Map<&2, V> & V`. Call as `Map.get(V, d, m, key)`.
def Map.get(-V: Data, d: V, m: Map<&2, V>, key: String) -> Map<&2, V> & V:

# Returns `Map<a, V> & Maybe<a, V>`. Call as `Map.pop.lo(a, V, pos, hi, r0)`.
def Map.pop.lo( a, -V: Kind(a), pos: Nat, hi: Map<a, V>, r0: Map<a, V> & Maybe<a, V> ) -> Map<a, V> & Maybe<a, V>:

# Returns `Map<a, V> & Maybe<a, V>`. Call as `Map.pop.hi(a, V, pos, lo, r0)`.
def Map.pop.hi( a, -V: Kind(a), pos: Nat, lo: Map<a, V>, r0: Map<a, V> & Maybe<a, V> ) -> Map<a, V> & Maybe<a, V>:

# Returns `Map<a, V> & Maybe<a, V>`. Call as `Map.pop.leaf.eq(a, V, v, k, found)`.
def Map.pop.leaf.eq(a, -V: Kind(a), v: V, k: String, found: Bool) -> Map<a, V> & Maybe<a, V>:

# Returns `Map<a, V> & Maybe<a, V>`. Call as `Map.pop.leaf(a, V, v, key, k)`.
def Map.pop.leaf(a, -V: Kind(a), v: V, key: String, +k: String) -> Map<a, V> & Maybe<a, V>:

# Returns `Map<a, V> & Maybe<a, V>`. Call as `Map.pop.go(a, V, node, kb)`.
def Map.pop.go(-a: Quant, -V: Kind(a), node: Map<a, V>, kb: String & Bool) -> Map<a, V> & Maybe<a, V>:

# Returns `Map<a, V> & Maybe<a, V>`. Call as `Map.pop(a, V, m, key)`.
def Map.pop(-a: Quant, -V: Kind(a), m: Map<a, V>, key: String) -> Map<a, V> & Maybe<a, V>:

# Returns `Map<a, V>`. Call as `Map.del.fin(a, V, r)`.
def Map.del.fin(a, -V: Kind(a), r: Map<a, V> & Maybe<a, V>) -> Map<a, V>:

# Returns `Map<a, V>`. Call as `Map.del(a, V, m, key)`.
def Map.del(a, -V: Kind(a), m: Map<a, V>, key: String) -> Map<a, V>:

# Returns `List<a, Sigma<&2, a, String, _ => V>>`. Call as `Map.to_list.go(a, V, m)`.
def Map.to_list.go( a, -V: Kind(a), m: Map<a, V>, acc: List<a, Sigma<&2, a, String, _ => V>> ) -> List<a, Sigma<&2, a, String, _ => V>>:

# Returns `List<a, Sigma<&2, a, String, _ => V>>`. Call as `Map.to_list(a, V, m)`.
def Map.to_list(a, -V: Kind(a), m: Map<a, V>) -> List<a, Sigma<&2, a, String, _ => V>>:

# Returns `List<&2, String>`. Call as `Map.keys.go(a, V, m, acc)`.
def Map.keys.go(a, -V: Kind(a), m: Map<a, V>, acc: List<&2, String>) -> List<&2, String>:

# Returns `List<&2, String>`. Call as `Map.keys(a, V, m)`.
def Map.keys(a, -V: Kind(a), m: Map<a, V>) -> List<&2, String>:

# Returns `Map<a, V>`. Call as `Map.from_list.go(a, V, kvs)`.
def Map.from_list.go( a, -V: Kind(a), kvs: List<a, Sigma<&2, a, String, _ => V>>, m: Map<a, V> ) -> Map<a, V>:

# Returns `Map<a, V>`. Call as `Map.from_list(a, V)`.
def Map.from_list(a, -V: Kind(a), kvs: List<a, Sigma<&2, a, String, _ => V>>) -> Map<a, V>:

# Returns `Map<a, V>`. Call as `Map.union.into(a, V, m, n)`.
def Map.union.into(a, -V: Kind(a), m: Map<a, V>, n: Map<a, V>) -> Map<a, V>:

# Returns `Map<a, V>`. Call as `Map.union(a, V, m, n)`.
def Map.union(a, -V: Kind(a), m: Map<a, V>, n: Map<a, V>) -> Map<a, V>:

# Returns `Nat`. Call as `Map.size(a, V, m)`.
def Map.size(a, -V: Kind(a), m: Map<a, V>) -> Nat:

# Returns `List<a, V>`. Call as `Map.values.go(a, V, m, acc)`.
def Map.values.go(a, -V: Kind(a), m: Map<a, V>, acc: List<a, V>) -> List<a, V>:

# Returns `List<a, V>`. Call as `Map.values(a, V, m)`.
def Map.values(a, -V: Kind(a), m: Map<a, V>) -> List<a, V>:
