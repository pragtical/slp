# Pattern match on `Nil{}`, `Con{head: A, tail: List<a, A>}`.
type List<a, -A: Kind(a)> is Kind(a):

# Apply `f` to every element in order, producing a list of results. Supply the input and output types before the function.
def List.map(~A: Type, ~B: Type, ~f: A -> B, xs: List<A>) -> List<B>:

# Count the elements in a list. The empty list has length zero.
def List.length(a, -A: Kind(a), xs: List<a, A>) -> Nat:

# Returns `List<a, A>`. Call as `List.append(a, A, xs, ys)`.
def List.append(a, -A: Kind(a), xs: List<a, A>, ys: List<a, A>) -> List<a, A>:

# Returns `List<a, A>`. Call as `List.concat(a, A, xss)`.
def List.concat(a, -A: Kind(a), xss: List<a, List<a, A>>) -> List<a, A>:

# Returns `List<a, A>`. Call as `List.reverse.go(a, A, xs, acc)`.
def List.reverse.go(a, -A: Kind(a), xs: List<a, A>, acc: List<a, A>) -> List<a, A>:

# Reverse the element order. For example, reversing `[1, 2, 3]` gives `[3, 2, 1]`.
def List.reverse(a, -A: Kind(a), xs: List<a, A>) -> List<a, A>:

# Returns `Bool`. Call as `List.is_empty(a, A, xs)`.
def List.is_empty(a, -A: Kind(a), xs: List<a, A>) -> Bool:

# Returns `Maybe<a, A>`. Call as `List.head(a, A, xs)`.
def List.head(a, -A: Kind(a), xs: List<a, A>) -> Maybe<a, A>:

# Returns `List<a, A>`. Call as `List.tail(a, A, xs)`.
def List.tail(a, -A: Kind(a), xs: List<a, A>) -> List<a, A>:

# Returns `A`. Call as `List.last.go(a, A, xs, last)`.
def List.last.go(a, -A: Kind(a), xs: List<a, A>, last: A) -> A:

# Returns `Maybe<a, A>`. Call as `List.last(a, A, xs)`.
def List.last(a, -A: Kind(a), xs: List<a, A>) -> Maybe<a, A>:

# Returns `Maybe<a, A>`. Call as `List.get(a, A, xs, n)`.
def List.get(a, -A: Kind(a), xs: List<a, A>, n: Nat) -> Maybe<a, A>:

# Returns `List<a, A>`. Call as `List.set(a, A, xs, n, x)`.
def List.set(a, -A: Kind(a), xs: List<a, A>, n: Nat, x: A) -> List<a, A>:

# Returns `List<a, A>`. Call as `List.take(a, A, xs, n)`.
def List.take(a, -A: Kind(a), xs: List<a, A>, n: Nat) -> List<a, A>:

# Returns `List<a, A>`. Call as `List.drop(a, A, xs, n)`.
def List.drop(a, -A: Kind(a), xs: List<a, A>, n: Nat) -> List<a, A>:

# Returns `List<&1, A & B>`. Call as `List.zip(a, A, b, B, xs, ys)`.
def List.zip( a, -A: Kind(a), b, -B: Kind(b), xs: List<a, A>, ys: List<b, B> ) -> List<&1, A & B>:

# Returns `List<&2, Nat>`. Call as `List.range.go(n, acc)`.
def List.range.go(+n: Nat, acc: List<&2, Nat>) -> List<&2, Nat>:

# Returns `List<&2, Nat>`. Call as `List.range(n)`.
def List.range(n: Nat) -> List<&2, Nat>:

# Returns `List<&2, A>`. Call as `List.replicate(A, n, x)`.
def List.replicate(-A: Data, n: Nat, +x: A) -> List<&2, A>:

# Returns `List<&2, A>`. Call as `List.filter.put(A, h, r, keep)`.
def List.filter.put(-A: Data, h: A, r: List<&2, A>, keep: Bool) -> List<&2, A>:

# Returns `List<&2, A>`. Call as `List.filter(A, f, xs)`.
def List.filter(~A: Data, ~f: A -> Bool, xs: List<&2, A>) -> List<&2, A>:

# Returns `B`. Call as `List.foldl(a, A, B, f, xs, acc)`.
def List.foldl( ~a: Quant, ~A: Kind(a), ~B: Type, ~f: B -> A -> B, xs: List<a, A>, acc: B ) -> B:

# Returns `B`. Call as `List.foldr(a, A, B, f, xs, z)`.
def List.foldr( ~a: Quant, ~A: Kind(a), ~B: Type, ~f: A -> B -> B, xs: List<a, A>, z: B ) -> B:

# Searches stop at the first decisive predicate; later elements are not tested.
def List.any.if(rest: Unit -> Bool, hit: Bool) -> Bool:

# Returns `Bool`. Call as `List.any(a, A, f, xs)`.
def List.any(~a: Quant, ~A: Kind(a), ~f: A -> Bool, xs: List<a, A>) -> Bool:

# Returns `Bool`. Call as `List.all.if(rest, hit)`.
def List.all.if(rest: Unit -> Bool, hit: Bool) -> Bool:

# Returns `Bool`. Call as `List.all(a, A, f, xs)`.
def List.all(~a: Quant, ~A: Kind(a), ~f: A -> Bool, xs: List<a, A>) -> Bool:

# Returns `Maybe<&2, A>`. Call as `List.find.if(A, h, rest, hit)`.
def List.find.if(-A: Data, h: A, rest: Unit -> Maybe<&2, A>, hit: Bool) -> Maybe<&2, A>:

# Returns `Maybe<&2, A>`. Call as `List.find(A, f, xs)`.
def List.find(~A: Data, ~f: A -> Bool, xs: List<&2, A>) -> Maybe<&2, A>:

# Returns `Bool`. Call as `List.contains(A, eq, xs, x)`.
def List.contains( ~A: Data, ~eq: A -> A -> Bool, xs: List<&2, A>, +x: A ) -> Bool:

# Returns `List<&2, A> & List<&2, A> & List<&2, A>`. Call as `List.merge.step(A, acc, x, xt, y, yt, le)`.
def List.merge.step( -A: Data, acc: List<&2, A>, x: A, xt: List<&2, A>, y: A, yt: List<&2, A>, le: Bool ) -> List<&2, A> & List<&2, A> & List<&2, A>:

# The fuel bounds the steps: a sort passes its length, enough for any merge.
def List.merge.go( ~A: Data, ~le: A -> A -> Bool, fuel: Nat, st: List<&2, A> & List<&2, A> & List<&2, A> ) -> List<&2, A>:

# Returns `List<&2, A>`. Call as `List.sort.pair(A, x, y, le)`.
def List.sort.pair(-A: Data, x: A, y: A, le: Bool) -> List<&2, A>:

# Start with the first pass's sorted pairs, without building singleton runs.
def List.sort.pairs(~A: Data, ~le: A -> A -> Bool, xs: List<&2, A>) -> List<&2, List<&2, A>>:

# Returns `List<&2, List<&2, A>>`. Call as `List.sort.pass(A, le, n, runs)`.
def List.sort.pass( ~A: Data, ~le: A -> A -> Bool, +n: Nat, runs: List<&2, List<&2, A>> ) -> List<&2, List<&2, A>>:

# Returns `List<&2, A>`. Call as `List.sort.go(A, le, fuel, n, runs)`.
def List.sort.go( ~A: Data, ~le: A -> A -> Bool, fuel: Nat, +n: Nat, runs: List<&2, List<&2, A>> ) -> List<&2, A>:

# Returns `List<&2, A>`. Call as `List.sort(A, le, xs)`.
def List.sort(~A: Data, ~le: A -> A -> Bool, xs: List<&2, A>) -> List<&2, A>:

# Returns `IO(Unit)`. Call as `List.for_each(a, A, f, xs)`.
def List.for_each( ~a: Quant, ~A: Kind(a), ~f: A -> IO(Unit), xs: List<a, A> ) -> IO(Unit):

# Returns `String`. Call as `List.show.go(a, A, f, xs)`.
def List.show.go(~a: Quant, ~A: Kind(a), ~f: A -> String, xs: List<a, A>) -> String:

# Returns `String`. Call as `List.show(a, A, f, xs)`.
def List.show(~a: Quant, ~A: Kind(a), ~f: A -> String, xs: List<a, A>) -> String:
