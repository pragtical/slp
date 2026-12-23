// Package pprof writes runtime profiling data in the format expected by the pprof visualization tool.
package pprof // import "runtime/pprof"

// LabelSet is a set of labels.
type LabelSet struct{}

// WithLabels returns a new [context.Context] with the given labels added. A label overwrites a prior label with the same key.
func WithLabels(ctx context.Context, labels LabelSet) context.Context

// Labels takes an even number of strings representing key-value pairs and makes a [LabelSet] containing them. A label overwrites a prior label with the same key. Currently only the CPU and goroutine profiles utilize any labels information. See https://golang.org/issue/23458 for details.
func Labels(args ...string) LabelSet

// Label returns the value of the label with the given key on ctx, and a boolean indicating whether that label exists.
func Label(ctx context.Context, key string) (string, bool)

// ForLabels invokes f with each label set on the context. The function f should return true to continue iteration or false to stop iteration early.
func ForLabels(ctx context.Context, f func(key, value string) bool)

// A Profile is a collection of stack traces showing the call sequences that led to instances of a particular event, such as allocation. Packages can create and maintain their own profiles; the most common use is for tracking resources that must be explicitly closed, such as files or network connections.
type Profile struct{}

  // Name returns this profile's name, which can be passed to [Lookup] to reobtain the profile.
  func (v Profile) Name() string

  // Count returns the number of execution stacks currently in the profile.
  func (v Profile) Count() int

  // Add adds the current execution stack to the profile, associated with value. Add stores value in an internal map, so value must be suitable for use as a map key and will not be garbage collected until the corresponding call to [Profile.Remove]. Add panics if the profile already contains a stack for value.
  func (v Profile) Add(value any, skip int)

  // Remove removes the execution stack associated with value from the profile. It is a no-op if the value is not in the profile.
  func (v Profile) Remove(value any)

  // WriteTo writes a pprof-formatted snapshot of the profile to w. If a write to w returns an error, WriteTo returns that error. Otherwise, WriteTo returns nil.
  func (v Profile) WriteTo(w io.Writer, debug int) error

// NewProfile creates a new profile with the given name. If a profile with that name already exists, NewProfile panics. The convention is to use a 'import/path.' prefix to create separate name spaces for each package. For compatibility with various tools that read pprof data, profile names should not contain spaces.
func NewProfile(name string) *Profile

// Lookup returns the profile with the given name, or nil if no such profile exists.
func Lookup(name string) *Profile

// Profiles returns a slice of all the known profiles, sorted by name.
func Profiles() []*Profile

// WriteHeapProfile is shorthand for [Lookup]("heap").WriteTo(w, 0). It is preserved for backwards compatibility.
func WriteHeapProfile(w io.Writer) error

// StartCPUProfile enables CPU profiling for the current process. While profiling, the profile will be buffered and written to w. StartCPUProfile returns an error if profiling is already enabled.
func StartCPUProfile(w io.Writer) error

// StopCPUProfile stops the current CPU profile, if any. StopCPUProfile only returns after all the writes for the profile have completed.
func StopCPUProfile()

// SetGoroutineLabels sets the current goroutine's labels to match ctx. A new goroutine inherits the labels of the goroutine that created it. This is a lower-level API than [Do], which should be used instead when possible.
func SetGoroutineLabels(ctx context.Context)

// Do calls f with a copy of the parent context with the given labels added to the parent's label map. Goroutines spawned while executing f will inherit the augmented label-set. Each key/value pair in labels is inserted into the label map in the order provided, overriding any previous value for the same key. The augmented label map will be set for the duration of the call to f and restored once f returns.
func Do(ctx context.Context, labels LabelSet, f func(context.Context))
