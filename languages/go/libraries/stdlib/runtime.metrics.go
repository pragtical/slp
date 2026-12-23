// Package metrics provides a stable interface to access implementation-defined metrics exported by the Go runtime.
package metrics // import "runtime/metrics"

// Description describes a runtime metric.
type Description struct{}

  // Name is the full name of the metric which includes the unit.
  Name string

  // Description is an English language sentence describing the metric.
  Description string

  // Kind is the kind of value for this metric.
  Kind ValueKind

  // Cumulative is whether or not the metric is cumulative. If a cumulative metric is just a single number, then it increases monotonically. If the metric is a distribution, then each bucket count increases monotonically.
  Cumulative bool

// All returns a slice of containing metric descriptions for all supported metrics.
func All() []Description

// Float64Histogram represents a distribution of float64 values.
type Float64Histogram struct{}

  // Counts contains the weights for each histogram bucket.
  Counts []uint64

  // Buckets contains the boundaries of the histogram buckets, in increasing order.
  Buckets []float64

// Sample captures a single metric sample.
type Sample struct{}

  // Name is the name of the metric sampled.
  Name string

  // Value is the value of the metric sample.
  Value Value

// Read populates each [Value] field in the given slice of metric samples.
func Read(m []Sample)

// ValueKind is a tag for a metric [Value] which indicates its type.
type ValueKind struct{}

// KindBad indicates that the Value has no type and should not be used.
const KindBad ValueKind

// KindUint64 indicates that the type of the Value is a uint64.
const KindUint64 ValueKind

// KindFloat64 indicates that the type of the Value is a float64.
const KindFloat64 ValueKind

// KindFloat64Histogram indicates that the type of the Value is a *Float64Histogram.
const KindFloat64Histogram ValueKind

// Value represents a metric value returned by the runtime.
type Value struct{}

  // Kind returns the tag representing the kind of value this is.
  func (v Value) Kind() ValueKind

  // Uint64 returns the internal uint64 value for the metric.
  func (v Value) Uint64() uint64

  // Float64 returns the internal float64 value for the metric.
  func (v Value) Float64() float64

  // Float64Histogram returns the internal *Float64Histogram value for the metric.
  func (v Value) Float64Histogram() *Float64Histogram
