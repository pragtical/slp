import std/pegs

## Simple PEG (Parsing expression grammar) matching. Uses no memorization, but uses superoperators and symbol inlining to improve performance. Note: Matching performance is hopefully competitive with optimized regular expression engines.
module pegs

  ## Returns the *PegKind* of a given *Peg* object.
  func kind*(p: Peg): PegKind

  ## Returns the *string* representation of a given *Peg* variant object where present.
  func term*(p: Peg): string

  ## Returns the *char* representation of a given *Peg* variant object where present.
  func ch*(p: Peg): char

  ## Returns the *charChoice* field of a given *Peg* variant object where present.
  func charChoice*(p: Peg): ref set[char]

  ## Returns the *NonTerminal* object of a given *Peg* variant object where present.
  func nt*(p: Peg): NonTerminal

  ## Returns the back-reference index of a captured sub-pattern in the *Captures* object for a given *Peg* variant object where present.
  func index*(p: Peg): range[-MaxSubpatterns..MaxSubpatterns-1]

  ## Yields the child nodes of a *Peg* variant object where present.
  iterator items*(p: Peg): Peg

  ## Yields the indices and child nodes of a *Peg* variant object where present.
  iterator pairs*(p: Peg): (int, Peg)

  ## Gets the name of the symbol represented by the parent *Peg* object variant of a given *NonTerminal*.
  func name*(nt: NonTerminal): string

  ## Gets the line number of the definition of the parent *Peg* object variant of a given *NonTerminal*.
  func line*(nt: NonTerminal): int

  ## Gets the column number of the definition of the parent *Peg* object variant of a given *NonTerminal*.
  func col*(nt: NonTerminal): int

  ## Gets the *NonTerminalFlag*-typed flags field of the parent *Peg* variant object of a given *NonTerminal*.
  func flags*(nt: NonTerminal): set[NonTerminalFlag]

  ## Gets the *Peg* object representing the rule definition of the parent *Peg* object variant of a given *NonTerminal*.
  func rule*(nt: NonTerminal): Peg

  ## constructs a PEG from a terminal string
  func term*(t: string): Peg
  ## constructs a PEG from a terminal string; ignore case for matching
  func termIgnoreCase*(t: string): Peg
  ## constructs a PEG from a terminal string; ignore style for matching
  func termIgnoreStyle*(t: string): Peg

  ## constructs a PEG from a terminal char
  func term*(t: char): Peg

  ## constructs a PEG from a character set `s`
  func charSet*(s: set[char]): Peg
  ## constructs a sequence with all the PEGs from `a`
  func sequence*(a: varargs[Peg]): Peg

  ## constructs a capture with the PEG `a`
  func capture*(a: Peg = Peg(kind: pkEmpty)): Peg
  ## constructs a back reference of the given `index`. `index` starts counting from 1. `reverse` specifies whether indexing starts from the end of the capture list.
  func backref*(index: range[1..MaxSubpatterns], reverse: bool = false): Peg
  ## constructs a back reference of the given `index`. `index` starts counting from 1. `reverse` specifies whether indexing starts from the end of the capture list. Ignores case for matching.
  func backrefIgnoreCase*(index: range[1..MaxSubpatterns], reverse: bool = false): Peg
  ## constructs a back reference of the given `index`. `index` starts counting from 1. `reverse` specifies whether indexing starts from the end of the capture list. Ignores style for matching.
  func backrefIgnoreStyle*(index: range[1..MaxSubpatterns], reverse: bool = false): Peg
  ## constructs a PEG that consists of the nonterminal symbol
  func nonterminal*(n: NonTerminal): Peg
  ## constructs a nonterminal symbol
  func newNonTerminal*(name: string, line, column: int): NonTerminal
  ## low-level matching proc that implements the PEG interpreter. Use this for maximum efficiency (every other PEG operation ends up calling this proc). Returns -1 if it does not match, else the length of the match
  func rawMatch*(s: string, p: Peg, start: int, c: var Captures): int

  ## Generates an interpreting event parser *proc* according to the specified PEG AST and handler code blocks. The *proc* can be called with a string to be parsed and will execute the handler code blocks whenever their associated grammar element is matched. It returns -1 if the string does not match, else the length of the total match. The following example code evaluates an arithmetic expression defined by a simple PEG:
  template eventParser*(pegAst, handlers: untyped): (proc(s: string): int)

  ## yields all matching *substrings* of `s` that match `pattern`.
  iterator findAll*(s: string, pattern: Peg, start = 0): string
  ## yields all matching *substrings* of `s` that match `pattern`.
  func findAll*(s: string, pattern: Peg, start = 0): seq[string]
  ## same as `find(s, pattern, start) >= 0`
  func contains*(s: string, pattern: Peg, start = 0): bool
  ## returns true if `s` starts with the pattern `prefix`
  func startsWith*(s: string, prefix: Peg, start = 0): bool
  ## returns true if `s` ends with the pattern `suffix`
  func endsWith*(s: string, suffix: Peg, start = 0): bool
  ## Substitute matched text using a format string with capture references.
  func replacef*(s: string, sub: Peg, by: string): string
  ## Replaces `sub` in `s` by the string `by`. Captures cannot be accessed in `by`.
  func replace*(s: string, sub: Peg, by = ""): string

  ## Splits the string `s` into substrings.
  iterator split*(s: string, sep: Peg): string
  ## Splits the string `s` into substrings.
  func split*(s: string, sep: Peg): seq[string]

  ## constructs a Peg object from `pattern`. `filename`, `line`, `col` are used for error messages, but they only provide start offsets. `parsePeg` keeps track of line and column numbers within `pattern`.
  func parsePeg*(pattern: string, filename = "pattern", line = 1, col = 0): Peg

  ## constructs a Peg object from the `pattern`. The short name has been chosen to encourage its use as a raw string modifier:
  func peg*(pattern: string): Peg

  ## escapes `s` so that it is matched verbatim when used as a peg.
  func escapePeg*(s: string): string
