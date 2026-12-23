"""
Token constants.
"""

ENDMARKER: int
"""
Token value that indicates the end of input. Used in top-level grammar rules.
"""

NAME: int
"""
Token value that indicates an identifier or keyword.
"""

NUMBER: int
"""
Token value that indicates a numeric literal
"""

STRING: int
"""
Token value that indicates a string or byte literal, excluding formatted string literals. The token string is not interpreted: it includes the surrounding quotation marks and the prefix (if given); backslashes are included literally, without processing escape sequences.
"""

NEWLINE: int
"""
Token value that indicates the end of a logical line.
"""

INDENT: int
"""
Token value used at the beginning of a logical line to indicate the start of an indented block.
"""

DEDENT: int
"""
Token value used at the beginning of a logical line to indicate the end of an indented block.
"""

LPAR: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

RPAR: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

LSQB: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

RSQB: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

COLON: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

COMMA: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

SEMI: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

PLUS: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

MINUS: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

STAR: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

SLASH: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

VBAR: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

AMPER: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

LESS: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

GREATER: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

EQUAL: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

DOT: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

PERCENT: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

LBRACE: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

RBRACE: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

EQEQUAL: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

NOTEQUAL: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

LESSEQUAL: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

GREATEREQUAL: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

TILDE: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

CIRCUMFLEX: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

LEFTSHIFT: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

RIGHTSHIFT: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

DOUBLESTAR: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

PLUSEQUAL: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

MINEQUAL: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

STAREQUAL: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

SLASHEQUAL: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

PERCENTEQUAL: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

AMPEREQUAL: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

VBAREQUAL: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

CIRCUMFLEXEQUAL: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

LEFTSHIFTEQUAL: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

RIGHTSHIFTEQUAL: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

DOUBLESTAREQUAL: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

DOUBLESLASH: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

DOUBLESLASHEQUAL: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

AT: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

RARROW: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

ELLIPSIS: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

ATEQUAL: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

AWAIT: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

ASYNC: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

OP: int
"""
A generic token value that indicates an
"""

ERRORTOKEN: int
"""
Token value used to indicate wrong input.
"""

N_TOKENS: int
"""
The number of token types defined in this module.
"""

NT_OFFSET: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

tok_name: dict[int, str]
"""
Dictionary mapping the numeric values of the constants defined in this module back to name strings, allowing more human-readable representation of parse trees to be generated.
"""

COMMENT: int
"""
Token value used to indicate a comment. The parser ignores `!COMMENT` tokens.
"""

NL: int
"""
Token value used to indicate a non-terminating newline.
"""

ENCODING: int
"""
Token value that indicates the encoding used to decode the source bytes into text. The first token returned by `tokenize.tokenize` will always be an `ENCODING` token.
"""

TYPE_COMMENT: int
"""
Token value indicating that a type comment was recognized. Such tokens are produced instead of regular `COMMENT` tokens only with the `ast.PyCF_TYPE_COMMENTS` flag.
"""

TYPE_IGNORE: int
"""
Token value indicating that a `type: ignore` comment was recognized. Such tokens are produced instead of regular `COMMENT` tokens only with the `ast.PyCF_TYPE_COMMENTS` flag.
"""

COLONEQUAL: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

EXACT_TOKEN_TYPES: dict[str, int]
"""
A dictionary mapping the string representation of a token to its numeric code.
"""

SOFT_KEYWORD: int
"""
Token value indicating a soft keyword.
"""

EXCLAMATION: int
"""
Tokenizer symbol. Use `token.tok_name` to find the readable name of a token number. Token numbers vary by Python release.
"""

FSTRING_END: int
"""
Token value used to indicate the end of a f-string.
"""

FSTRING_MIDDLE: int
"""
Token value used for literal text inside an f-string literal, including format specifications.
"""

FSTRING_START: int
"""
Token value used to indicate the beginning of an
"""

TSTRING_START: int
"""
Token value used to indicate the beginning of a template string literal.
"""

TSTRING_MIDDLE: int
"""
Token value used for literal text inside a template string literal including format specifications.
"""

TSTRING_END: int
"""
Token value used to indicate the end of a template string literal.
"""

def ISTERMINAL(x: int) -> bool:
  """
  Return `True` for terminal token values.
  """
  ...

def ISNONTERMINAL(x: int) -> bool:
  """
  Return `True` for non-terminal token values.
  """
  ...

def ISEOF(x: int) -> bool:
  """
  Return `True` if *x* is the marker indicating the end of input.
  """
  ...
