# Pattern match on `Fail{error: E}`, `Done{value: A}`.
type Result<a, b, -E: Kind(a), -A: Kind(b)> is Kind(a <&> b):

# Returns `Result<a, b, E, A>`. Call as `Result.pure(a, b, E, A, x)`.
def Result.pure(a, b, -E: Kind(a), -A: Kind(b), x: A) -> Result<a, b, E, A>:

# Returns `Result<a, b, E, B>`. Call as `Result.bind(a, b, E, A, B, r, f)`.
def Result.bind( a, b, -E: Kind(a), -A: Kind(b), -B: Kind(b), r: Result<a, b, E, A>, f: A -> Result<a, b, E, B> ) -> Result<a, b, E, B>:

# Returns `A`. Call as `Result.default(a, b, E, A, r, d)`.
def Result.default( a, b, -E: Kind(a), -A: Kind(b), r: Result<a, b, E, A>, d: A ) -> A:

# Returns `Bool`. Call as `Result.is_done(a, b, E, A, r)`.
def Result.is_done( a, b, -E: Kind(a), -A: Kind(b), r: Result<a, b, E, A> ) -> Bool:

# Returns `Bool`. Call as `Result.is_fail(a, b, E, A, r)`.
def Result.is_fail( a, b, -E: Kind(a), -A: Kind(b), r: Result<a, b, E, A> ) -> Bool:

# Returns `Result<a, b, E, B>`. Call as `Result.map(a, b, E, A, B, f, r)`.
def Result.map( a, b, -E: Kind(a), -A: Kind(b), -B: Kind(b), f: A -> B, r: Result<a, b, E, A> ) -> Result<a, b, E, B>:
