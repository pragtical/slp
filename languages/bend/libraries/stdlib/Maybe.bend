# Pattern match on `None{}`, `Some{value: A}`.
type Maybe<a, -A: Kind(a)> is Kind(a):

# Returns `Maybe<a, A>`. Call as `Maybe.pure(a, A, x)`.
def Maybe.pure(a, -A: Kind(a), x: A) -> Maybe<a, A>:

# Returns `Maybe<a, B>`. Call as `Maybe.bind(a, A, B, m, f)`.
def Maybe.bind( a, -A: Kind(a), -B: Kind(a), m: Maybe<a, A>, f: A -> Maybe<a, B> ) -> Maybe<a, B>:

# Returns `A`. Call as `Maybe.default(a, A, m, d)`.
def Maybe.default(a, -A: Kind(a), m: Maybe<a, A>, d: A) -> A:

# Returns `Bool`. Call as `Maybe.is_some(a, A, m)`.
def Maybe.is_some(a, -A: Kind(a), m: Maybe<a, A>) -> Bool:

# Returns `Bool`. Call as `Maybe.is_none(a, A, m)`.
def Maybe.is_none(a, -A: Kind(a), m: Maybe<a, A>) -> Bool:

# Returns `Maybe<a, B>`. Call as `Maybe.map(a, A, B, f, m)`.
def Maybe.map( a, -A: Kind(a), -B: Kind(a), f: A -> B, m: Maybe<a, A> ) -> Maybe<a, B>:

# Returns `Maybe<a, A>`. Call as `Maybe.or(a, A, m, n)`.
def Maybe.or(a, -A: Kind(a), m: Maybe<a, A>, n: Maybe<a, A>) -> Maybe<a, A>:

# Returns `String`. Call as `Maybe.show(a, A, f, m)`.
def Maybe.show(~a: Quant, ~A: Kind(a), ~f: A -> String, m: Maybe<a, A>) -> String:
