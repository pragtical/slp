// Package trace contains facilities for programs to generate traces for the Go execution tracer.
package trace // import "runtime/trace"

// NewTask creates a task instance with the type taskType and returns it along with a Context that carries the task. If the input context contains a task, the new task is its subtask.
func NewTask(pctx context.Context, taskType string) (ctx context.Context, task *Task)

// Task is a data type for tracing a user-defined, logical operation.
type Task struct{}

  // End marks the end of the operation represented by the [Task].
  func (v Task) End()

// Log emits a one-off event with the given category and message. Category can be empty and the API assumes there are only a handful of unique categories in the system.
func Log(ctx context.Context, category, message string)

// Logf is like [Log], but the value is formatted using the specified format spec.
func Logf(ctx context.Context, category, format string, args ...any)

// WithRegion starts a region associated with its calling goroutine, runs fn, and then ends the region. If the context carries a task, the region is associated with the task. Otherwise, the region is attached to the background task.
func WithRegion(ctx context.Context, regionType string, fn func())

// StartRegion starts a region and returns it. The returned Region's [Region.End] method must be called from the same goroutine where the region was started. Within each goroutine, regions must nest. That is, regions started after this region must be ended before this region can be ended. Recommended usage is
func StartRegion(ctx context.Context, regionType string) *Region

// Region is a region of code whose execution time interval is traced.
type Region struct{}

  // End marks the end of the traced code region.
  func (v Region) End()

// IsEnabled reports whether tracing is enabled. The information is advisory only. The tracing status may have changed by the time this function returns.
func IsEnabled() bool

// FlightRecorder represents a single consumer of a Go execution trace. It tracks a moving window over the execution trace produced by the runtime, always containing the most recent trace data.
type FlightRecorder struct{}

  // Start activates the flight recorder and begins recording trace data. Only one call to trace.Start may be active at any given time. In addition, currently only one flight recorder may be active in the program. Returns an error if the flight recorder cannot be started or is already started.
  func (v FlightRecorder) Start() error

  // Stop ends recording of trace data. It blocks until any concurrent WriteTo calls complete.
  func (v FlightRecorder) Stop()

  // Enabled returns true if the flight recorder is active. Specifically, it will return true if Start did not return an error, and Stop has not yet been called. It is safe to call from multiple goroutines simultaneously.
  func (v FlightRecorder) Enabled() bool

  // WriteTo snapshots the moving window tracked by the flight recorder. The snapshot is expected to contain data that is up-to-date as of when WriteTo is called, though this is not a hard guarantee. Only one goroutine may execute WriteTo at a time. An error is returned upon failure to write to w, if another WriteTo call is already in-progress, or if the flight recorder is inactive.
  func (v FlightRecorder) WriteTo(w io.Writer) (n int64, err error)

// NewFlightRecorder creates a new flight recorder from the provided configuration.
func NewFlightRecorder(cfg FlightRecorderConfig) *FlightRecorder

// Flight recorder config representation used by `runtime/trace`. Pass to `trace.NewFlightRecorder()`.
type FlightRecorderConfig struct{}

  // MinAge is a lower bound on the age of an event in the flight recorder's window.
  MinAge time.Duration

  // MaxBytes is an upper bound on the size of the window in bytes.
  MaxBytes uint64

// Start enables tracing for the current program. While tracing, the trace will be buffered and written to w. Start returns an error if tracing is already enabled.
func Start(w io.Writer) error

// Stop stops the current tracing, if any. Stop only returns after all the writes for the trace have completed.
func Stop()
