# Pattern match on `LT{}`, `EQ{}`, `GT{}`.
type Cmp is Data:

# Returns `Bool`. Call as `Cmp.is_lt(c)`.
def Cmp.is_lt(c: Cmp) -> Bool:

# Returns `Bool`. Call as `Cmp.is_eq(c)`.
def Cmp.is_eq(c: Cmp) -> Bool:

# Returns `Bool`. Call as `Cmp.is_gt(c)`.
def Cmp.is_gt(c: Cmp) -> Bool:

# Returns `Bool`. Call as `Cmp.is_le(c)`.
def Cmp.is_le(c: Cmp) -> Bool:

# Returns `Bool`. Call as `Cmp.is_ge(c)`.
def Cmp.is_ge(c: Cmp) -> Bool:
