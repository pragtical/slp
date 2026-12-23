// Package ast declares the types used to represent syntax trees for Go packages.
package ast // import "go/ast"

// All node types implement the Node interface.
type Node struct{}

  // Return the position of the first character belonging to this node.
  func (v Node) Pos() token.Pos

  // Return the position immediately after the last character. Use the half-open span from `Pos()` to `End()`.
  func (v Node) End() token.Pos

// All expression nodes implement the Expr interface.
type Expr struct{}

// All statement nodes implement the Stmt interface.
type Stmt struct{}

// All declaration nodes implement the Decl interface.
type Decl struct{}

// A Comment node represents a single //-style or /*-style comment.
type Comment struct{}

  // position of "/" starting the comment
  Slash token.Pos

  // comment text (excluding '\n' for //-style comments)
  Text string

  // Return the source position of the first character belonging to this syntax node.
  func (v Comment) Pos() token.Pos

  // Return the position immediately after the last character belonging to this syntax node. Use `Pos` and `End` as a half-open span.
  func (v Comment) End() token.Pos

// A CommentGroup represents a sequence of comments with no other tokens and no empty lines between.
type CommentGroup struct{}

  // len(List) > 0
  List []*Comment

  // Return the source position of the first character belonging to this syntax node.
  func (v CommentGroup) Pos() token.Pos

  // Return the position immediately after the last character belonging to this syntax node. Use `Pos` and `End` as a half-open span.
  func (v CommentGroup) End() token.Pos

  // Text returns the text of the comment. Comment markers (//, /*, and */), the first space of a line comment, and leading and trailing empty lines are removed. Comment directives like "//line" and "//go:noinline" are also removed. Multiple empty lines are reduced to one, and trailing space on lines is trimmed. Unless the result is empty, it is newline-terminated.
  func (v CommentGroup) Text() string

// A Field represents a Field declaration list in a struct type, a method list in an interface type, or a parameter/result declaration in a signature. [Field.Names] is nil for unnamed parameters (parameter lists which only contain types) and embedded struct fields. In the latter case, the field name is the type name.
type Field struct{}

  // associated documentation; or nil
  Doc *CommentGroup

  // field/method/(type) parameter names; or nil
  Names []*Ident

  // field/method/parameter type; or nil
  Type Expr

  // field tag; or nil
  Tag *BasicLit

  // line comments; or nil
  Comment *CommentGroup

  // Return the source position of the first character belonging to this syntax node.
  func (v Field) Pos() token.Pos

  // Return the position immediately after the last character belonging to this syntax node. Use `Pos` and `End` as a half-open span.
  func (v Field) End() token.Pos

// A FieldList represents a list of Fields, enclosed by parentheses, curly braces, or square brackets.
type FieldList struct{}

  // position of opening parenthesis/brace/bracket, if any
  Opening token.Pos

  // field list; or nil
  List []*Field

  // position of closing parenthesis/brace/bracket, if any
  Closing token.Pos

  // Return the source position of the first character belonging to this syntax node.
  func (v FieldList) Pos() token.Pos

  // Return the position immediately after the last character belonging to this syntax node. Use `Pos` and `End` as a half-open span.
  func (v FieldList) End() token.Pos

  // NumFields returns the number of parameters or struct fields represented by a [FieldList].
  func (v FieldList) NumFields() int

// A BadExpr node is a placeholder for an expression containing syntax errors for which a correct expression node cannot be created.
type BadExpr struct{}

  // position range of bad expression
  From token.Pos

  // position range of bad expression
  To token.Pos

  // Return the source position of the first character belonging to this syntax node.
  func (v BadExpr) Pos() token.Pos

  // Return the position immediately after the last character belonging to this syntax node. Use `Pos` and `End` as a half-open span.
  func (v BadExpr) End() token.Pos

// An Ident node represents an identifier.
type Ident struct{}

  // identifier position
  NamePos token.Pos

  // identifier name
  Name string

  // denoted object, or nil. Deprecated: see Object.
  Obj *Object

  // Return the source position of the first character belonging to this syntax node.
  func (v Ident) Pos() token.Pos

  // Return the position immediately after the last character belonging to this syntax node. Use `Pos` and `End` as a half-open span.
  func (v Ident) End() token.Pos

  // IsExported reports whether id starts with an upper-case letter.
  func (v Ident) IsExported() bool

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v Ident) String() string

// An Ellipsis node stands for the "..." type in a parameter list or the "..." length in an array type.
type Ellipsis struct{}

  // position of "..."
  Ellipsis token.Pos

  // ellipsis element type (parameter lists only); or nil
  Elt Expr

  // Return the source position of the first character belonging to this syntax node.
  func (v Ellipsis) Pos() token.Pos

  // Return the position immediately after the last character belonging to this syntax node. Use `Pos` and `End` as a half-open span.
  func (v Ellipsis) End() token.Pos

// A BasicLit node represents a literal of basic type.
type BasicLit struct{}

  // literal position
  ValuePos token.Pos

  // position immediately after the literal
  ValueEnd token.Pos

  // token.INT, token.FLOAT, token.IMAG, token.CHAR, or token.STRING
  Kind token.Token

  // literal string; e.g. 42, 0x7f, 3.14, 1e-9, 2.4i, 'a', '\x7f', "foo" or `\m\n\o`
  Value string

  // Return the source position of the first character belonging to this syntax node.
  func (v BasicLit) Pos() token.Pos

  // Return the position immediately after the last character belonging to this syntax node. Use `Pos` and `End` as a half-open span.
  func (v BasicLit) End() token.Pos

// A FuncLit node represents a function literal.
type FuncLit struct{}

  // function type
  Type *FuncType

  // function body
  Body *BlockStmt

  // Return the source position of the first character belonging to this syntax node.
  func (v FuncLit) Pos() token.Pos

  // Return the position immediately after the last character belonging to this syntax node. Use `Pos` and `End` as a half-open span.
  func (v FuncLit) End() token.Pos

// A CompositeLit node represents a composite literal.
type CompositeLit struct{}

  // literal type; or nil
  Type Expr

  // position of "{"
  Lbrace token.Pos

  // list of composite elements; or nil
  Elts []Expr

  // position of "}"
  Rbrace token.Pos

  // true if (source) expressions are missing in the Elts list
  Incomplete bool

  // Return the source position of the first character belonging to this syntax node.
  func (v CompositeLit) Pos() token.Pos

  // Return the position immediately after the last character belonging to this syntax node. Use `Pos` and `End` as a half-open span.
  func (v CompositeLit) End() token.Pos

// A ParenExpr node represents a parenthesized expression.
type ParenExpr struct{}

  // position of "("
  Lparen token.Pos

  // parenthesized expression
  X Expr

  // position of ")"
  Rparen token.Pos

  // Return the source position of the first character belonging to this syntax node.
  func (v ParenExpr) Pos() token.Pos

  // Return the position immediately after the last character belonging to this syntax node. Use `Pos` and `End` as a half-open span.
  func (v ParenExpr) End() token.Pos

// A SelectorExpr node represents an expression followed by a selector.
type SelectorExpr struct{}

  // expression
  X Expr

  // field selector
  Sel *Ident

  // Return the source position of the first character belonging to this syntax node.
  func (v SelectorExpr) Pos() token.Pos

  // Return the position immediately after the last character belonging to this syntax node. Use `Pos` and `End` as a half-open span.
  func (v SelectorExpr) End() token.Pos

// An IndexExpr node represents an expression followed by an index.
type IndexExpr struct{}

  // expression
  X Expr

  // position of "["
  Lbrack token.Pos

  // index expression
  Index Expr

  // position of "]"
  Rbrack token.Pos

  // Return the source position of the first character belonging to this syntax node.
  func (v IndexExpr) Pos() token.Pos

  // Return the position immediately after the last character belonging to this syntax node. Use `Pos` and `End` as a half-open span.
  func (v IndexExpr) End() token.Pos

// An IndexListExpr node represents an expression followed by multiple indices.
type IndexListExpr struct{}

  // expression
  X Expr

  // position of "["
  Lbrack token.Pos

  // index expressions
  Indices []Expr

  // position of "]"
  Rbrack token.Pos

  // Return the source position of the first character belonging to this syntax node.
  func (v IndexListExpr) Pos() token.Pos

  // Return the position immediately after the last character belonging to this syntax node. Use `Pos` and `End` as a half-open span.
  func (v IndexListExpr) End() token.Pos

// A SliceExpr node represents an expression followed by slice indices.
type SliceExpr struct{}

  // expression
  X Expr

  // position of "["
  Lbrack token.Pos

  // begin of slice range; or nil
  Low Expr

  // end of slice range; or nil
  High Expr

  // maximum capacity of slice; or nil
  Max Expr

  // true if 3-index slice (2 colons present)
  Slice3 bool

  // position of "]"
  Rbrack token.Pos

  // Return the source position of the first character belonging to this syntax node.
  func (v SliceExpr) Pos() token.Pos

  // Return the position immediately after the last character belonging to this syntax node. Use `Pos` and `End` as a half-open span.
  func (v SliceExpr) End() token.Pos

// A TypeAssertExpr node represents an expression followed by a type assertion.
type TypeAssertExpr struct{}

  // expression
  X Expr

  // position of "("
  Lparen token.Pos

  // asserted type; nil means type switch X.(type)
  Type Expr

  // position of ")"
  Rparen token.Pos

  // Return the source position of the first character belonging to this syntax node.
  func (v TypeAssertExpr) Pos() token.Pos

  // Return the position immediately after the last character belonging to this syntax node. Use `Pos` and `End` as a half-open span.
  func (v TypeAssertExpr) End() token.Pos

// A CallExpr node represents an expression followed by an argument list.
type CallExpr struct{}

  // function expression
  Fun Expr

  // position of "("
  Lparen token.Pos

  // function arguments; or nil
  Args []Expr

  // position of "..." (token.NoPos if there is no "...")
  Ellipsis token.Pos

  // position of ")"
  Rparen token.Pos

  // Return the source position of the first character belonging to this syntax node.
  func (v CallExpr) Pos() token.Pos

  // Return the position immediately after the last character belonging to this syntax node. Use `Pos` and `End` as a half-open span.
  func (v CallExpr) End() token.Pos

// A StarExpr node represents an expression of the form "*" Expression. Semantically it could be a unary "*" expression, or a pointer type.
type StarExpr struct{}

  // position of "*"
  Star token.Pos

  // operand
  X Expr

  // Return the source position of the first character belonging to this syntax node.
  func (v StarExpr) Pos() token.Pos

  // Return the position immediately after the last character belonging to this syntax node. Use `Pos` and `End` as a half-open span.
  func (v StarExpr) End() token.Pos

// A UnaryExpr node represents a unary expression. Unary "*" expressions are represented via StarExpr nodes.
type UnaryExpr struct{}

  // position of Op
  OpPos token.Pos

  // operator
  Op token.Token

  // operand
  X Expr

  // Return the source position of the first character belonging to this syntax node.
  func (v UnaryExpr) Pos() token.Pos

  // Return the position immediately after the last character belonging to this syntax node. Use `Pos` and `End` as a half-open span.
  func (v UnaryExpr) End() token.Pos

// A BinaryExpr node represents a binary expression.
type BinaryExpr struct{}

  // left operand
  X Expr

  // position of Op
  OpPos token.Pos

  // operator
  Op token.Token

  // right operand
  Y Expr

  // Return the source position of the first character belonging to this syntax node.
  func (v BinaryExpr) Pos() token.Pos

  // Return the position immediately after the last character belonging to this syntax node. Use `Pos` and `End` as a half-open span.
  func (v BinaryExpr) End() token.Pos

// A KeyValueExpr node represents (key : value) pairs in composite literals.
type KeyValueExpr struct{}

  // Key recorded by `KeyValueExpr`. Access this field on the ast package’s `KeyValueExpr` value.
  Key Expr

  // position of ":"
  Colon token.Pos

  // Value recorded by `KeyValueExpr`. Access this field on the ast package’s `KeyValueExpr` value.
  Value Expr

  // Return the source position of the first character belonging to this syntax node.
  func (v KeyValueExpr) Pos() token.Pos

  // Return the position immediately after the last character belonging to this syntax node. Use `Pos` and `End` as a half-open span.
  func (v KeyValueExpr) End() token.Pos

// The direction of a channel type is indicated by a bit mask including one or both of the following constants.
type ChanDir struct{}

// Value `1 << 0` of type `ChanDir`. Compare against `ast.SEND`.
const SEND ChanDir

// Value `1 << 1` of type `ChanDir`. Compare against `ast.RECV`.
const RECV ChanDir

// An ArrayType node represents an array or slice type.
type ArrayType struct{}

  // position of "["
  Lbrack token.Pos

  // Ellipsis node for [...]T array types, nil for slice types
  Len Expr

  // element type
  Elt Expr

  // Return the source position of the first character belonging to this syntax node.
  func (v ArrayType) Pos() token.Pos

  // Return the position immediately after the last character belonging to this syntax node. Use `Pos` and `End` as a half-open span.
  func (v ArrayType) End() token.Pos

// A StructType node represents a struct type.
type StructType struct{}

  // position of "struct" keyword
  Struct token.Pos

  // list of field declarations
  Fields *FieldList

  // true if (source) fields are missing in the Fields list
  Incomplete bool

  // Return the source position of the first character belonging to this syntax node.
  func (v StructType) Pos() token.Pos

  // Return the position immediately after the last character belonging to this syntax node. Use `Pos` and `End` as a half-open span.
  func (v StructType) End() token.Pos

// A FuncType node represents a function type.
type FuncType struct{}

  // position of "func" keyword (token.NoPos if there is no "func")
  Func token.Pos

  // type parameters; or nil
  TypeParams *FieldList

  // (incoming) parameters; non-nil
  Params *FieldList

  // (outgoing) results; or nil
  Results *FieldList

  // Return the source position of the first character belonging to this syntax node.
  func (v FuncType) Pos() token.Pos

  // Return the position immediately after the last character belonging to this syntax node. Use `Pos` and `End` as a half-open span.
  func (v FuncType) End() token.Pos

// An InterfaceType node represents an interface type.
type InterfaceType struct{}

  // position of "interface" keyword
  Interface token.Pos

  // list of embedded interfaces, methods, or types
  Methods *FieldList

  // true if (source) methods or types are missing in the Methods list
  Incomplete bool

  // Return the source position of the first character belonging to this syntax node.
  func (v InterfaceType) Pos() token.Pos

  // Return the position immediately after the last character belonging to this syntax node. Use `Pos` and `End` as a half-open span.
  func (v InterfaceType) End() token.Pos

// A MapType node represents a map type.
type MapType struct{}

  // position of "map" keyword
  Map token.Pos

  // Key recorded by `MapType`. Access this field on the ast package’s `MapType` value.
  Key Expr

  // Value recorded by `MapType`. Access this field on the ast package’s `MapType` value.
  Value Expr

  // Return the source position of the first character belonging to this syntax node.
  func (v MapType) Pos() token.Pos

  // Return the position immediately after the last character belonging to this syntax node. Use `Pos` and `End` as a half-open span.
  func (v MapType) End() token.Pos

// A ChanType node represents a channel type.
type ChanType struct{}

  // position of "chan" keyword or "<-" (whichever comes first)
  Begin token.Pos

  // position of "<-" (token.NoPos if there is no "<-")
  Arrow token.Pos

  // channel direction
  Dir ChanDir

  // value type
  Value Expr

  // Return the source position of the first character belonging to this syntax node.
  func (v ChanType) Pos() token.Pos

  // Return the position immediately after the last character belonging to this syntax node. Use `Pos` and `End` as a half-open span.
  func (v ChanType) End() token.Pos

// NewIdent creates a new [Ident] without position. Useful for ASTs generated by code other than the Go parser.
func NewIdent(name string) *Ident

// IsExported reports whether name starts with an upper-case letter.
func IsExported(name string) bool

// A BadStmt node is a placeholder for statements containing syntax errors for which no correct statement nodes can be created.
type BadStmt struct{}

  // position range of bad statement
  From token.Pos

  // position range of bad statement
  To token.Pos

  // Return the source position of the first character belonging to this syntax node.
  func (v BadStmt) Pos() token.Pos

  // Return the position immediately after the last character belonging to this syntax node. Use `Pos` and `End` as a half-open span.
  func (v BadStmt) End() token.Pos

// A DeclStmt node represents a declaration in a statement list.
type DeclStmt struct{}

  // *GenDecl with CONST, TYPE, or VAR token
  Decl Decl

  // Return the source position of the first character belonging to this syntax node.
  func (v DeclStmt) Pos() token.Pos

  // Return the position immediately after the last character belonging to this syntax node. Use `Pos` and `End` as a half-open span.
  func (v DeclStmt) End() token.Pos

// An EmptyStmt node represents an empty statement. The "position" of the empty statement is the position of the immediately following (explicit or implicit) semicolon.
type EmptyStmt struct{}

  // position of following ";"
  Semicolon token.Pos

  // if set, ";" was omitted in the source
  Implicit bool

  // Return the source position of the first character belonging to this syntax node.
  func (v EmptyStmt) Pos() token.Pos

  // Return the position immediately after the last character belonging to this syntax node. Use `Pos` and `End` as a half-open span.
  func (v EmptyStmt) End() token.Pos

// A LabeledStmt node represents a labeled statement.
type LabeledStmt struct{}

  // Label recorded by `LabeledStmt`. Can be nil when the corresponding information is absent.
  Label *Ident

  // position of ":"
  Colon token.Pos

  // Stmt recorded by `LabeledStmt`. Access this field on the ast package’s `LabeledStmt` value.
  Stmt Stmt

  // Return the source position of the first character belonging to this syntax node.
  func (v LabeledStmt) Pos() token.Pos

  // Return the position immediately after the last character belonging to this syntax node. Use `Pos` and `End` as a half-open span.
  func (v LabeledStmt) End() token.Pos

// An ExprStmt node represents a (stand-alone) expression in a statement list.
type ExprStmt struct{}

  // expression
  X Expr

  // Return the source position of the first character belonging to this syntax node.
  func (v ExprStmt) Pos() token.Pos

  // Return the position immediately after the last character belonging to this syntax node. Use `Pos` and `End` as a half-open span.
  func (v ExprStmt) End() token.Pos

// A SendStmt node represents a send statement.
type SendStmt struct{}

  // Chan recorded by `SendStmt`. Access this field on the ast package’s `SendStmt` value.
  Chan Expr

  // position of "<-"
  Arrow token.Pos

  // Value recorded by `SendStmt`. Access this field on the ast package’s `SendStmt` value.
  Value Expr

  // Return the source position of the first character belonging to this syntax node.
  func (v SendStmt) Pos() token.Pos

  // Return the position immediately after the last character belonging to this syntax node. Use `Pos` and `End` as a half-open span.
  func (v SendStmt) End() token.Pos

// An IncDecStmt node represents an increment or decrement statement.
type IncDecStmt struct{}

  // Operand expression. Inspect its concrete type with a type switch when walking the syntax tree.
  X Expr

  // position of Tok
  TokPos token.Pos

  // INC or DEC
  Tok token.Token

  // Return the source position of the first character belonging to this syntax node.
  func (v IncDecStmt) Pos() token.Pos

  // Return the position immediately after the last character belonging to this syntax node. Use `Pos` and `End` as a half-open span.
  func (v IncDecStmt) End() token.Pos

// An AssignStmt node represents an assignment or a short variable declaration.
type AssignStmt struct{}

  // Expressions on this side of the assignment. Entries are stored in source order.
  Lhs []Expr

  // position of Tok
  TokPos token.Pos

  // assignment token, DEFINE
  Tok token.Token

  // Expressions on this side of the assignment. Entries are stored in source order.
  Rhs []Expr

  // Return the source position of the first character belonging to this syntax node.
  func (v AssignStmt) Pos() token.Pos

  // Return the position immediately after the last character belonging to this syntax node. Use `Pos` and `End` as a half-open span.
  func (v AssignStmt) End() token.Pos

// A GoStmt node represents a go statement.
type GoStmt struct{}

  // position of "go" keyword
  Go token.Pos

  // Call recorded by `GoStmt`. Can be nil when the corresponding information is absent.
  Call *CallExpr

  // Return the source position of the first character belonging to this syntax node.
  func (v GoStmt) Pos() token.Pos

  // Return the position immediately after the last character belonging to this syntax node. Use `Pos` and `End` as a half-open span.
  func (v GoStmt) End() token.Pos

// A DeferStmt node represents a defer statement.
type DeferStmt struct{}

  // position of "defer" keyword
  Defer token.Pos

  // Call recorded by `DeferStmt`. Can be nil when the corresponding information is absent.
  Call *CallExpr

  // Return the source position of the first character belonging to this syntax node.
  func (v DeferStmt) Pos() token.Pos

  // Return the position immediately after the last character belonging to this syntax node. Use `Pos` and `End` as a half-open span.
  func (v DeferStmt) End() token.Pos

