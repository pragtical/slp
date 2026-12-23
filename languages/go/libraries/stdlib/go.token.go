// Package token defines constants representing the lexical tokens of the Go programming language and basic operations on tokens (printing, predicates).
package token // import "go/token"

// Position describes an arbitrary source position including the file, line, and column location. A Position is valid if the line number is > 0.
type Position struct{}

  // filename, if any
  Filename string

  // offset, starting at 0
  Offset int

  // line number, starting at 1
  Line int

  // column number, starting at 1 (byte count)
  Column int

  // IsValid reports whether the position is valid.
  func (v Position) IsValid() bool

  // String returns a string in one of several forms:
  func (v Position) String() string

// Pos is a compact encoding of a source position within a file set. It can be converted into a [Position] for a more convenient, but much larger, representation.
type Pos struct{}

  // IsValid reports whether the position is valid.
  func (v Pos) IsValid() bool

// The zero value for [Pos] is NoPos; there is no file and line information associated with it, and NoPos.IsValid() is false. NoPos is always smaller than any other [Pos] value. The corresponding [Position] value for NoPos is the zero value for [Position].
const NoPos Pos

// A File is a handle for a file belonging to a [FileSet]. A File has a name, size, and line offset table.
type File struct{}

  // String returns a brief description of the File.
  func (v File) String() string

  // Name returns the file name of file f as registered with AddFile.
  func (v File) Name() string

  // Base returns the base offset of file f as registered with AddFile.
  func (v File) Base() int

  // Size returns the size of file f as registered with AddFile.
  func (v File) Size() int

  // End returns the end position of file f as registered with AddFile.
  func (v File) End() Pos

  // LineCount returns the number of lines in file f.
  func (v File) LineCount() int

  // AddLine adds the line offset for a new line. The line offset must be larger than the offset for the previous line and smaller than the file size; otherwise the line offset is ignored.
  func (v File) AddLine(offset int)

  // MergeLine merges a line with the following line. It is akin to replacing the newline character at the end of the line with a space (to not change the remaining offsets). To obtain the line number, consult e.g. [Position.Line]. MergeLine will panic if given an invalid line number.
  func (v File) MergeLine(line int)

  // Lines returns the effective line offset table of the form described by [File.SetLines]. Callers must not mutate the result.
  func (v File) Lines() []int

  // SetLines sets the line offsets for a file and reports whether it succeeded. The line offsets are the offsets of the first character of each line; for instance for the content "ab\nc\n" the line offsets are {0, 3}. An empty file has an empty line offset table. Each line offset must be larger than the offset for the previous line and smaller than the file size; otherwise SetLines fails and returns false. Callers must not mutate the provided slice after SetLines returns.
  func (v File) SetLines(lines []int) bool

  // SetLinesForContent sets the line offsets for the given file content. It ignores position-altering //line comments.
  func (v File) SetLinesForContent(content []byte)

  // LineStart returns the [Pos] value of the start of the specified line. It ignores any alternative positions set using [File.AddLineColumnInfo]. LineStart panics if the 1-based line number is invalid.
  func (v File) LineStart(line int) Pos

  // AddLineInfo is like [File.AddLineColumnInfo] with a column = 1 argument. It is here for backward-compatibility for code prior to Go 1.11.
  func (v File) AddLineInfo(offset int, filename string, line int)

  // AddLineColumnInfo adds alternative file, line, and column number information for a given file offset. The offset must be larger than the offset for the previously added alternative line info and smaller than the file size; otherwise the information is ignored.
  func (v File) AddLineColumnInfo(offset int, filename string, line, column int)

  // Pos returns the Pos value for the given file offset.
  func (v File) Pos(offset int) Pos

  // Offset returns the offset for the given file position p.
  func (v File) Offset(p Pos) int

  // Line returns the line number for the given file position p; p must be a [Pos] value in that file or [NoPos].
  func (v File) Line(p Pos) int

  // PositionFor returns the Position value for the given file position p. If p is out of bounds, it is adjusted to match the File.Offset behavior. If adjusted is set, the position may be adjusted by position-altering //line comments; otherwise those comments are ignored. p must be a Pos value in f or NoPos.
  func (v File) PositionFor(p Pos, adjusted bool) (pos Position)

  // Position returns the Position value for the given file position p. If p is out of bounds, it is adjusted to match the File.Offset behavior. Calling f.Position(p) is equivalent to calling f.PositionFor(p, true).
  func (v File) Position(p Pos) (pos Position)

// A FileSet represents a set of source files. Methods of file sets are synchronized; multiple goroutines may invoke them concurrently.
type FileSet struct{}

  // Base returns the minimum base offset that must be provided to [FileSet.AddFile] when adding the next file.
  func (v FileSet) Base() int

  // AddFile adds a new file with a given filename, base offset, and file size to the file set s and returns the file. Multiple files may have the same name. The base offset must not be smaller than the [FileSet.Base], and size must not be negative. As a special case, if a negative base is provided, the current value of the [FileSet.Base] is used instead.
  func (v FileSet) AddFile(filename string, base, size int) *File

  // AddExistingFiles adds the specified files to the FileSet if they are not already present. The caller must ensure that no pair of Files that would appear in the resulting FileSet overlap.
  func (v FileSet) AddExistingFiles(files ...*File)

  // RemoveFile removes a file from the [FileSet] so that subsequent queries for its [Pos] interval yield a negative result. This reduces the memory usage of a long-lived [FileSet] that encounters an unbounded stream of files.
  func (v FileSet) RemoveFile(file *File)

  // Iterate calls yield for the files in the file set in ascending Base order until yield returns false.
  func (v FileSet) Iterate(yield func(*File) bool)

  // File returns the file that contains the position p. If no such file is found (for instance for p == [NoPos]), the result is nil.
  func (v FileSet) File(p Pos) (f *File)

  // PositionFor converts a [Pos] p in the fileset into a [Position] value. If adjusted is set, the position may be adjusted by position-altering //line comments; otherwise those comments are ignored. p must be a [Pos] value in s or [NoPos].
  func (v FileSet) PositionFor(p Pos, adjusted bool) (pos Position)

  // Position converts a [Pos] p in the fileset into a Position value. Calling s.Position(p) is equivalent to calling s.PositionFor(p, true).
  func (v FileSet) Position(p Pos) (pos Position)

  // Read calls decode to deserialize a file set into s; s must not be nil.
  func (v FileSet) Read(decode func(any) error) error

  // Write calls encode to serialize the file set s.
  func (v FileSet) Write(encode func(any) error) error

// NewFileSet creates a new file set.
func NewFileSet() *FileSet

// Token is the set of lexical tokens of the Go programming language.
type Token struct{}

  // String returns the string corresponding to the token tok. For operators, delimiters, and keywords the string is the actual token character sequence (e.g., for the token [ADD], the string is "+"). For all other tokens the string corresponds to the token constant name (e.g. for the token [IDENT], the string is "IDENT").
  func (v Token) String() string

  // Precedence returns the operator precedence of the binary operator op. If op is not a binary operator, the result is LowestPrecedence.
  func (v Token) Precedence() int

  // IsLiteral returns true for tokens corresponding to identifiers and basic type literals; it returns false otherwise.
  func (v Token) IsLiteral() bool

  // IsOperator returns true for tokens corresponding to operators and delimiters; it returns false otherwise.
  func (v Token) IsOperator() bool

  // IsKeyword returns true for tokens corresponding to keywords; it returns false otherwise.
  func (v Token) IsKeyword() bool

// Special tokens
const ILLEGAL Token

// The list of tokens.
const EOF Token

// The list of tokens.
const COMMENT Token

// Identifiers and basic type literals (these tokens stand for classes of literals)
const IDENT Token

// 12345
const INT Token

