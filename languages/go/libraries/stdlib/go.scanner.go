// Package scanner implements a scanner for Go source text.
package scanner // import "go/scanner"

// In an [ErrorList], an error is represented by an *Error. The position Pos, if valid, points to the beginning of the offending token, and the error condition is described by Msg.
type Error struct{}

  // Position recorded by `Error`. Access this field on the scanner package’s `Error` value.
  Pos token.Position

  // Message recorded by `Error`. Access this field on the scanner package’s `Error` value.
  Msg string

  // Error implements the error interface.
  func (v Error) Error() string

// ErrorList is a list of *Errors. The zero value for an ErrorList is an empty ErrorList ready to use.
type ErrorList struct{}

  // Add adds an [Error] with given position and error message to an [ErrorList].
  func (v ErrorList) Add(pos token.Position, msg string)

  // Reset resets an [ErrorList] to no errors.
  func (v ErrorList) Reset()

  // [ErrorList] implements the sort Interface.
  func (v ErrorList) Len() int

  // Swap for `ErrorList`. See [the package reference](https://pkg.go.dev/go/scanner#ErrorList.Swap).
  func (v ErrorList) Swap(i, j int)

  // Less for `ErrorList`. Returns `bool`.
  func (v ErrorList) Less(i, j int) bool

  // Sort sorts an [ErrorList]. *[Error] entries are sorted by position, other errors are sorted by error message, and before any *[Error] entry.
  func (v ErrorList) Sort()

  // RemoveMultiples sorts an [ErrorList] and removes all but the first error per line.
  func (v ErrorList) RemoveMultiples()

  // An [ErrorList] implements the error interface.
  func (v ErrorList) Error() string

  // Err returns an error equivalent to this error list. If the list is empty, Err returns nil.
  func (v ErrorList) Err() error

// PrintError is a utility function that prints a list of errors to w, one error per line, if the err parameter is an [ErrorList]. Otherwise it prints the err string.
func PrintError(w io.Writer, err error)

// An ErrorHandler may be provided to [Scanner.Init]. If a syntax error is encountered and a handler was installed, the handler is called with a position and an error message. The position points to the beginning of the offending token.
type ErrorHandler struct{}

// A Scanner holds the scanner's internal state while processing a given text. It can be allocated as part of another data structure but must be initialized via [Scanner.Init] before use.
type Scanner struct{}

  // public state - ok to modify
  ErrorCount int

  // Init prepares the scanner s to tokenize the text src by setting the scanner at the beginning of src. The scanner uses the file set file for position information and it adds line information for each line. It is ok to re-use the same file when re-scanning the same file as line information which is already present is ignored. Init causes a panic if the file size does not match the src size.
  func (v Scanner) Init(file *token.File, src []byte, err ErrorHandler, mode Mode)

  // End returns the position immediately after the last scanned token. If [Scanner.Scan] has not been called yet, End returns [token.NoPos].
  func (v Scanner) End() token.Pos

  // Scan scans the next token and returns the token position, the token, and its literal string if applicable. The source end is indicated by [token.EOF].
  func (v Scanner) Scan() (pos token.Pos, tok token.Token, lit string)

// A Mode value is a set of flags (or 0). They control scanner behavior.
type Mode struct{}

// return comments as COMMENT tokens
const ScanComments Mode