// A ReturnStmt node represents a return statement.
type ReturnStmt struct{}

  // position of "return" keyword
  Return token.Pos

  // result expressions; or nil
  Results []Expr

  // Return the source position of the first character belonging to this syntax node.
  func (v ReturnStmt) Pos() token.Pos

  // Return the position immediately after the last character belonging to this syntax node. Use `Pos` and `End` as a half-open span.
  func (v ReturnStmt) End() token.Pos

// A BranchStmt node represents a break, continue, goto, or fallthrough statement.
type BranchStmt struct{}

  // position of Tok
  TokPos token.Pos

  // keyword token (BREAK, CONTINUE, GOTO, FALLTHROUGH)
  Tok token.Token

  // label name; or nil
  Label *Ident

  // Return the source position of the first character belonging to this syntax node.
  func (v BranchStmt) Pos() token.Pos

  // Return the position immediately after the last character belonging to this syntax node. Use `Pos` and `End` as a half-open span.
  func (v BranchStmt) End() token.Pos

// A BlockStmt node represents a braced statement list.
type BlockStmt struct{}

  // position of "{"
  Lbrace token.Pos

  // List recorded by `BlockStmt`. The slice preserves the order of the entries.
  List []Stmt

  // position of "}", if any (may be absent due to syntax error)
  Rbrace token.Pos

  // Return the source position of the first character belonging to this syntax node.
  func (v BlockStmt) Pos() token.Pos

  // Return the position immediately after the last character belonging to this syntax node. Use `Pos` and `End` as a half-open span.
  func (v BlockStmt) End() token.Pos

// An IfStmt node represents an if statement.
type IfStmt struct{}

  // position of "if" keyword
  If token.Pos

  // initialization statement; or nil
  Init Stmt

  // condition
  Cond Expr

  // Block executed by the enclosing construct. The block’s `List` holds statements in source order.
  Body *BlockStmt

  // else branch; or nil
  Else Stmt

  // Return the source position of the first character belonging to this syntax node.
  func (v IfStmt) Pos() token.Pos

  // Return the position immediately after the last character belonging to this syntax node. Use `Pos` and `End` as a half-open span.
  func (v IfStmt) End() token.Pos

// A CaseClause represents a case of an expression or type switch statement.
type CaseClause struct{}

  // position of "case" or "default" keyword
  Case token.Pos

  // list of expressions or types; nil means default case
  List []Expr

  // position of ":"
  Colon token.Pos

  // statement list; or nil
  Body []Stmt

  // Return the source position of the first character belonging to this syntax node.
  func (v CaseClause) Pos() token.Pos

  // Return the position immediately after the last character belonging to this syntax node. Use `Pos` and `End` as a half-open span.
  func (v CaseClause) End() token.Pos

// A SwitchStmt node represents an expression switch statement.
type SwitchStmt struct{}

  // position of "switch" keyword
  Switch token.Pos

  // initialization statement; or nil
  Init Stmt

  // tag expression; or nil
  Tag Expr

  // CaseClauses only
  Body *BlockStmt

  // Return the source position of the first character belonging to this syntax node.
  func (v SwitchStmt) Pos() token.Pos

  // Return the position immediately after the last character belonging to this syntax node. Use `Pos` and `End` as a half-open span.
  func (v SwitchStmt) End() token.Pos

// A TypeSwitchStmt node represents a type switch statement.
type TypeSwitchStmt struct{}

  // position of "switch" keyword
  Switch token.Pos

  // initialization statement; or nil
  Init Stmt

  // x := y.(type) or y.(type)
  Assign Stmt

  // CaseClauses only
  Body *BlockStmt

  // Return the source position of the first character belonging to this syntax node.
  func (v TypeSwitchStmt) Pos() token.Pos

  // Return the position immediately after the last character belonging to this syntax node. Use `Pos` and `End` as a half-open span.
  func (v TypeSwitchStmt) End() token.Pos

// A CommClause node represents a case of a select statement.
type CommClause struct{}

  // position of "case" or "default" keyword
  Case token.Pos

  // send or receive statement; nil means default case
  Comm Stmt

  // position of ":"
  Colon token.Pos

  // statement list; or nil
  Body []Stmt

  // Return the source position of the first character belonging to this syntax node.
  func (v CommClause) Pos() token.Pos

  // Return the position immediately after the last character belonging to this syntax node. Use `Pos` and `End` as a half-open span.
  func (v CommClause) End() token.Pos

// A SelectStmt node represents a select statement.
type SelectStmt struct{}

  // position of "select" keyword
  Select token.Pos

  // CommClauses only
  Body *BlockStmt

  // Return the source position of the first character belonging to this syntax node.
  func (v SelectStmt) Pos() token.Pos

  // Return the position immediately after the last character belonging to this syntax node. Use `Pos` and `End` as a half-open span.
  func (v SelectStmt) End() token.Pos

// A ForStmt represents a for statement.
type ForStmt struct{}

  // position of "for" keyword
  For token.Pos

  // initialization statement; or nil
  Init Stmt

  // condition; or nil
  Cond Expr

  // post iteration statement; or nil
  Post Stmt

  // Block executed by the enclosing construct. The block’s `List` holds statements in source order.
  Body *BlockStmt

  // Return the source position of the first character belonging to this syntax node.
  func (v ForStmt) Pos() token.Pos

  // Return the position immediately after the last character belonging to this syntax node. Use `Pos` and `End` as a half-open span.
  func (v ForStmt) End() token.Pos

// A RangeStmt represents a for statement with a range clause.
type RangeStmt struct{}

  // position of "for" keyword
  For token.Pos

  // Key, Value may be nil
  Key Expr

  // Key, Value may be nil
  Value Expr

  // position of Tok; invalid if Key == nil
  TokPos token.Pos

  // ILLEGAL if Key == nil, ASSIGN, DEFINE
  Tok token.Token

  // position of "range" keyword
  Range token.Pos

  // value to range over
  X Expr

  // Block executed by the enclosing construct. The block’s `List` holds statements in source order.
  Body *BlockStmt

  // Return the source position of the first character belonging to this syntax node.
  func (v RangeStmt) Pos() token.Pos

  // Return the position immediately after the last character belonging to this syntax node. Use `Pos` and `End` as a half-open span.
  func (v RangeStmt) End() token.Pos

// The Spec type stands for any of *ImportSpec, *ValueSpec, and *TypeSpec.
type Spec struct{}

// An ImportSpec node represents a single package import.
type ImportSpec struct{}

  // associated documentation; or nil
  Doc *CommentGroup

  // local package name (including "."); or nil
  Name *Ident

  // import path
  Path *BasicLit

  // line comments; or nil
  Comment *CommentGroup

  // end of spec (overrides Path.Pos if nonzero)
  EndPos token.Pos

  // Return the source position of the first character belonging to this syntax node.
  func (v ImportSpec) Pos() token.Pos

  // Return the position immediately after the last character belonging to this syntax node. Use `Pos` and `End` as a half-open span.
  func (v ImportSpec) End() token.Pos

// A ValueSpec node represents a constant or variable declaration (ConstSpec or VarSpec production).
type ValueSpec struct{}

  // associated documentation; or nil
  Doc *CommentGroup

  // value names (len(Names) > 0)
  Names []*Ident

  // value type; or nil
  Type Expr

  // initial values; or nil
  Values []Expr

  // line comments; or nil
  Comment *CommentGroup

  // Return the source position of the first character belonging to this syntax node.
  func (v ValueSpec) Pos() token.Pos

  // Return the position immediately after the last character belonging to this syntax node. Use `Pos` and `End` as a half-open span.
  func (v ValueSpec) End() token.Pos

// A TypeSpec node represents a type declaration (TypeSpec production).
type TypeSpec struct{}

  // associated documentation; or nil
  Doc *CommentGroup

  // type name
  Name *Ident

  // type parameters; or nil
  TypeParams *FieldList

  // position of '=', if any
  Assign token.Pos

  // *Ident, *ParenExpr, *SelectorExpr, *StarExpr, or any of the *XxxTypes
  Type Expr

  // line comments; or nil
  Comment *CommentGroup

  // Return the source position of the first character belonging to this syntax node.
  func (v TypeSpec) Pos() token.Pos

  // Return the position immediately after the last character belonging to this syntax node. Use `Pos` and `End` as a half-open span.
  func (v TypeSpec) End() token.Pos

// A BadDecl node is a placeholder for a declaration containing syntax errors for which a correct declaration node cannot be created.
type BadDecl struct{}

  // position range of bad declaration
  From token.Pos

  // position range of bad declaration
  To token.Pos

  // Return the source position of the first character belonging to this syntax node.
  func (v BadDecl) Pos() token.Pos

  // Return the position immediately after the last character belonging to this syntax node. Use `Pos` and `End` as a half-open span.
  func (v BadDecl) End() token.Pos

// A GenDecl node (generic declaration node) represents an import, constant, type or variable declaration. A valid Lparen position (Lparen.IsValid()) indicates a parenthesized declaration.
type GenDecl struct{}

  // associated documentation; or nil
  Doc *CommentGroup

  // position of Tok
  TokPos token.Pos

  // IMPORT, CONST, TYPE, or VAR
  Tok token.Token

  // position of '(', if any
  Lparen token.Pos

  // Declarations grouped under the same keyword, in source order.
  Specs []Spec

  // position of ')', if any
  Rparen token.Pos

  // Return the source position of the first character belonging to this syntax node.
  func (v GenDecl) Pos() token.Pos

  // Return the position immediately after the last character belonging to this syntax node. Use `Pos` and `End` as a half-open span.
  func (v GenDecl) End() token.Pos

// A FuncDecl node represents a function declaration.
type FuncDecl struct{}

  // associated documentation; or nil
  Doc *CommentGroup

  // receiver (methods); or nil (functions)
  Recv *FieldList

  // function/method name
  Name *Ident

  // function signature: type and value parameters, results, and position of "func" keyword
  Type *FuncType

  // function body; or nil for external (non-Go) function
  Body *BlockStmt

  // Return the source position of the first character belonging to this syntax node.
  func (v FuncDecl) Pos() token.Pos

  // Return the position immediately after the last character belonging to this syntax node. Use `Pos` and `End` as a half-open span.
  func (v FuncDecl) End() token.Pos

// A File node represents a Go source file.
type File struct{}

  // associated documentation; or nil
  Doc *CommentGroup

  // position of "package" keyword
  Package token.Pos

  // package name
  Name *Ident

  // top-level declarations; or nil
  Decls []Decl

  // start and end of entire file
  FileStart token.Pos

  // start and end of entire file
  FileEnd token.Pos

  // package scope (this file only). Deprecated: see Object
  Scope *Scope

  // imports in this file
  Imports []*ImportSpec

  // unresolved identifiers in this file. Deprecated: see Object
  Unresolved []*Ident

  // comments in the file, in lexical order
  Comments []*CommentGroup

  // minimum Go version required by //go:build or // +build directives
  GoVersion string

  // Pos returns the position of the package declaration. It may be invalid, for example in an empty file.
  func (v File) Pos() token.Pos

  // End returns the end of the last declaration in the file. It may be invalid, for example in an empty file.
  func (v File) End() token.Pos

// A Package node represents a set of source files collectively building a Go package.
type Package struct{}

  // package name
  Name string

  // package scope across all files
  Scope *Scope

  // map of package id -> package object
  Imports map[string]*Object

  // Go source files by filename
  Files map[string]*File

  // Return the source position of the first character belonging to this syntax node.
  func (v Package) Pos() token.Pos

  // Return the position immediately after the last character belonging to this syntax node. Use `Pos` and `End` as a half-open span.
  func (v Package) End() token.Pos

// IsGenerated reports whether the file was generated by a program, not handwritten, by detecting the special comment described at https://go.dev/s/generatedcode.
func IsGenerated(file *File) bool

// Unparen returns the expression with any enclosing parentheses removed.
func Unparen(e Expr) Expr

// A CommentMap maps an AST node to a list of comment groups associated with it. See [NewCommentMap] for a description of the association.
type CommentMap struct{}

  // Update replaces an old node in the comment map with the new node and returns the new node. Comments that were associated with the old node are associated with the new node.
  func (v CommentMap) Update(old, new Node) Node

  // Filter returns a new comment map consisting of only those entries of cmap for which a corresponding node exists in the AST specified by node.
  func (v CommentMap) Filter(node Node) CommentMap

  // Comments returns the list of comment groups in the comment map. The result is sorted in source order.
  func (v CommentMap) Comments() []*CommentGroup

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v CommentMap) String() string

// NewCommentMap creates a new comment map by associating comment groups of the comments list with the nodes of the AST specified by node.
func NewCommentMap(fset *token.FileSet, node Node, comments []*CommentGroup) CommentMap

// A Directive is a comment of this form:
type Directive struct{}

  // Tool recorded by `Directive`. Access this field on the ast package’s `Directive` value.
  Tool string

  // Name recorded by `Directive`. Access this field on the ast package’s `Directive` value.
  Name string

  // no leading or trailing whitespace
  Args string

  // Slash is the position of the "//" at the beginning of the directive.
  Slash token.Pos

  // ArgsPos is the position where Args begins, based on the position passed to ParseDirective.
  ArgsPos token.Pos

  // Return the source position of the first character belonging to this syntax node.
  func (v Directive) Pos() token.Pos

  // Return the position immediately after the last character belonging to this syntax node. Use `Pos` and `End` as a half-open span.
  func (v Directive) End() token.Pos

  // ParseArgs parses a [Directive]'s arguments using the standard convention, which is a sequence of tokens, where each token may be a bare word, or a double quoted Go string, or a back quoted raw Go string. Each token must be separated by one or more Unicode spaces.
  func (v Directive) ParseArgs() ([]DirectiveArg, error)

// ParseDirective parses a single comment line for a directive comment.
func ParseDirective(pos token.Pos, c string) (Directive, bool)

// A DirectiveArg is an argument to a directive comment.
type DirectiveArg struct{}

  // Arg is the parsed argument string. If the argument was a quoted string, this is its unquoted form.
  Arg string

  // Pos is the position of the first character in this argument.
  Pos token.Pos

// FileExports trims the AST for a Go source file in place such that only exported nodes remain: all top-level identifiers which are not exported and their associated information (such as type, initial value, or function body) are removed. Non-exported fields and methods of exported types are stripped. The [File.Comments] list is not changed.
func FileExports(src *File) bool

// PackageExports trims the AST for a Go package in place such that only exported nodes remain. The pkg.Files list is not changed, so that file names and top-level package comments don't get lost.
func PackageExports(pkg *Package) bool

// Filter representation used by `go/ast`. Pass to `doc.Package.Filter()` and `ast.FilterDecl()`.
type Filter struct{}

// FilterDecl trims the AST for a Go declaration in place by removing all names (including struct field and interface method names, but not from parameter lists) that don't pass through the filter f.
func FilterDecl(decl Decl, f Filter) bool

// FilterFile trims the AST for a Go file in place by removing all names from top-level declarations (including struct field and interface method names, but not from parameter lists) that don't pass through the filter f. If the declaration is empty afterwards, the declaration is removed from the AST. Import declarations are always removed. The [File.Comments] list is not changed.
func FilterFile(src *File, f Filter) bool

// FilterPackage trims the AST for a Go package in place by removing all names from top-level declarations (including struct field and interface method names, but not from parameter lists) that don't pass through the filter f. If the declaration is empty afterwards, the declaration is removed from the AST. The pkg.Files list is not changed, so that file names and top-level package comments don't get lost.
func FilterPackage(pkg *Package, f Filter) bool

// The MergeMode flags control the behavior of [MergePackageFiles].
type MergeMode struct{}

// If set, duplicate function declarations are excluded.
const FilterFuncDuplicates MergeMode

