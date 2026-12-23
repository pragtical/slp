# Pattern match on `ALeaf{value: T}`, `ANode{xs: Array<T>, ys: Array<T>}`.
type Array<-T: Type> is Type:

# Returns `Array<T> & U32`. Call as `Array.size.node(T, ys, r)`.
def Array.size.node(-T: Type, ys: Array<T>, r: Array<T> & U32) -> Array<T> & U32:

# Returns `Array<T> & U32`. Call as `Array.size(T, a)`.
def Array.size(-T: Type, a: Array<T>) -> Array<T> & U32:

# Returns `Array<T> & T`. Call as `Array.swap.lo(T, ys, r)`.
def Array.swap.lo(-T: Type, ys: Array<T>, r: Array<T> & T) -> Array<T> & T:

# Returns `Array<T> & T`. Call as `Array.swap.hi(T, xs, r)`.
def Array.swap.hi(-T: Type, xs: Array<T>, r: Array<T> & T) -> Array<T> & T:

# the recursion descends into a subtree, and z says which: the caller
# computes it from the index and the subtree's half size
def Array.swap.go(-T: Type, a: Array<T>, n: U32, +i: U32, v: T, z: Bool) -> Array<T> & T:

# Returns `Array<T> & T`. Call as `Array.swap.at(T, i, v, an)`.
def Array.swap.at(-T: Type, i: U32, v: T, an: Array<T> & U32) -> Array<T> & T:

# Returns `Array<T> & T`. Call as `Array.swap(T, a, i, v)`.
def Array.swap(-T: Type, a: Array<T>, +i: U32, v: T) -> Array<T> & T:

# Returns `Array<T> & Array<T>`. Call as `Array.clone.node(T, cx, cy)`.
def Array.clone.node( -T: Data, cx: Array<T> & Array<T>, cy: Array<T> & Array<T> ) -> Array<T> & Array<T>:

# Returns `Array<T> & Array<T>`. Call as `Array.clone(T, a)`.
def Array.clone(-T: Data, a: Array<T>) -> Array<T> & Array<T>:

# Returns `Array<T> & Array<T>`. Call as `Array.fork(T, a)`.
def Array.fork(-T: Type, +a: Array<T>) -> Array<T> & Array<T>:

# Returns `Array<T>`. Call as `Array.join(T, a, b)`.
def Array.join(-T: Type, a: Array<T>, b: Array<T>) -> Array<T>:

# Runtime primitive provided by the selected Bend backend.
# Inputs in order: `a: Array<U32>, +i: U32, +v: U32`.
# Result: `Array<U32> & U32`.
law Array.atomic.add:

# Runtime primitive provided by the selected Bend backend.
# Inputs in order: `a: Array<U32>, +i: U32, +v: U32`.
# Result: `Array<U32> & U32`.
law Array.atomic.min:

# Runtime primitive provided by the selected Bend backend.
# Inputs in order: `a: Array<U32>, +i: U32, +v: U32`.
# Result: `Array<U32> & U32`.
law Array.atomic.max:

# Runtime primitive provided by the selected Bend backend.
# Inputs in order: `a: Array<U32>, +i: U32, +v: U32`.
# Result: `Array<U32> & U32`.
law Array.atomic.and:

# Runtime primitive provided by the selected Bend backend.
# Inputs in order: `a: Array<U32>, +i: U32, +v: U32`.
# Result: `Array<U32> & U32`.
law Array.atomic.or:

# Runtime primitive provided by the selected Bend backend.
# Inputs in order: `a: Array<U32>, +i: U32, +v: U32`.
# Result: `Array<U32> & U32`.
law Array.atomic.xor:

# Runtime primitive provided by the selected Bend backend.
# Inputs in order: `a: Array<U32>, +i: U32, +v: U32`.
# Result: `Array<U32> & U32`.
law Array.atomic.exch:

# Runtime primitive provided by the selected Bend backend.
# Inputs in order: `a: Array<U32>, +i: U32, +x: U32, +v: U32`.
# Result: `Array<U32> & U32`.
law Array.atomic.cas:

# Runtime primitive provided by the selected Bend backend.
# Inputs in order: `a: Array<F32>, +i: U32, +v: F32`.
# Result: `Array<F32> & F32`.
law Array.atomic.fadd:

# An Array of depth d holds 2^d cells, each v: d is a depth, not a length
# (14n holds 16384 cells, the first power of two >= 12288). Compiled, d plus
# log2 of T's words per cell is at most 31, and a boxed v stops at depth 23.
def Array.new(-T: Data, +d: Nat, +v: T) -> Array<T>:

# Returns `Array<T>`. Call as `Array.set.fin(T, r)`.
def Array.set.fin(-T: Type, r: Array<T> & T) -> Array<T>:

# Returns `Array<T>`. Call as `Array.set(T, a, i, v)`.
def Array.set(-T: Type, a: Array<T>, i: U32, v: T) -> Array<T>:

# Returns `Array<T> & T`. Call as `Array.get.go(T, a, n, i, z)`.
def Array.get.go(-T: Data, a: Array<T>, n: U32, +i: U32, z: Bool) -> Array<T> & T:

# Returns `Array<T> & T`. Call as `Array.get.at(T, i, an)`.
def Array.get.at(-T: Data, i: U32, an: Array<T> & U32) -> Array<T> & T:

# Returns `Array<T> & T`. Call as `Array.get(T, a, i)`.
def Array.get(-T: Data, a: Array<T>, +i: U32) -> Array<T> & T:

# Returns `Array<T> & T`. Call as `Array.get_unchecked(T, a, i)`.
def Array.get_unchecked(-T: Data, a: Array<T>, +i: U32) -> Array<T> & T:

# Returns `List<T>`. Call as `Array.to_list.go(T, a, acc)`.
def Array.to_list.go(~T: Type, a: Array<T>, acc: List<T>) -> List<T>:

# Returns `List<T>`. Call as `Array.to_list(T, a)`.
def Array.to_list(~T: Type, a: Array<T>) -> List<T>:

# Array.write writes [x0, x1, ...], reading the array in place by index:
# f(s, x) writes s, then x, so each element is one write. Array.show
# returns that text, f(s, x) being s followed by x's text. A pure main
# prints an Array with them.
def Array.write.go( ~T: Data, ~f: String -> T -> IO(Unit), n: Nat, +i: U32, s: String, r: Array<T> & T ) -> IO(Unit):

# Returns `IO(Unit)`. Call as `Array.write.at(T, f, an)`.
def Array.write.at( ~T: Data, ~f: String -> T -> IO(Unit), an: Array<T> & U32 ) -> IO(Unit):

# Returns `IO(Unit)`. Call as `Array.write(T, f, a)`.
def Array.write(~T: Data, ~f: String -> T -> IO(Unit), a: Array<T>) -> IO(Unit):

# Returns `String`. Call as `Array.show.go(T, f, n, i, s, r)`.
def Array.show.go( ~T: Data, ~f: String -> T -> String, n: Nat, +i: U32, s: String, r: Array<T> & T ) -> String:

# Returns `String`. Call as `Array.show.at(T, f, an)`.
def Array.show.at( ~T: Data, ~f: String -> T -> String, an: Array<T> & U32 ) -> String:

# Returns `String`. Call as `Array.show(T, f, a)`.
def Array.show(~T: Data, ~f: String -> T -> String, a: Array<T>) -> String:

# Returns `Array<U>`. Call as `Array.map.go(T, U, f, n, i, b, r)`.
def Array.map.go( ~T: Data, ~U: Data, ~f: T -> U, +n: Nat, +i: U32, b: Array<U>, r: Array<T> & T ) -> Array<U>:

# Returns `Array<U>`. Call as `Array.map.at(T, U, f, v, an)`.
def Array.map.at( ~T: Data, ~U: Data, ~f: T -> U, v: U, an: Array<T> & U32 ) -> Array<U>:

# Returns `Array<U>`. Call as `Array.map.seed(T, U, f, r)`.
def Array.map.seed(~T: Data, ~U: Data, ~f: T -> U, r: Array<T> & T) -> Array<U>:

# Returns `Array<U>`. Call as `Array.map(T, U, f, a)`.
def Array.map(~T: Data, ~U: Data, ~f: T -> U, a: Array<T>) -> Array<U>:
