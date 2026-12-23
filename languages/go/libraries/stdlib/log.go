// Package log implements a simple logging package.
package log // import "log"

// the date in the local time zone: 2009/01/23
const Ldate

// the time in the local time zone: 01:23:23
const Ltime

// microsecond resolution: 01:23:23.123123. assumes Ltime.
const Lmicroseconds

// full file name and line number: /a/b/c/d.go:23
const Llongfile

// final file name element and line number: d.go:23. overrides Llongfile
const Lshortfile

// if Ldate or Ltime is set, use UTC rather than the local time zone
const LUTC

// move the "prefix" from the beginning of the line to before the message
const Lmsgprefix

// initial values for the standard logger
const LstdFlags

// A Logger represents an active logging object that generates lines of output to an [io.Writer]. Each logging operation makes a single call to the Writer's Write method. A Logger can be used simultaneously from multiple goroutines; it guarantees to serialize access to the Writer.
type Logger struct{}

  // SetOutput sets the output destination for the logger.
  func (v Logger) SetOutput(w io.Writer)

  // Output writes the output for a logging event. The string s contains the text to print after the prefix specified by the flags of the Logger. A newline is appended if the last character of s is not already a newline. Calldepth is used to recover the PC and is provided for generality, although at the moment on all pre-defined paths it will be 2.
  func (v Logger) Output(calldepth int, s string) error

  // Print calls l.Output to print to the logger. Arguments are handled in the manner of [fmt.Print].
  func (v Logger) Print(v ...any)

  // Printf calls l.Output to print to the logger. Arguments are handled in the manner of [fmt.Printf].
  func (v Logger) Printf(format string, v ...any)

  // Println calls l.Output to print to the logger. Arguments are handled in the manner of [fmt.Println].
  func (v Logger) Println(v ...any)

  // Fatal is equivalent to l.Print() followed by a call to [os.Exit](1).
  func (v Logger) Fatal(v ...any)

  // Fatalf is equivalent to l.Printf() followed by a call to [os.Exit](1).
  func (v Logger) Fatalf(format string, v ...any)

  // Fatalln is equivalent to l.Println() followed by a call to [os.Exit](1).
  func (v Logger) Fatalln(v ...any)

  // Panic is equivalent to l.Print() followed by a call to panic().
  func (v Logger) Panic(v ...any)

  // Panicf is equivalent to l.Printf() followed by a call to panic().
  func (v Logger) Panicf(format string, v ...any)

  // Panicln is equivalent to l.Println() followed by a call to panic().
  func (v Logger) Panicln(v ...any)

  // Flags returns the output flags for the logger. The flag bits are [Ldate], [Ltime], and so on.
  func (v Logger) Flags() int

  // SetFlags sets the output flags for the logger. The flag bits are [Ldate], [Ltime], and so on.
  func (v Logger) SetFlags(flag int)

  // Prefix returns the output prefix for the logger.
  func (v Logger) Prefix() string

  // SetPrefix sets the output prefix for the logger.
  func (v Logger) SetPrefix(prefix string)

  // Writer returns the output destination for the logger.
  func (v Logger) Writer() io.Writer

// New creates a new [Logger]. The out variable sets the destination to which log data will be written. The prefix appears at the beginning of each generated log line, or after the log header if the [Lmsgprefix] flag is provided. The flag argument defines the logging properties.
func New(out io.Writer, prefix string, flag int) *Logger

// Default returns the standard logger used by the package-level output functions.
func Default() *Logger

// SetOutput sets the output destination for the standard logger.
func SetOutput(w io.Writer)

// Flags returns the output flags for the standard logger. The flag bits are [Ldate], [Ltime], and so on.
func Flags() int

// SetFlags sets the output flags for the standard logger. The flag bits are [Ldate], [Ltime], and so on.
func SetFlags(flag int)

// Prefix returns the output prefix for the standard logger.
func Prefix() string

// SetPrefix sets the output prefix for the standard logger.
func SetPrefix(prefix string)

// Writer returns the output destination for the standard logger.
func Writer() io.Writer

// Print calls Output to print to the standard logger. Arguments are handled in the manner of [fmt.Print].
func Print(v ...any)

// Printf calls Output to print to the standard logger. Arguments are handled in the manner of [fmt.Printf].
func Printf(format string, v ...any)

// Println calls Output to print to the standard logger. Arguments are handled in the manner of [fmt.Println].
func Println(v ...any)

// Fatal is equivalent to [Print] followed by a call to [os.Exit](1).
func Fatal(v ...any)

// Fatalf is equivalent to [Printf] followed by a call to [os.Exit](1).
func Fatalf(format string, v ...any)

// Fatalln is equivalent to [Println] followed by a call to [os.Exit](1).
func Fatalln(v ...any)

// Panic is equivalent to [Print] followed by a call to panic().
func Panic(v ...any)

// Panicf is equivalent to [Printf] followed by a call to panic().
func Panicf(format string, v ...any)

// Panicln is equivalent to [Println] followed by a call to panic().
func Panicln(v ...any)

// Output writes the output for a logging event. The string s contains the text to print after the prefix specified by the flags of the Logger. A newline is appended if the last character of s is not already a newline. Calldepth is the count of the number of frames to skip when computing the file name and line number if [Llongfile] or [Lshortfile] is set; a value of 1 will print the details for the caller of Output.
func Output(calldepth int, s string) error