// 123.45
const FLOAT Token

// 123.45i
const IMAG Token

// 'a'
const CHAR Token

// "abc"
const STRING Token

// Operators and delimiters
const ADD Token

// -
const SUB Token

// *
const MUL Token

// /
const QUO Token

// %
const REM Token

// &
const AND Token

// |
const OR Token

// ^
const XOR Token

// <<
const SHL Token

// >>
const SHR Token

// &^
const AND_NOT Token

// +=
const ADD_ASSIGN Token

// -=
const SUB_ASSIGN Token

// *=
const MUL_ASSIGN Token

// /=
const QUO_ASSIGN Token

// %=
const REM_ASSIGN Token

// &=
const AND_ASSIGN Token

// |=
const OR_ASSIGN Token

// ^=
const XOR_ASSIGN Token

// <<=
const SHL_ASSIGN Token

// >>=
const SHR_ASSIGN Token

// &^=
const AND_NOT_ASSIGN Token

// &&
const LAND Token

// ||
const LOR Token

// <-
const ARROW Token

// ++
const INC Token

// --
const DEC Token

// ==
const EQL Token

// <
const LSS Token

// >
const GTR Token

// =
const ASSIGN Token

// !
const NOT Token

// !=
const NEQ Token

// <=
const LEQ Token

// >=
const GEQ Token

// :=
const DEFINE Token

// ...
const ELLIPSIS Token

// (
const LPAREN Token

// [
const LBRACK Token

// {
const LBRACE Token

// ,
const COMMA Token

// .
const PERIOD Token

// )
const RPAREN Token

// ]
const RBRACK Token

// }
const RBRACE Token

// ;
const SEMICOLON Token

// :
const COLON Token

// Keywords
const BREAK Token

// The list of tokens.
const CASE Token

// The list of tokens.
const CHAN Token

// The list of tokens.
const CONST Token

// The list of tokens.
const CONTINUE Token

// The list of tokens.
const DEFAULT Token

// The list of tokens.
const DEFER Token

// The list of tokens.
const ELSE Token

// The list of tokens.
const FALLTHROUGH Token

// The list of tokens.
const FOR Token

// The list of tokens.
const FUNC Token

// The list of tokens.
const GO Token

// The list of tokens.
const GOTO Token

// The list of tokens.
const IF Token

// The list of tokens.
const IMPORT Token

// The list of tokens.
const INTERFACE Token

// The list of tokens.
const MAP Token

// The list of tokens.
const PACKAGE Token

// The list of tokens.
const RANGE Token

// The list of tokens.
const RETURN Token

// The list of tokens.
const SELECT Token

// The list of tokens.
const STRUCT Token

// The list of tokens.
const SWITCH Token

// The list of tokens.
const TYPE Token

// The list of tokens.
const VAR Token

// additional tokens, handled in an ad-hoc manner
const TILDE Token

// non-operators
const LowestPrec

// A set of constants for precedence-based expression parsing. Non-operators have lowest precedence, followed by operators starting with precedence 1 up to unary operators. The highest precedence serves as "catch-all" precedence for selector, indexing, and other operator and delimiter tokens.
const UnaryPrec

// A set of constants for precedence-based expression parsing. Non-operators have lowest precedence, followed by operators starting with precedence 1 up to unary operators. The highest precedence serves as "catch-all" precedence for selector, indexing, and other operator and delimiter tokens.
const HighestPrec

// Lookup maps an identifier to its keyword token or [IDENT] (if not a keyword).
func Lookup(ident string) Token

// IsExported reports whether name starts with an upper-case letter.
func IsExported(name string) bool

// IsKeyword reports whether name is a Go keyword, such as "func" or "return".
func IsKeyword(name string) bool

// IsIdentifier reports whether name is a Go identifier, that is, a non-empty string made up of letters, digits, and underscores, where the first character is not a digit. Keywords are not identifiers.
func IsIdentifier(name string) bool
