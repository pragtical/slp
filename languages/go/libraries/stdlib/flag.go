// Package flag implements command-line flag parsing.
package flag // import "flag"

// ErrHelp is the error returned if the -help or -h flag is invoked but no such flag is defined.
var ErrHelp

// Value is the interface to the dynamic value stored in a flag. (The default value is represented as a string.)
type Value struct{}

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v Value) String() string

  // Set for `Value`. Check the returned error before using the result.
  func (v Value) Set(string) error

// Getter is an interface that allows the contents of a [Value] to be retrieved. It wraps the [Value] interface, rather than being part of it, because it appeared after Go 1 and its compatibility rules. All [Value] types provided by this package satisfy the [Getter] interface, except the type used by [Func].
type Getter struct{}

  // Get for `Getter`. Returns `any`.
  func (v Getter) Get() any

// ErrorHandling defines how [FlagSet.Parse] behaves if the parse fails.
type ErrorHandling struct{}

// Return a descriptive error.
const ContinueOnError ErrorHandling

// Call os.Exit(2) or for -h/-help Exit(0).
const ExitOnError ErrorHandling

// Call panic with a descriptive error.
const PanicOnError ErrorHandling

// A FlagSet represents a set of defined flags. The zero value of a FlagSet has no name and has [ContinueOnError] error handling.
type FlagSet struct{}

  // Usage is the function called when an error occurs while parsing flags. The field is a function (not a method) that may be changed to point to a custom error handler. What happens after Usage is called depends on the ErrorHandling setting; for the command line, this defaults to ExitOnError, which exits the program after calling Usage.
  Usage func()

  // Output returns the destination for usage and error messages. [os.Stderr] is returned if output was not set or was set to nil.
  func (v FlagSet) Output() io.Writer

  // Name returns the name of the flag set.
  func (v FlagSet) Name() string

  // ErrorHandling returns the error handling behavior of the flag set.
  func (v FlagSet) ErrorHandling() ErrorHandling

  // SetOutput sets the destination for usage and error messages. If output is nil, [os.Stderr] is used.
  func (v FlagSet) SetOutput(output io.Writer)

  // VisitAll visits the flags in lexicographical order, calling fn for each. It visits all flags, even those not set.
  func (v FlagSet) VisitAll(fn func(*Flag))

  // Visit visits the flags in lexicographical order, calling fn for each. It visits only those flags that have been set.
  func (v FlagSet) Visit(fn func(*Flag))

  // Lookup returns the [Flag] structure of the named flag, returning nil if none exists.
  func (v FlagSet) Lookup(name string) *Flag

  // Set sets the value of the named flag.
  func (v FlagSet) Set(name, value string) error

  // PrintDefaults prints, to standard error unless configured otherwise, the default values of all defined command-line flags in the set. See the documentation for the global function PrintDefaults for more information.
  func (v FlagSet) PrintDefaults()

  // NFlag returns the number of flags that have been set.
  func (v FlagSet) NFlag() int

  // Arg returns the i'th argument. Arg(0) is the first remaining argument after flags have been processed. Arg returns an empty string if the requested element does not exist.
  func (v FlagSet) Arg(i int) string

  // NArg is the number of arguments remaining after flags have been processed.
  func (v FlagSet) NArg() int

  // Args returns the non-flag arguments.
  func (v FlagSet) Args() []string

  // BoolVar defines a bool flag with specified name, default value, and usage string. The argument p points to a bool variable in which to store the value of the flag.
  func (v FlagSet) BoolVar(p *bool, name string, value bool, usage string)

  // Bool defines a bool flag with specified name, default value, and usage string. The return value is the address of a bool variable that stores the value of the flag.
  func (v FlagSet) Bool(name string, value bool, usage string) *bool

  // IntVar defines an int flag with specified name, default value, and usage string. The argument p points to an int variable in which to store the value of the flag.
  func (v FlagSet) IntVar(p *int, name string, value int, usage string)

  // Int defines an int flag with specified name, default value, and usage string. The return value is the address of an int variable that stores the value of the flag.
  func (v FlagSet) Int(name string, value int, usage string) *int

  // Int64Var defines an int64 flag with specified name, default value, and usage string. The argument p points to an int64 variable in which to store the value of the flag.
  func (v FlagSet) Int64Var(p *int64, name string, value int64, usage string)

  // Int64 defines an int64 flag with specified name, default value, and usage string. The return value is the address of an int64 variable that stores the value of the flag.
  func (v FlagSet) Int64(name string, value int64, usage string) *int64

  // UintVar defines a uint flag with specified name, default value, and usage string. The argument p points to a uint variable in which to store the value of the flag.
  func (v FlagSet) UintVar(p *uint, name string, value uint, usage string)

  // Uint defines a uint flag with specified name, default value, and usage string. The return value is the address of a uint variable that stores the value of the flag.
  func (v FlagSet) Uint(name string, value uint, usage string) *uint

  // Uint64Var defines a uint64 flag with specified name, default value, and usage string. The argument p points to a uint64 variable in which to store the value of the flag.
  func (v FlagSet) Uint64Var(p *uint64, name string, value uint64, usage string)

  // Uint64 defines a uint64 flag with specified name, default value, and usage string. The return value is the address of a uint64 variable that stores the value of the flag.
  func (v FlagSet) Uint64(name string, value uint64, usage string) *uint64

  // StringVar defines a string flag with specified name, default value, and usage string. The argument p points to a string variable in which to store the value of the flag.
  func (v FlagSet) StringVar(p *string, name string, value string, usage string)

  // String defines a string flag with specified name, default value, and usage string. The return value is the address of a string variable that stores the value of the flag.
  func (v FlagSet) String(name string, value string, usage string) *string

  // Float64Var defines a float64 flag with specified name, default value, and usage string. The argument p points to a float64 variable in which to store the value of the flag.
  func (v FlagSet) Float64Var(p *float64, name string, value float64, usage string)

  // Float64 defines a float64 flag with specified name, default value, and usage string. The return value is the address of a float64 variable that stores the value of the flag.
  func (v FlagSet) Float64(name string, value float64, usage string) *float64

  // DurationVar defines a time.Duration flag with specified name, default value, and usage string. The argument p points to a time.Duration variable in which to store the value of the flag. The flag accepts a value acceptable to time.ParseDuration.
  func (v FlagSet) DurationVar(p *time.Duration, name string, value time.Duration, usage string)

  // Duration defines a time.Duration flag with specified name, default value, and usage string. The return value is the address of a time.Duration variable that stores the value of the flag. The flag accepts a value acceptable to time.ParseDuration.
  func (v FlagSet) Duration(name string, value time.Duration, usage string) *time.Duration

  // TextVar defines a flag with a specified name, default value, and usage string. The argument p must be a pointer to a variable that will hold the value of the flag, and p must implement encoding.TextUnmarshaler. If the flag is used, the flag value will be passed to p's UnmarshalText method. The type of the default value must be the same as the type of p.
  func (v FlagSet) TextVar(p encoding.TextUnmarshaler, name string, value encoding.TextMarshaler, usage string)

  // Func defines a flag with the specified name and usage string. Each time the flag is seen, fn is called with the value of the flag. If fn returns a non-nil error, it will be treated as a flag value parsing error.
  func (v FlagSet) Func(name, usage string, fn func(string) error)

  // BoolFunc defines a flag with the specified name and usage string without requiring values. Each time the flag is seen, fn is called with the value of the flag. If fn returns a non-nil error, it will be treated as a flag value parsing error.
  func (v FlagSet) BoolFunc(name, usage string, fn func(string) error)

  // Var defines a flag with the specified name and usage string. The type and value of the flag are represented by the first argument, of type [Value], which typically holds a user-defined implementation of [Value]. For instance, the caller could create a flag that turns a comma-separated string into a slice of strings by giving the slice the methods of [Value]; in particular, [Set] would decompose the comma-separated string into the slice.
  func (v FlagSet) Var(value Value, name string, usage string)

  // Parse parses flag definitions from the argument list, which should not include the command name. Must be called after all flags in the [FlagSet] are defined and before flags are accessed by the program. The return value will be [ErrHelp] if -help or -h were set but not defined.
  func (v FlagSet) Parse(arguments []string) error

  // Parsed reports whether f.Parse has been called.
  func (v FlagSet) Parsed() bool

  // Init sets the name and error handling property for a flag set. By default, the zero [FlagSet] uses an empty name and the [ContinueOnError] error handling policy.
  func (v FlagSet) Init(name string, errorHandling ErrorHandling)

// A Flag represents the state of a flag.
type Flag struct{}

  // name as it appears on command line
  Name string

  // help message
  Usage string

  // value as set
  Value Value

  // default value (as text); for usage message
  DefValue string

// VisitAll visits the command-line flags in lexicographical order, calling fn for each. It visits all flags, even those not set.
func VisitAll(fn func(*Flag))

// Visit visits the command-line flags in lexicographical order, calling fn for each. It visits only those flags that have been set.
func Visit(fn func(*Flag))

// Lookup returns the [Flag] structure of the named command-line flag, returning nil if none exists.
func Lookup(name string) *Flag

// Set sets the value of the named command-line flag.
func Set(name, value string) error

// UnquoteUsage extracts a back-quoted name from the usage string for a flag and returns it and the un-quoted usage. Given "a `name` to show" it returns ("name", "a name to show"). If there are no back quotes, the name is an educated guess of the type of the flag's value, or the empty string if the flag is boolean.
func UnquoteUsage(flag *Flag) (name string, usage string)

// PrintDefaults prints, to standard error unless configured otherwise, a usage message showing the default settings of all defined command-line flags. For an integer valued flag x, the default output has the form
func PrintDefaults()

// Usage prints a usage message documenting all defined command-line flags to [CommandLine]'s output, which by default is [os.Stderr]. It is called when an error occurs while parsing flags. The function is a variable that may be changed to point to a custom function. By default it prints a simple header and calls [PrintDefaults]; for details about the format of the output and how to control it, see the documentation for [PrintDefaults]. Custom usage functions may choose to exit the program; by default exiting happens anyway as the command line's error handling strategy is set to [ExitOnError].
var Usage

// NFlag returns the number of command-line flags that have been set.
func NFlag() int

// Arg returns the i'th command-line argument. Arg(0) is the first remaining argument after flags have been processed. Arg returns an empty string if the requested element does not exist.
func Arg(i int) string

// NArg is the number of arguments remaining after flags have been processed.
func NArg() int

// Args returns the non-flag command-line arguments.
func Args() []string

// BoolVar defines a bool flag with specified name, default value, and usage string. The argument p points to a bool variable in which to store the value of the flag.
func BoolVar(p *bool, name string, value bool, usage string)

// Bool defines a bool flag with specified name, default value, and usage string. The return value is the address of a bool variable that stores the value of the flag.
func Bool(name string, value bool, usage string) *bool

// IntVar defines an int flag with specified name, default value, and usage string. The argument p points to an int variable in which to store the value of the flag.
func IntVar(p *int, name string, value int, usage string)

// Int defines an int flag with specified name, default value, and usage string. The return value is the address of an int variable that stores the value of the flag.
func Int(name string, value int, usage string) *int

// Int64Var defines an int64 flag with specified name, default value, and usage string. The argument p points to an int64 variable in which to store the value of the flag.
func Int64Var(p *int64, name string, value int64, usage string)

// Int64 defines an int64 flag with specified name, default value, and usage string. The return value is the address of an int64 variable that stores the value of the flag.
func Int64(name string, value int64, usage string) *int64

