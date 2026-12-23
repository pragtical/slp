// Package debug contains facilities for programs to debug themselves while they are running.
package debug // import "runtime/debug"

// GCStats collect information about recent garbage collections.
type GCStats struct{}

  // time of last collection
  LastGC time.Time

  // number of garbage collections
  NumGC int64

  // total pause for all collections
  PauseTotal time.Duration

  // pause history, most recent first
  Pause []time.Duration

  // pause end times history, most recent first
  PauseEnd []time.Time

  // Pause quantiles recorded by `GCStats`. The slice preserves the order of the entries.
  PauseQuantiles []time.Duration

// ReadGCStats reads statistics about garbage collection into stats. The number of entries in the pause history is system-dependent; stats.Pause slice will be reused if large enough, reallocated otherwise. ReadGCStats may use the full capacity of the stats.Pause slice. If stats.PauseQuantiles is non-empty, ReadGCStats fills it with quantiles summarizing the distribution of pause time. For example, if len(stats.PauseQuantiles) is 5, it will be filled with the minimum, 25%, 50%, 75%, and maximum pause times.
func ReadGCStats(stats *GCStats)

// SetGCPercent sets the garbage collection target percentage: a collection is triggered when the ratio of freshly allocated data to live data remaining after the previous collection reaches this percentage. SetGCPercent returns the previous setting. The initial setting is the value of the GOGC environment variable at startup, or 100 if the variable is not set. This setting may be effectively reduced in order to maintain a memory limit. A negative percentage effectively disables garbage collection, unless the memory limit is reached. See [SetMemoryLimit] for more details.
func SetGCPercent(percent int) int

// FreeOSMemory forces a garbage collection followed by an attempt to return as much memory to the operating system as possible. (Even if this is not called, the runtime gradually returns memory to the operating system in a background task.)
func FreeOSMemory()

// SetMaxStack sets the maximum amount of memory that can be used by a single goroutine stack. If any goroutine exceeds this limit while growing its stack, the program crashes. SetMaxStack returns the previous setting. The initial setting is 1 GB on 64-bit systems, 250 MB on 32-bit systems. There may be a system-imposed maximum stack limit regardless of the value provided to SetMaxStack.
func SetMaxStack(bytes int) int

// SetMaxThreads sets the maximum number of operating system threads that the Go program can use. If it attempts to use more than this many, the program crashes. SetMaxThreads returns the previous setting. The initial setting is 10,000 threads.
func SetMaxThreads(threads int) int

// SetPanicOnFault controls the runtime's behavior when a program faults at an unexpected (non-nil) address. Such faults are typically caused by bugs such as runtime memory corruption, so the default response is to crash the program. Programs working with memory-mapped files or unsafe manipulation of memory may cause faults at non-nil addresses in less dramatic situations; SetPanicOnFault allows such programs to request that the runtime trigger only a panic, not a crash. The [runtime.Error] that the runtime panics with may have an additional method:
func SetPanicOnFault(enabled bool) bool

// WriteHeapDump writes a description of the heap and the objects in it to the given file descriptor.
func WriteHeapDump(fd uintptr)

// SetTraceback sets the amount of detail printed by the runtime in the traceback it prints before exiting due to an unrecovered panic or an internal runtime error. The level argument takes the same values as the GOTRACEBACK environment variable. For example, SetTraceback("all") ensure that the program prints all goroutines when it crashes. See the package runtime documentation for details. If SetTraceback is called with a level lower than that of the environment variable, the call is ignored.
func SetTraceback(level string)

// SetMemoryLimit provides the runtime with a soft memory limit.
func SetMemoryLimit(limit int64) int64

// ReadBuildInfo returns the build information embedded in the running binary. The information is available only in binaries built with module support.
func ReadBuildInfo() (info *BuildInfo, ok bool)

// BuildInfo represents the build information read from a Go binary.
type BuildInfo struct{}

  // GoVersion is the version of the Go toolchain that built the binary (for example, "go1.19.2").
  GoVersion string

  // Path is the package path of the main package for the binary (for example, "golang.org/x/tools/cmd/stringer").
  Path string

  // Main describes the module that contains the main package for the binary.
  Main Module

  // Deps describes all the dependency modules, both direct and indirect, that contributed packages to the build of this binary.
  Deps []*Module

  // Settings describes the build settings used to build the binary.
  Settings []BuildSetting

  // String returns a string representation of a [BuildInfo].
  func (v BuildInfo) String() string

// A Module describes a single module included in a build.
type Module struct{}

  // module path
  Path string

  // module version
  Version string

  // checksum
  Sum string

  // replaced by this module
  Replace *Module

// A BuildSetting is a key-value pair describing one setting that influenced a build.
type BuildSetting struct{}

  // Key and Value describe the build setting. Key must not contain an equals sign, space, tab, or newline.
  Key string

  // Value must not contain newlines ('\n').
  Value string

// ParseBuildInfo parses the string returned by [*BuildInfo.String], restoring the original [BuildInfo], except that the GoVersion field is not set. Programs should normally not call this function, but instead call [ReadBuildInfo], [debug/buildinfo.ReadFile], or [debug/buildinfo.Read].
func ParseBuildInfo(data string) (bi *BuildInfo, err error)

// PrintStack prints to standard error the stack trace returned by [runtime.Stack].
func PrintStack()

// Stack returns a formatted stack trace of the goroutine that calls it. It calls [runtime.Stack] with a large enough buffer to capture the entire trace.
func Stack() []byte

// CrashOptions provides options that control the formatting of the fatal crash message.
type CrashOptions struct{}

// SetCrashOutput configures a single additional file where unhandled panics and other fatal errors are printed, in addition to standard error. There is only one additional file: calling SetCrashOutput again overrides any earlier call. SetCrashOutput duplicates f's file descriptor, so the caller may safely close f as soon as SetCrashOutput returns. To disable this additional crash output, call SetCrashOutput(nil). If called concurrently with a crash, some in-progress output may be written to the old file even after an overriding SetCrashOutput returns.
func SetCrashOutput(f *os.File, opts CrashOptions) error
