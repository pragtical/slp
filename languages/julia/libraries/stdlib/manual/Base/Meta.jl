using Base.Meta

"""
Takes the expression x and returns an equivalent expression in lowered form for executing in module m. See also code_lowered.
"""
lower(m, x)::Any

"""
Parse the expression string and return an expression (which could later be passed to eval for execution). 
"""
parse(str, start; greedy=true, raise=true, depwarn=true, filename="none")::Any

"""
Parse the expression string greedily, returning a single expression. An error is thrown if there are additional characters after the first expression. If raise is true (default), syntax errors will raise an error; otherwise, parse will return an expression that will raise an error upon evaluation. If depwarn is false, deprecation warnings will be suppressed. The filename argument is used to display diagnostics when an error is raised.
"""
parse(str; raise=true, depwarn=true, filename="none")::Any

"""
The expression passed to the parse function could not be interpreted as a valid Julia expression.
"""
ParseError(msg)::Any

"""
Quote expression ex to produce an expression with head quote. This can for instance be used to represent objects of type Expr in the AST. See also the manual section about QuoteNode.
"""
quot(ex)::Expr

"""
Return whether the symbol or string s contains characters that are parsed as a valid ordinary identifier (not a binary/unary operator) in Julia code; see also Base.isoperator.
"""
isidentifier(s)::Bool

"""
Return true if the symbol can be used as an operator, false otherwise.
"""
isoperator(s::Symbol)::Any

"""
Return true if the symbol can be used as a unary (prefix) operator, false otherwise.
"""
isunaryoperator(s::Symbol)::Any

"""
Return true if the symbol can be used as a binary (infix) operator, false otherwise.
"""
isbinaryoperator(s::Symbol)::Any

"""
Show expression ex as a lisp style S-expression.
"""
show_sexpr([io::IO,], ex)::Any
