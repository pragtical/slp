# Use `Empty` as a type in a declaration or a generic argument.
type Empty is Data:

# Returns `A`. Call as `Empty.absurd(A, e)`.
def Empty.absurd(-A: Type, e: Empty) -> A:
