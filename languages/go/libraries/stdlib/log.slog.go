// Package slog provides structured logging, in which log records include a message, a severity level, and various other attributes expressed as key-value pairs.
package slog // import "log/slog"

// An Attr is a key-value pair.
type Attr struct{}

  // Key recorded by `Attr`. Access this field on the slog package’s `Attr` value.
  Key string

  // Value recorded by `Attr`. Access this field on the slog package’s `Attr` value.
  Value Value

  // Equal reports whether a and b have equal keys and values.
  func (v Attr) Equal(b Attr) bool

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v Attr) String() string

// String returns an Attr for a string value.
func String(key, value string) Attr

// Int64 returns an Attr for an int64.
func Int64(key string, value int64) Attr

// Int converts an int to an int64 and returns an Attr with that value.
func Int(key string, value int) Attr

// Uint64 returns an Attr for a uint64.
func Uint64(key string, v uint64) Attr

// Float64 returns an Attr for a floating-point number.
func Float64(key string, v float64) Attr

// Bool returns an Attr for a bool.
func Bool(key string, v bool) Attr

// Time returns an Attr for a [time.Time]. It discards the monotonic portion.
func Time(key string, v time.Time) Attr

// Duration returns an Attr for a [time.Duration].
func Duration(key string, v time.Duration) Attr

// Group returns an Attr for a Group [Value]. The first argument is the key; the remaining arguments are converted to Attrs as in [Logger.Log].
func Group(key string, args ...any) Attr

// GroupAttrs returns an Attr for a Group [Value] consisting of the given Attrs.
func GroupAttrs(key string, attrs ...Attr) Attr

// Any returns an Attr for the supplied value. See [AnyValue] for how values are treated.
func Any(key string, value any) Attr

// A Handler handles log records produced by a Logger.
type Handler struct{}

  // Enabled reports whether the handler handles records at the given level. The handler ignores records whose level is lower. It is called early, before any arguments are processed, to save effort if the log event should be discarded. If called from a Logger method, the first argument is the context passed to that method, or context.Background() if nil was passed or the method does not take a context. The context is passed so Enabled can use its values to make a decision.
  func (v Handler) Enabled(context.Context, Level) bool

  // Handle handles the Record. It will only be called when Enabled returns true. The Context argument is as for Enabled. It is present solely to provide Handlers access to the context's values. Canceling the context should not affect record processing. (Among other things, log messages may be necessary to debug a cancellation-related problem.)
  func (v Handler) Handle(context.Context, Record) error

  // WithAttrs returns a new Handler whose attributes consist of both the receiver's attributes and the arguments. The Handler owns the slice: it may retain, modify or discard it.
  func (v Handler) WithAttrs(attrs []Attr) Handler

  // WithGroup returns a new Handler with the given group appended to the receiver's existing groups. The keys of all subsequent attributes, whether added by With or in a Record, should be qualified by the sequence of group names.
  func (v Handler) WithGroup(name string) Handler

// HandlerOptions are options for a [TextHandler] or [JSONHandler]. A zero HandlerOptions consists entirely of default values.
type HandlerOptions struct{}

  // AddSource causes the handler to compute the source code position of the log statement and add a SourceKey attribute to the output.
  AddSource bool

  // Level reports the minimum record level that will be logged. The handler discards records with lower levels. If Level is nil, the handler assumes LevelInfo. The handler calls Level.Level for each record processed; to adjust the minimum level dynamically, use a LevelVar.
  Level Leveler

  // ReplaceAttr is called to rewrite each non-group attribute before it is logged. The attribute's value has been resolved (see [Value.Resolve]). If ReplaceAttr returns a zero Attr, the attribute is discarded.
  ReplaceAttr func(groups []string, a Attr) Attr

// TimeKey is the key used by the built-in handlers for the time when the log method is called. The associated Value is a [time.Time].
const TimeKey

// LevelKey is the key used by the built-in handlers for the level of the log call. The associated value is a [Level].
const LevelKey

// MessageKey is the key used by the built-in handlers for the message of the log call. The associated value is a string.
const MessageKey

// SourceKey is the key used by the built-in handlers for the source file and line of the log call. The associated value is a *[Source].
const SourceKey

// DiscardHandler discards all log output. DiscardHandler.Enabled returns false for all Levels.
var DiscardHandler Handler

// JSONHandler is a [Handler] that writes Records to an [io.Writer] as line-delimited JSON objects.
type JSONHandler struct{}

  // Enabled reports whether the handler handles records at the given level. The handler ignores records whose level is lower.
  func (v JSONHandler) Enabled(_ context.Context, level Level) bool

  // WithAttrs returns a new [JSONHandler] whose attributes consists of h's attributes followed by attrs.
  func (v JSONHandler) WithAttrs(attrs []Attr) Handler

  // Returns `&JSONHandler{commonHandler: h.commonHandler.withGroup(name)}`.
  func (v JSONHandler) WithGroup(name string) Handler

  // Handle formats its argument [Record] as a JSON object on a single line.
  func (v JSONHandler) Handle(_ context.Context, r Record) error

// NewJSONHandler creates a [JSONHandler] that writes to w, using the given options. If opts is nil, the default options are used.
func NewJSONHandler(w io.Writer, opts *HandlerOptions) *JSONHandler

// A Level is the importance or severity of a log event. The higher the level, the more important or severe the event.
type Level struct{}

  // String returns a name for the level. If the level has a name, then that name in uppercase is returned. If the level is between named values, then an integer is appended to the uppercased name. Examples:
  func (v Level) String() string

  // MarshalJSON implements [encoding/json.Marshaler] by quoting the output of [Level.String].
  func (v Level) MarshalJSON() ([]byte, error)

  // UnmarshalJSON implements [encoding/json.Unmarshaler] It accepts any string produced by [Level.MarshalJSON], ignoring case. It also accepts numeric offsets that would result in a different string on output. For example, "Error-8" would marshal as "INFO".
  func (v Level) UnmarshalJSON(data []byte) error

  // AppendText implements [encoding.TextAppender] by calling [Level.String].
  func (v Level) AppendText(b []byte) ([]byte, error)

  // MarshalText implements [encoding.TextMarshaler] by calling [Level.AppendText].
  func (v Level) MarshalText() ([]byte, error)

  // UnmarshalText implements [encoding.TextUnmarshaler]. It accepts any string produced by [Level.MarshalText], ignoring case. It also accepts numeric offsets that would result in a different string on output. For example, "Error-8" would marshal as "INFO".
  func (v Level) UnmarshalText(data []byte) error

  // Level returns the receiver. It implements [Leveler].
  func (v Level) Level() Level

// Names for common levels.
const LevelDebug Level

// Names for common levels.
const LevelInfo Level

// Names for common levels.
const LevelWarn Level

// Names for common levels.
const LevelError Level

// A LevelVar is a [Level] variable, to allow a [Handler] level to change dynamically. It implements [Leveler] as well as a Set method, and it is safe for use by multiple goroutines. The zero LevelVar corresponds to [LevelInfo].
type LevelVar struct{}

  // Level returns v's level.
  func (v LevelVar) Level() Level

  // Set sets v's level to l.
  func (v LevelVar) Set(l Level)

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v LevelVar) String() string

  // AppendText implements [encoding.TextAppender] by calling [Level.AppendText].
  func (v LevelVar) AppendText(b []byte) ([]byte, error)

  // MarshalText implements [encoding.TextMarshaler] by calling [LevelVar.AppendText].
  func (v LevelVar) MarshalText() ([]byte, error)

  // UnmarshalText implements [encoding.TextUnmarshaler] by calling [Level.UnmarshalText].
  func (v LevelVar) UnmarshalText(data []byte) error

// A Leveler provides a [Level] value.
type Leveler struct{}

  // Level for `Leveler`. Returns `Level`.
  func (v Leveler) Level() Level

// SetLogLoggerLevel controls the level for the bridge to the [log] package.
func SetLogLoggerLevel(level Level) (oldLevel Level)

// Default returns the default [Logger].
func Default() *Logger

// SetDefault makes l the default [Logger], which is used by the top-level functions [Info], [Debug] and so on. After this call, output from the log package's default Logger (as with [log.Print], etc.) will be logged using l's Handler, at a level controlled by [SetLogLoggerLevel].
func SetDefault(l *Logger)

// A Logger records structured information about each call to its Log, Debug, Info, Warn, and Error methods. For each call, it creates a [Record] and passes it to a [Handler].
type Logger struct{}

  // Handler returns l's Handler.
  func (v Logger) Handler() Handler

  // With returns a Logger that includes the given attributes in each output operation. Arguments are converted to attributes as if by [Logger.Log].
  func (v Logger) With(args ...any) *Logger

  // WithGroup returns a Logger that starts a group, if name is non-empty. The keys of all attributes added to the Logger will be qualified by the given name. (How that qualification happens depends on the [Handler.WithGroup] method of the Logger's Handler.)
  func (v Logger) WithGroup(name string) *Logger

  // Enabled reports whether l emits log records at the given context and level.
  func (v Logger) Enabled(ctx context.Context, level Level) bool

  // Log emits a log record with the current time and the given level and message. The Record's Attrs consist of the Logger's attributes followed by the Attrs specified by args.
  func (v Logger) Log(ctx context.Context, level Level, msg string, args ...any)

  // LogAttrs is a more efficient version of [Logger.Log] that accepts only Attrs.
  func (v Logger) LogAttrs(ctx context.Context, level Level, msg string, attrs ...Attr)

  // Debug logs at [LevelDebug]. It uses [context.Background] internally; to specify the context, use [Logger.DebugContext].
  func (v Logger) Debug(msg string, args ...any)

  // DebugContext logs at [LevelDebug] with the given context.
  func (v Logger) DebugContext(ctx context.Context, msg string, args ...any)

  // Info logs at [LevelInfo]. It uses [context.Background] internally; to specify the context, use [Logger.InfoContext].
  func (v Logger) Info(msg string, args ...any)

  // InfoContext logs at [LevelInfo] with the given context.
  func (v Logger) InfoContext(ctx context.Context, msg string, args ...any)

  // Warn logs at [LevelWarn]. It uses [context.Background] internally; to specify the context, use [Logger.WarnContext].
  func (v Logger) Warn(msg string, args ...any)

  // WarnContext logs at [LevelWarn] with the given context.
  func (v Logger) WarnContext(ctx context.Context, msg string, args ...any)

  // Error logs at [LevelError]. It uses [context.Background] internally; to specify the context, use [Logger.ErrorContext].
  func (v Logger) Error(msg string, args ...any)

  // ErrorContext logs at [LevelError] with the given context.
  func (v Logger) ErrorContext(ctx context.Context, msg string, args ...any)

// New creates a new Logger with the given non-nil Handler.
func New(h Handler) *Logger

// With calls [Logger.With] on the default logger.
func With(args ...any) *Logger

// NewLogLogger returns a new [log.Logger] such that each call to its Output method dispatches a Record to the specified handler. The logger acts as a bridge from the older log API to newer structured logging handlers.
func NewLogLogger(h Handler, level Level) *log.Logger

// Debug calls [Logger.Debug] on the default logger. It uses [context.Background] internally; to specify the context, use [DebugContext].
func Debug(msg string, args ...any)

// DebugContext calls [Logger.DebugContext] on the default logger.
func DebugContext(ctx context.Context, msg string, args ...any)

// Info calls [Logger.Info] on the default logger. It uses [context.Background] internally; to specify the context, use [InfoContext].
func Info(msg string, args ...any)

// InfoContext calls [Logger.InfoContext] on the default logger.
func InfoContext(ctx context.Context, msg string, args ...any)

// Warn calls [Logger.Warn] on the default logger. It uses [context.Background] internally; to specify the context, use [WarnContext].
func Warn(msg string, args ...any)

// WarnContext calls [Logger.WarnContext] on the default logger.
func WarnContext(ctx context.Context, msg string, args ...any)

// Error calls [Logger.Error] on the default logger. It uses [context.Background] internally; to specify the context, use [ErrorContext].
func Error(msg string, args ...any)

// ErrorContext calls [Logger.ErrorContext] on the default logger.
func ErrorContext(ctx context.Context, msg string, args ...any)

// Log calls [Logger.Log] on the default logger.
func Log(ctx context.Context, level Level, msg string, args ...any)

// LogAttrs calls [Logger.LogAttrs] on the default logger.
func LogAttrs(ctx context.Context, level Level, msg string, attrs ...Attr)

// NewMultiHandler creates a [MultiHandler] with the given Handlers.
func NewMultiHandler(handlers ...Handler) *MultiHandler

// MultiHandler is a [Handler] that invokes all the given Handlers. Its Enabled method reports whether any of the handlers' Enabled methods return true. Its Handle, WithAttrs and WithGroup methods call the corresponding method on each of the enabled handlers.
type MultiHandler struct{}

  // Enabled for `MultiHandler`. Returns `bool`.
  func (v MultiHandler) Enabled(ctx context.Context, l Level) bool

  // Handle for `MultiHandler`. Check the returned error before using the result.
  func (v MultiHandler) Handle(ctx context.Context, r Record) error

  // With attrs for `MultiHandler`. Returns `Handler`.
  func (v MultiHandler) WithAttrs(attrs []Attr) Handler

  // With group for `MultiHandler`. Returns `Handler`.
  func (v MultiHandler) WithGroup(name string) Handler

// A Record holds information about a log event. Copies of a Record share state. Do not modify a Record after handing out a copy to it. Call [NewRecord] to create a new Record. Use [Record.Clone] to create a copy with no shared state.
type Record struct{}

  // The time at which the output method (Log, Info, etc.) was called.
  Time time.Time

  // The log message.
  Message string

  // The level of the event.
  Level Level

  // The program counter at the time the record was constructed, as determined by runtime.Callers. If zero, no program counter is available.
  PC uintptr

  // Clone returns a copy of the record with no shared state. The original record and the clone can both be modified without interfering with each other.
  func (v Record) Clone() Record

  // NumAttrs returns the number of attributes in the [Record].
  func (v Record) NumAttrs() int

  // Attrs calls f on each Attr in the [Record]. Iteration stops if f returns false.
  func (v Record) Attrs(f func(Attr) bool)

  // AddAttrs appends the given Attrs to the [Record]'s list of Attrs. It omits empty groups.
  func (v Record) AddAttrs(attrs ...Attr)

  // Add converts the args to Attrs as described in [Logger.Log], then appends the Attrs to the [Record]'s list of Attrs. It omits empty groups.
  func (v Record) Add(args ...any)

  // Source returns a new Source for the log event using r's PC. If the PC field is zero, meaning the Record was created without the necessary information or the location is unavailable, then nil is returned.
  func (v Record) Source() *Source

// NewRecord creates a [Record] from the given arguments. Use [Record.AddAttrs] to add attributes to the Record.
func NewRecord(t time.Time, level Level, msg string, pc uintptr) Record

// Source describes the location of a line of source code.
type Source struct{}

  // Function is the package path-qualified function name containing the source line. If non-empty, this string uniquely identifies a single function in the program. This may be the empty string if not known.
  Function string

  // File and Line are the file name and line number (1-based) of the source line. These may be the empty string and zero, respectively, if not known.
  File string

  // Line recorded by `Source`. Access this field on the slog package’s `Source` value.
  Line int

// TextHandler is a [Handler] that writes Records to an [io.Writer] as a sequence of key=value pairs separated by spaces and followed by a newline.
type TextHandler struct{}

  // Enabled reports whether the handler handles records at the given level. The handler ignores records whose level is lower.
  func (v TextHandler) Enabled(_ context.Context, level Level) bool

  // WithAttrs returns a new [TextHandler] whose attributes consists of h's attributes followed by attrs.
  func (v TextHandler) WithAttrs(attrs []Attr) Handler

  // Returns `&TextHandler{commonHandler: h.commonHandler.withGroup(name)}`.
  func (v TextHandler) WithGroup(name string) Handler

  // Handle formats its argument [Record] as a single line of space-separated key=value items.
  func (v TextHandler) Handle(_ context.Context, r Record) error

// NewTextHandler creates a [TextHandler] that writes to w, using the given options. If opts is nil, the default options are used.
func NewTextHandler(w io.Writer, opts *HandlerOptions) *TextHandler

// A Value can represent any Go value, but unlike type any, it can represent most small values without an allocation. The zero Value corresponds to nil.
type Value struct{}

  // Kind returns v's Kind.
  func (v Value) Kind() Kind

  // Any returns v's value as an any.
  func (v Value) Any() any

  // String returns Value's value as a string, formatted like [fmt.Sprint]. Unlike the methods Int64, Float64, and so on, which panic if v is of the wrong kind, String never panics.
  func (v Value) String() string

  // Int64 returns v's value as an int64. It panics if v is not a signed integer.
  func (v Value) Int64() int64

  // Uint64 returns v's value as a uint64. It panics if v is not an unsigned integer.
  func (v Value) Uint64() uint64

  // Bool returns v's value as a bool. It panics if v is not a bool.
  func (v Value) Bool() bool

  // Duration returns v's value as a [time.Duration]. It panics if v is not a time.Duration.
  func (v Value) Duration() time.Duration

  // Float64 returns v's value as a float64. It panics if v is not a float64.
  func (v Value) Float64() float64

  // Time returns v's value as a [time.Time]. It panics if v is not a time.Time.
  func (v Value) Time() time.Time

  // LogValuer returns v's value as a LogValuer. It panics if v is not a LogValuer.
  func (v Value) LogValuer() LogValuer

  // Group returns v's value as a []Attr. It panics if v's [Kind] is not [KindGroup].
  func (v Value) Group() []Attr

  // Equal reports whether v and w represent the same Go value.
  func (v Value) Equal(w Value) bool

  // Resolve repeatedly calls LogValue on v while it implements [LogValuer], and returns the result. If v resolves to a group, the group's attributes' values are not recursively resolved. If the number of LogValue calls exceeds a threshold, a Value containing an error is returned. Resolve's return value is guaranteed not to be of Kind [KindLogValuer].
  func (v Value) Resolve() (rv Value)

// Kind is the kind of a [Value].
type Kind struct{}

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v Kind) String() string

// Value `0` of type `Kind`. Compare against `slog.KindAny`.
const KindAny Kind

// Value `1` of type `Kind`. Compare against `slog.KindBool`.
const KindBool Kind

// Value `2` of type `Kind`. Compare against `slog.KindDuration`.
const KindDuration Kind

// Value `3` of type `Kind`. Compare against `slog.KindFloat64`.
const KindFloat64 Kind

// Value `4` of type `Kind`. Compare against `slog.KindInt64`.
const KindInt64 Kind

// Value `5` of type `Kind`. Compare against `slog.KindString`.
const KindString Kind

// Value `6` of type `Kind`. Compare against `slog.KindTime`.
const KindTime Kind

// Value `7` of type `Kind`. Compare against `slog.KindUint64`.
const KindUint64 Kind

// Value `8` of type `Kind`. Compare against `slog.KindGroup`.
const KindGroup Kind

// Value `9` of type `Kind`. Compare against `slog.KindLogValuer`.
const KindLogValuer Kind

// StringValue returns a new [Value] for a string.
func StringValue(value string) Value

// IntValue returns a [Value] for an int.
func IntValue(v int) Value

// Int64Value returns a [Value] for an int64.
func Int64Value(v int64) Value

// Uint64Value returns a [Value] for a uint64.
func Uint64Value(v uint64) Value

// Float64Value returns a [Value] for a floating-point number.
func Float64Value(v float64) Value

// BoolValue returns a [Value] for a bool.
func BoolValue(v bool) Value

// TimeValue returns a [Value] for a [time.Time]. It discards the monotonic portion.
func TimeValue(v time.Time) Value

// DurationValue returns a [Value] for a [time.Duration].
func DurationValue(v time.Duration) Value

// GroupValue returns a new [Value] for a list of Attrs. The caller must not subsequently mutate the argument slice.
func GroupValue(as ...Attr) Value

// AnyValue returns a [Value] for the supplied value.
func AnyValue(v any) Value

// A LogValuer is any Go value that can convert itself into a Value for logging.
type LogValuer struct{}

  // Log value for `LogValuer`. Returns `Value`.
  func (v LogValuer) LogValue() Value
