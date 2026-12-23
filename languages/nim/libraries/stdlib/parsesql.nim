import std/parsesql

## The `parsesql` module implements a high performance SQL file parser. It parses PostgreSQL syntax and the SQL ANSI standard.
module parsesql
  ## Construct a syntax tree node of the requested kind. Add child nodes before traversing the result.
  proc newNode*(k: SqlNodeKind): SqlNode
  ## Construct a syntax tree node of the requested kind. Add child nodes before traversing the result.
  proc newNode*(k: SqlNodeKind, s: string): SqlNode
  ## Construct a syntax tree node of the requested kind. Add child nodes before traversing the result.
  proc newNode*(k: SqlNodeKind, sons: seq[SqlNode]): SqlNode
  ## Number of elements currently in use, independent of the amount of reserved storage.
  proc len*(n: SqlNode): int
  ## Append a value after the last occupied position, growing the logical length.
  proc add*(father, n: SqlNode)

  ## Converts an SQL abstract syntax tree to its string representation.
  proc renderSql*(n: SqlNode, upperCase = false): string
  ## Render the nesting and node kinds of the tree as text for inspection.
  proc treeRepr*(s: SqlNode): string

  ## parses the SQL from `input` into an AST and returns the AST. `filename` is only used for error messages. Syntax errors raise an `SqlParseError` exception.
  proc parseSql*(input: Stream, filename: string, considerTypeParams = false): SqlNode

  ## parses the SQL from `input` into an AST and returns the AST. `filename` is only used for error messages. Syntax errors raise an `SqlParseError` exception.
  proc parseSql*(input: string, filename = "", considerTypeParams = false): SqlNode
