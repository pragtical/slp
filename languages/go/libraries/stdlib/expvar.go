// Package expvar provides a standardized interface to public variables, such as operation counters in servers.
package expvar // import "expvar"

// Var is an abstract type for all exported variables.
type Var struct{}

  // String returns a valid JSON value for the variable. Types with String methods that do not return valid JSON (such as time.Time) must not be used as a Var.
  func (v Var) String() string

// Int is a 64-bit integer variable that satisfies the [Var] interface.
type Int struct{}

  // Returns `v.i.Load()`.
  func (v Int) Value() int64

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v Int) String() string

  // Add for `Int`. See [the package reference](https://pkg.go.dev/expvar#Int.Add).
  func (v Int) Add(delta int64)

  // Set for `Int`. See [the package reference](https://pkg.go.dev/expvar#Int.Set).
  func (v Int) Set(value int64)

// Float is a 64-bit float variable that satisfies the [Var] interface.
type Float struct{}

  // Returns `math.Float64frombits(v.f.Load())`.
  func (v Float) Value() float64

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v Float) String() string

  // Add adds delta to v.
  func (v Float) Add(delta float64)

  // Set sets v to value.
  func (v Float) Set(value float64)

// Map is a string-to-Var map variable that satisfies the [Var] interface.
type Map struct{}

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v Map) String() string

  // Init removes all keys from the map.
  func (v Map) Init() *Map

  // Get for `Map`. Returns `Var`.
  func (v Map) Get(key string) Var

  // Set for `Map`. See [the package reference](https://pkg.go.dev/expvar#Map.Set).
  func (v Map) Set(key string, av Var)

  // Add adds delta to the *[Int] value stored under the given map key.
  func (v Map) Add(key string, delta int64)

  // AddFloat adds delta to the *[Float] value stored under the given map key.
  func (v Map) AddFloat(key string, delta float64)

  // Delete deletes the given key from the map.
  func (v Map) Delete(key string)

  // Do calls f for each entry in the map. The map is locked during the iteration, but existing entries may be concurrently updated.
  func (v Map) Do(f func(KeyValue))

// KeyValue represents a single entry in a [Map].
type KeyValue struct{}

  // Key recorded by `KeyValue`. Access this field on the expvar package’s `KeyValue` value.
  Key string

  // Value recorded by `KeyValue`. Access this field on the expvar package’s `KeyValue` value.
  Value Var

// String is a string variable, and satisfies the [Var] interface.
type String struct{}

  // Value for `String`. Returns `string`.
  func (v String) Value() string

  // String implements the [Var] interface. To get the unquoted string use [String.Value].
  func (v String) String() string

  // Set for `String`. See [the package reference](https://pkg.go.dev/expvar#String.Set).
  func (v String) Set(value string)

// Func implements [Var] by calling the function and formatting the returned value using JSON.
type Func struct{}

  // Invoke the function and expose the current result as an exported variable.
  func (v Func) Value() any

  // Format the value for display. The `fmt` package uses this method when formatting with `%s` or `%v`.
  func (v Func) String() string

// Publish declares a named exported variable. This should be called from a package's init function when it creates its Vars. If the name is already registered then this will log.Panic.
func Publish(name string, v Var)

// Get retrieves a named exported variable. It returns nil if the name has not been registered.
func Get(name string) Var

// New int for `expvar`. Returns `*Int`.
func NewInt(name string) *Int

// New float for `expvar`. Returns `*Float`.
func NewFloat(name string) *Float

// New map for `expvar`. Returns `*Map`.
func NewMap(name string) *Map

// New string for `expvar`. Returns `*String`.
func NewString(name string) *String

// Do calls f for each exported variable. The global variable map is locked during the iteration, but existing entries may be concurrently updated.
func Do(f func(KeyValue))

// Handler returns the expvar HTTP Handler.
func Handler() http.Handler
