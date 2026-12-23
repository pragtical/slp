# Pattern match on `Chr{code: U32}`.
type Char is Data:

# Returns `(Char & Char) & Cmp`. Call as `Char.cmp(a, b)`.
def Char.cmp(a: Char, b: Char) -> (Char & Char) & Cmp:

# Returns `U32`. Call as `Char.to_u32(c)`.
def Char.to_u32(c: Char) -> U32:

# Returns `Char`. Call as `Char.from_u32(x)`.
def Char.from_u32(x: U32) -> Char:

# Returns `Bool`. Call as `Char.is_eq(a, b)`.
def Char.is_eq(a: Char, b: Char) -> Bool:

# Returns `Bool`. Call as `Char.is_digit(c)`.
def Char.is_digit(c: Char) -> Bool:

# Returns `Bool`. Call as `Char.is_upper(c)`.
def Char.is_upper(c: Char) -> Bool:

# Returns `Bool`. Call as `Char.is_lower(c)`.
def Char.is_lower(c: Char) -> Bool:

# Returns `Bool`. Call as `Char.is_alpha(c)`.
def Char.is_alpha(+c: Char) -> Bool:

# Returns `Bool`. Call as `Char.is_space(c)`.
def Char.is_space(c: Char) -> Bool:

# Returns `Char`. Call as `Char.to_upper(c)`.
def Char.to_upper(c: Char) -> Char:

# Returns `Char`. Call as `Char.to_lower(c)`.
def Char.to_lower(c: Char) -> Char:

# Returns `String`. Call as `Char.quote.at(x, k, plain, raw)`.
def Char.quote.at(+x: U32, k: U32, plain: Bool, raw: Bool) -> String:

# c as a quote q holds it: \n \t \r \0 \\ and q escaped; a control, a
# surrogate or a code past Unicode as \u{hex}
def Char.quote(+q: U32, c: Char) -> String:

# Returns `String`. Call as `Char.show(c)`.
def Char.show(c: Char) -> String:
