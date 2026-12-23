# Runtime primitive provided by the selected Bend backend.
# Inputs in order: `-A: Type, -B: Type, -f: A -> B, -a: A, -b: A, e: {a == b : A}`.
# Result: `{f(a) == f(b) : B}`.
law Equal.cong:

# Use `Equal.cong(A, B, f, a, b, e)` with the types specified by the corresponding law.
def Equal.cong(A, B, f, a, b, e):

# Runtime primitive provided by the selected Bend backend.
# Inputs in order: `-A: Type, -a: A, -b: A, e: {a == b : A}`.
# Result: `{b == a : A}`.
law Equal.sym:

# Use `Equal.sym(A, a, b, e)` with the types specified by the corresponding law.
def Equal.sym(A, a, b, e):

# Runtime primitive provided by the selected Bend backend.
# Inputs in order: `-A : Type, -a : A, -b : A, -c : A, ab : {a == b : A}, bc : {b == c : A}`.
# Result: `{a == c : A}`.
law Equal.trans:

# Use `Equal.trans(A, a, b, c, ab, bc)` with the types specified by the corresponding law.
def Equal.trans(A, a, b, c, ab, bc):