// If set, comments that are not associated with a specific AST node (as Doc or Comment) are excluded.
const FilterUnassociatedComments MergeMode

// If set, duplicate import declarations are excluded.
const FilterImportDuplicates MergeMode

// MergePackageFiles creates a file AST by merging the ASTs of the files belonging to a package. The mode flags control merging behavior.
func MergePackageFiles(pkg *Package, mode MergeMode) *File

// SortImports sorts runs of consecutive import lines in import blocks in f. It also removes duplicate imports when it is possible to do so without data loss.
func SortImports(fset *token.FileSet, f *File)

// A FieldFilter may be provided to [Fprint] to control the output.
type FieldFilter struct{}

// NotNilFilter is a [FieldFilter] that returns true for field values that are not nil; it returns false otherwise.
func NotNilFilter(_ string, v reflect.Value) bool

// Fprint prints the (sub-)tree starting at AST node x to w. If fset != nil, position information is interpreted relative to that file set. Otherwise positions are printed as integer values (file set specific offsets).
func Fprint(w io.Writer, fset *token.FileSet, x any, f FieldFilter) error

// Print prints x to standard output, skipping nil fields. Print(fset, x) is the same as Fprint(os.Stdout, fset, x, NotNilFilter).
func Print(fset *token.FileSet, x any) error

// An Importer resolves import paths to package Objects. The imports map records the packages already imported, indexed by package id (canonical import path). An Importer must determine the canonical import path and check the map to see if it is already present in the imports map. If so, the Importer can return the map entry. Otherwise, the Importer should load the package data for the given path into a new *[Object] (pkg), record pkg in the imports map, and then return pkg.
type Importer struct{}

// NewPackage creates a new [Package] node from a set of [File] nodes. It resolves unresolved identifiers across files and updates each file's Unresolved list accordingly. If a non-nil importer and universe scope are provided, they are used to resolve identifiers not declared in any of the package files. Any remaining unresolved identifiers are reported as undeclared. If the files belong to different packages, one package name is selected and files with different package names are reported and then ignored. The result is a package node and a [scanner.ErrorList] if there were errors.
func NewPackage(fset *token.FileSet, files map[string]*File, importer Importer, universe *Scope) (*Package, error)

// A Scope maintains the set of named language entities declared in the scope and a link to the immediately surrounding (outer) scope.
type Scope struct{}

  // Outer recorded by `Scope`. Can be nil when the corresponding information is absent.
  Outer *Scope

  // Objects recorded by `Scope`. Access this field on the ast package’s `Scope` value.
  Objects map[string]*Object

  // Lookup returns the object with the given name if it is found in scope s, otherwise it returns nil. Outer scopes are ignored.
  func (v Scope) Lookup(name string) *Object

  // Insert attempts to insert a named object obj into the scope s. If the scope already contains an object alt with the same name, Insert leaves the scope unchanged and returns alt. Otherwise it inserts obj and returns nil.
  func (v Scope) Insert(obj *Object) (alt *Object)

  // Debugging support
  func (v Scope) String() string

// NewScope creates a new scope nested in the outer scope.
func NewScope(outer *Scope) *Scope

// An Object describes a named language entity such as a package, constant, type, variable, function (incl. methods), or label.
type Object struct{}

  // Kind recorded by `Object`. Access this field on the ast package’s `Object` value.
  Kind ObjKind

  // declared name
  Name string

  // corresponding Field, XxxSpec, FuncDecl, LabeledStmt, AssignStmt, Scope; or nil
  Decl any

  // object-specific data; or nil
  Data any

  // placeholder for type information; may be nil
  Type any

  // Pos computes the source position of the declaration of an object name. The result may be an invalid position if it cannot be computed (obj.Decl may be nil or not correct).
  func (v Object) Pos() token.Pos

// NewObj creates a new object of a given kind and name.
func NewObj(kind ObjKind, name string) *Object

// ObjKind describes what an [Object] represents.
type ObjKind struct{}

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v ObjKind) String() string

// for error handling
const Bad ObjKind

// package
const Pkg ObjKind

// constant
const Con ObjKind

// type
const Typ ObjKind

// variable
const Var ObjKind

// function or method
const Fun ObjKind

// label
const Lbl ObjKind

// A Visitor's Visit method is invoked for each node encountered by [Walk]. If the result visitor w is not nil, [Walk] visits each of the children of node with the visitor w, followed by a call of w.Visit(nil).
type Visitor struct{}

  // Visit for `Visitor`. Returns `(w Visitor)`.
  func (v Visitor) Visit(node Node) (w Visitor)

// Walk traverses an AST in depth-first order: It starts by calling v.Visit(node); node must not be nil. If the visitor w returned by v.Visit(node) is not nil, Walk is invoked recursively with visitor w for each of the non-nil children of node, followed by a call of w.Visit(nil).
func Walk(v Visitor, node Node)

// Inspect traverses an AST in depth-first order: It starts by calling f(node); node must not be nil. If f returns true, Inspect invokes f recursively for each of the non-nil children of node, followed by a call of f(nil).
func Inspect(node Node, f func(Node) bool)

// Preorder returns an iterator over all the nodes of the syntax tree beneath (and including) the specified root, in depth-first preorder.
func Preorder(root Node) iter.Seq[Node]

// PreorderStack traverses the tree rooted at root, calling f before visiting each node.
func PreorderStack(root Node, stack []Node, f func(n Node, stack []Node) bool)