// UintVar defines a uint flag with specified name, default value, and usage string. The argument p points to a uint variable in which to store the value of the flag.
func UintVar(p *uint, name string, value uint, usage string)

// Uint defines a uint flag with specified name, default value, and usage string. The return value is the address of a uint variable that stores the value of the flag.
func Uint(name string, value uint, usage string) *uint

// Uint64Var defines a uint64 flag with specified name, default value, and usage string. The argument p points to a uint64 variable in which to store the value of the flag.
func Uint64Var(p *uint64, name string, value uint64, usage string)

// Uint64 defines a uint64 flag with specified name, default value, and usage string. The return value is the address of a uint64 variable that stores the value of the flag.
func Uint64(name string, value uint64, usage string) *uint64

// StringVar defines a string flag with specified name, default value, and usage string. The argument p points to a string variable in which to store the value of the flag.
func StringVar(p *string, name string, value string, usage string)

// String defines a string flag with specified name, default value, and usage string. The return value is the address of a string variable that stores the value of the flag.
func String(name string, value string, usage string) *string

// Float64Var defines a float64 flag with specified name, default value, and usage string. The argument p points to a float64 variable in which to store the value of the flag.
func Float64Var(p *float64, name string, value float64, usage string)

// Float64 defines a float64 flag with specified name, default value, and usage string. The return value is the address of a float64 variable that stores the value of the flag.
func Float64(name string, value float64, usage string) *float64

// DurationVar defines a time.Duration flag with specified name, default value, and usage string. The argument p points to a time.Duration variable in which to store the value of the flag. The flag accepts a value acceptable to time.ParseDuration.
func DurationVar(p *time.Duration, name string, value time.Duration, usage string)

// Duration defines a time.Duration flag with specified name, default value, and usage string. The return value is the address of a time.Duration variable that stores the value of the flag. The flag accepts a value acceptable to time.ParseDuration.
func Duration(name string, value time.Duration, usage string) *time.Duration

// TextVar defines a flag with a specified name, default value, and usage string. The argument p must be a pointer to a variable that will hold the value of the flag, and p must implement encoding.TextUnmarshaler. If the flag is used, the flag value will be passed to p's UnmarshalText method. The type of the default value must be the same as the type of p.
func TextVar(p encoding.TextUnmarshaler, name string, value encoding.TextMarshaler, usage string)

// Func defines a flag with the specified name and usage string. Each time the flag is seen, fn is called with the value of the flag. If fn returns a non-nil error, it will be treated as a flag value parsing error.
func Func(name, usage string, fn func(string) error)

// BoolFunc defines a flag with the specified name and usage string without requiring values. Each time the flag is seen, fn is called with the value of the flag. If fn returns a non-nil error, it will be treated as a flag value parsing error.
func BoolFunc(name, usage string, fn func(string) error)

// Var defines a flag with the specified name and usage string. The type and value of the flag are represented by the first argument, of type [Value], which typically holds a user-defined implementation of [Value]. For instance, the caller could create a flag that turns a comma-separated string into a slice of strings by giving the slice the methods of [Value]; in particular, [Set] would decompose the comma-separated string into the slice.
func Var(value Value, name string, usage string)

// Parse parses the command-line flags from [os.Args][1:]. Must be called after all flags are defined and before flags are accessed by the program.
func Parse()

// Parsed reports whether the command-line flags have been parsed.
func Parsed() bool

// CommandLine is the default set of command-line flags, parsed from [os.Args]. The top-level functions such as [BoolVar], [Arg], and so on are wrappers for the methods of CommandLine.
var CommandLine *FlagSet

// NewFlagSet returns a new, empty flag set with the specified name and error handling property. If the name is not empty, it will be printed in the default usage message and in error messages.
func NewFlagSet(name string, errorHandling ErrorHandling) *FlagSet
