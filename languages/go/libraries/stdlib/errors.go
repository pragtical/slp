// Package errors implements functions to manipulate errors.
package errors // import "errors"

// New returns an error that formats as the given text. Each call to New returns a distinct error value even if the text is identical.
func New(text string) error

// ErrUnsupported indicates that a requested operation cannot be performed, because it is unsupported. For example, a call to [os.Link] when using a file system that does not support hard links.
var ErrUnsupported

// Join returns an error that wraps the given errors. Any nil error values are discarded. Join returns nil if every value in errs is nil. The error formats as the concatenation of the strings obtained by calling the Error method of each element of errs, with a newline between each string.
func Join(errs ...error) error

// Unwrap returns the result of calling the Unwrap method on err, if err's type contains an Unwrap method returning error. Otherwise, Unwrap returns nil.
func Unwrap(err error) error

// Is reports whether any error in err's tree matches target. The target must be comparable.
func Is(err, target error) bool

// As finds the first error in err's tree that matches target, and if one is found, sets target to that error value and returns true. Otherwise, it returns false.
func As(err error, target any) bool

// AsType finds the first error in err's tree that matches the type E, and if one is found, returns that error value and true. Otherwise, it returns the zero value of E and false.
func AsType(err error) (E, bool)
