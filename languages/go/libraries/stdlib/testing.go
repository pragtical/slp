// Package testing provides support for automated testing of Go packages.
package testing // import "testing"

// AllocsPerRun returns the average number of allocations during calls to f. Although the return value has type float64, it will always be an integral value.
func AllocsPerRun(runs int, f func()) (avg float64)

// InternalBenchmark is an internal type but exported because it is cross-package; it is part of the implementation of the "go test" command.
type InternalBenchmark struct{}

  // Callback invoked by the generated test harness. Define a matching function in a `_test.go` file instead of constructing `InternalBenchmark` manually.
  Name string

  // Callback invoked by the generated test harness. Define a matching function in a `_test.go` file instead of constructing `InternalBenchmark` manually.
  F func(b *B)

// B is a type passed to [Benchmark] functions to manage benchmark timing and control the number of iterations.
type B struct{}

  // N recorded by `B`. Access this field on the testing package’s `B` value.
  N int

  // StartTimer starts timing a test. This function is called automatically before a benchmark starts, but it can also be used to resume timing after a call to [B.StopTimer].
  func (v B) StartTimer()

  // StopTimer stops timing a test. This can be used to pause the timer while performing steps that you don't want to measure.
  func (v B) StopTimer()

  // ResetTimer zeroes the elapsed benchmark time and memory allocation counters and deletes user-reported metrics. It does not affect whether the timer is running.
  func (v B) ResetTimer()

  // SetBytes records the number of bytes processed in a single operation. If this is called, the benchmark will report ns/op and MB/s.
  func (v B) SetBytes(n int64)

  // ReportAllocs enables malloc statistics for this benchmark. It is equivalent to setting -test.benchmem, but it only affects the benchmark function that calls ReportAllocs.
  func (v B) ReportAllocs()

  // Elapsed returns the measured elapsed time of the benchmark. The duration reported by Elapsed matches the one measured by [B.StartTimer], [B.StopTimer], and [B.ResetTimer].
  func (v B) Elapsed() time.Duration

  // ReportMetric adds "n unit" to the reported benchmark results. If the metric is per-iteration, the caller should divide by b.N, and by convention units should end in "/op". ReportMetric overrides any previously reported value for the same unit. ReportMetric panics if unit is the empty string or if unit contains any whitespace. If unit is a unit normally reported by the benchmark framework itself (such as "allocs/op"), ReportMetric will override that metric. Setting "ns/op" to 0 will suppress that built-in metric.
  func (v B) ReportMetric(n float64, unit string)

  // Loop returns true as long as the benchmark should continue running.
  func (v B) Loop() bool

  // Run benchmarks f as a subbenchmark with the given name. It reports whether there were any failures.
  func (v B) Run(name string, f func(b *B)) bool

  // RunParallel runs a benchmark in parallel. It creates multiple goroutines and distributes b.N iterations among them. The number of goroutines defaults to GOMAXPROCS. To increase parallelism for non-CPU-bound benchmarks, call [B.SetParallelism] before RunParallel. RunParallel is usually used with the go test -cpu flag.
  func (v B) RunParallel(body func(*PB))

  // SetParallelism sets the number of goroutines used by [B.RunParallel] to p*GOMAXPROCS. There is usually no need to call SetParallelism for CPU-bound benchmarks. If p is less than 1, this call will have no effect.
  func (v B) SetParallelism(p int)

// BenchmarkResult contains the results of a benchmark run.
type BenchmarkResult struct{}

  // The number of iterations.
  N int

  // The total time taken.
  T time.Duration

  // Bytes processed in one iteration.
  Bytes int64

  // The total number of memory allocations.
  MemAllocs uint64

  // The total number of bytes allocated.
  MemBytes uint64

  // Extra records additional metrics reported by ReportMetric.
  Extra map[string]float64

  // NsPerOp returns the "ns/op" metric.
  func (v BenchmarkResult) NsPerOp() int64

  // AllocsPerOp returns the "allocs/op" metric, which is calculated as r.MemAllocs / r.N.
  func (v BenchmarkResult) AllocsPerOp() int64

  // AllocedBytesPerOp returns the "B/op" metric, which is calculated as r.MemBytes / r.N.
  func (v BenchmarkResult) AllocedBytesPerOp() int64

  // String returns a summary of the benchmark results. It follows the benchmark result line format from https://golang.org/design/14313-benchmark-format, not including the benchmark name. Extra metrics override built-in metrics of the same name. String does not include allocs/op or B/op, since those are reported by [BenchmarkResult.MemString].
  func (v BenchmarkResult) String() string

  // MemString returns r.AllocedBytesPerOp and r.AllocsPerOp in the same format as 'go test'.
  func (v BenchmarkResult) MemString() string

// RunBenchmarks is an internal function but exported because it is cross-package; it is part of the implementation of the "go test" command.
func RunBenchmarks(matchString func(pat, str string) (bool, error), benchmarks []InternalBenchmark)

// A PB is used by RunParallel for running parallel benchmarks.
type PB struct{}

  // Next reports whether there are more iterations to execute.
  func (v PB) Next() bool

// Benchmark benchmarks a single function. It is useful for creating custom benchmarks that do not use the "go test" command.
func Benchmark(f func(b *B)) BenchmarkResult

// CoverBlock records the coverage data for a single basic block. The fields are 1-indexed, as in an editor: The opening line of the file is number 1, for example. Columns are measured in bytes. NOTE: This struct is internal to the testing infrastructure and may change. It is not covered (yet) by the Go 1 compatibility guidelines.
type CoverBlock struct{}

  // Line number for block start.
  Line0 uint32

  // Column number for block start.
  Col0 uint16

  // Line number for block end.
  Line1 uint32

  // Column number for block end.
  Col1 uint16

  // Number of statements included in this block.
  Stmts uint16

// Cover records information about test coverage checking. NOTE: This struct is internal to the testing infrastructure and may change. It is not covered (yet) by the Go 1 compatibility guidelines.
type Cover struct{}

  // Mode recorded by `Cover`. Access this field on the testing package’s `Cover` value.
  Mode string

  // Counters recorded by `Cover`. Access this field on the testing package’s `Cover` value.
  Counters map[string][]uint32

  // Blocks recorded by `Cover`. Access this field on the testing package’s `Cover` value.
  Blocks map[string][]CoverBlock

  // Covered packages recorded by `Cover`. Access this field on the testing package’s `Cover` value.
  CoveredPackages string

// RegisterCover records the coverage data accumulators for the tests. NOTE: This function is internal to the testing infrastructure and may change. It is not covered (yet) by the Go 1 compatibility guidelines.
func RegisterCover(c Cover)

// Description and expected output of an example run by the testing harness.
type InternalExample struct{}

  // Callback invoked by the generated test harness. Define a matching function in a `_test.go` file instead of constructing `InternalExample` manually.
  Name string

  // Callback invoked by the generated test harness. Define a matching function in a `_test.go` file instead of constructing `InternalExample` manually.
  F func()

  // Callback invoked by the generated test harness. Define a matching function in a `_test.go` file instead of constructing `InternalExample` manually.
  Output string

  // Callback invoked by the generated test harness. Define a matching function in a `_test.go` file instead of constructing `InternalExample` manually.
  Unordered bool

// RunExamples is an internal function but exported because it is cross-package; it is part of the implementation of the "go test" command.
func RunExamples(matchString func(pat, str string) (bool, error), examples []InternalExample) (ok bool)

// InternalFuzzTarget is an internal type but exported because it is cross-package; it is part of the implementation of the "go test" command.
type InternalFuzzTarget struct{}

  // Callback invoked by the generated test harness. Define a matching function in a `_test.go` file instead of constructing `InternalFuzzTarget` manually.
  Name string

  // Callback invoked by the generated test harness. Define a matching function in a `_test.go` file instead of constructing `InternalFuzzTarget` manually.
  Fn func(f *F)

// F is a type passed to fuzz tests.
type F struct{}

  // Helper marks the calling function as a test helper function. When printing file and line information, that function will be skipped. Helper may be called simultaneously from multiple goroutines.
  func (v F) Helper()

  // Fail marks the function as having failed but continues execution.
  func (v F) Fail()

  // Skipped reports whether the test was skipped.
  func (v F) Skipped() bool

  // Add will add the arguments to the seed corpus for the fuzz test. This will be a no-op if called after or within the fuzz target, and args must match the arguments for the fuzz target.
  func (v F) Add(args ...any)

  // Fuzz runs the fuzz function, ff, for fuzz testing. If ff fails for a set of arguments, those arguments will be added to the seed corpus.
  func (v F) Fuzz(ff any)

// Coverage reports the current code coverage as a fraction in the range [0, 1]. If coverage is not enabled, Coverage returns 0.
func Coverage() float64

// Init registers testing flags. These flags are automatically registered by the "go test" command before running test functions, so Init is only needed when calling functions such as Benchmark without using "go test".
func Init()

// Short reports whether the -test.short flag is set.
func Short() bool

// Testing reports whether the current code is being run in a test. This will report true in programs created by "go test", false in programs created by "go build".
func Testing() bool

// CoverMode reports what the test coverage mode is set to. The values are "set", "count", or "atomic". The return value will be empty if test coverage is not enabled.
func CoverMode() string

// Verbose reports whether the -test.v flag is set.
func Verbose() bool

// TB is the interface common to [T], [B], and [F].
type TB struct{}

  // ArtifactDir returns a directory in which the test should store output files. When the -artifacts flag is provided, this directory is located under the output directory. Otherwise, ArtifactDir returns a temporary directory that is removed after the test completes. Each test or subtest within each test package has a unique artifact directory. Repeated calls to ArtifactDir in the same test or subtest return the same directory.
  func (v TB) ArtifactDir() string

  // Attr emits a test attribute associated with this test. The key must not contain whitespace. The value must not contain newlines or carriage returns. The meaning of different attribute keys is left up to continuous integration systems and test frameworks. Test attributes are emitted immediately in the test log, but they are intended to be treated as unordered.
  func (v TB) Attr(key, value string)

  // Cleanup registers a function to be called when the test (or subtest) and all its subtests complete. Cleanup functions will be called in last added, first called order.
  func (v TB) Cleanup(func())

  // Return the error description for display. Use `errors.As` when code needs to inspect the typed error.
  func (v TB) Error(args ...any)

  // Errorf is equivalent to Logf followed by Fail.
  func (v TB) Errorf(format string, args ...any)

  // Fail marks the function as having failed but continues execution.
  func (v TB) Fail()

  // FailNow marks the function as having failed and stops its execution by calling [runtime.Goexit] (which then runs all deferred calls in the current goroutine). Execution will continue at the next test or benchmark. FailNow must be called from the goroutine running the test or benchmark function, not from other goroutines created during the test. Calling FailNow does not stop those other goroutines.
  func (v TB) FailNow()

  // Failed reports whether the function has failed.
  func (v TB) Failed() bool

  // Fatal is equivalent to Log followed by FailNow.
  func (v TB) Fatal(args ...any)

  // Fatalf is equivalent to Logf followed by FailNow.
  func (v TB) Fatalf(format string, args ...any)

  // Helper marks the calling function as a test helper function. When printing file and line information, that function will be skipped. Helper may be called simultaneously from multiple goroutines.
  func (v TB) Helper()

  // Log formats its arguments using default formatting, analogous to [fmt.Println], and records the text in the error log. For tests, the text will be printed only if the test fails or the -test.v flag is set. For benchmarks, the text is always printed to avoid having performance depend on the value of the -test.v flag. It is an error to call Log after a test or benchmark returns.
  func (v TB) Log(args ...any)

  // Logf formats its arguments according to the format, analogous to [fmt.Printf], and records the text in the error log. A final newline is added if not provided. For tests, the text will be printed only if the test fails or the -test.v flag is set. For benchmarks, the text is always printed to avoid having performance depend on the value of the -test.v flag. It is an error to call Logf after a test or benchmark returns.
  func (v TB) Logf(format string, args ...any)

  // Name returns the name of the running (sub-) test or benchmark. The name will include the name of the test along with the names of any nested sub-tests. If two sibling sub-tests have the same name, Name will append a suffix to guarantee the returned name is unique.
  func (v TB) Name() string

  // Setenv calls os.Setenv(key, value) and uses Cleanup to restore the environment variable to its original value after the test. Because Setenv affects the whole process, it cannot be used in parallel tests or tests with parallel ancestors.
  func (v TB) Setenv(key, value string)

  // Chdir calls [os.Chdir] and uses Cleanup to restore the current working directory to its original value after the test. On Unix, it also sets PWD environment variable for the duration of the test. Because Chdir affects the whole process, it cannot be used in parallel tests or tests with parallel ancestors.
  func (v TB) Chdir(dir string)

  // Skip is equivalent to Log followed by SkipNow.
  func (v TB) Skip(args ...any)

  // SkipNow marks the test as having been skipped and stops its execution by calling [runtime.Goexit]. If a test fails (see Error, Errorf, Fail) and is then skipped, it is still considered to have failed. Execution will continue at the next test or benchmark. See also FailNow. SkipNow must be called from the goroutine running the test, not from other goroutines created during the test.
  func (v TB) SkipNow()

  // Skipf is equivalent to Logf followed by SkipNow.
  func (v TB) Skipf(format string, args ...any)

  // Skipped reports whether the test was skipped.
  func (v TB) Skipped() bool

  // TempDir returns a temporary directory for the test to use. The directory is automatically removed when the test and all its subtests complete. Each subsequent call to TempDir returns a unique directory; if the directory creation fails, TempDir terminates the test by calling Fatal. If the environment variable GOTMPDIR is set, the temporary directory will be created somewhere beneath it.
  func (v TB) TempDir() string

  // Context returns a context that is canceled just before Cleanup-registered functions are called. Cleanup functions can wait for any resources that shut down on [context.Context.Done] before the test or benchmark completes.
  func (v TB) Context() context.Context

  // Output returns a Writer that writes to the same test output stream as TB.Log. The output is indented like TB.Log lines, but Output does not add source locations or newlines. The output is internally line buffered, and a call to TB.Log or the end of the test will implicitly flush the buffer, followed by a newline. After a test function and all its parents return, neither Output nor the Write method may be called.
  func (v TB) Output() io.Writer

// T is a type passed to Test functions to manage test state and support formatted test logs.
type T struct{}

  // Parallel signals that this test is to be run in parallel with (and only with) other parallel tests, and pauses until all non-parallel tests have finished.
  func (v T) Parallel()

  // Setenv calls os.Setenv(key, value) and uses Cleanup to restore the environment variable to its original value after the test.
  func (v T) Setenv(key, value string)

  // Chdir calls [os.Chdir] and uses Cleanup to restore the current working directory to its original value after the test. On Unix, it also sets PWD environment variable for the duration of the test.
  func (v T) Chdir(dir string)

  // Run runs f as a subtest of t called name. It runs f in a separate goroutine and blocks until f returns or calls t.Parallel to become a parallel test. Run reports whether f succeeded (or at least did not fail before calling t.Parallel).
  func (v T) Run(name string, f func(t *T)) bool

  // Deadline reports the time at which the test binary will have exceeded the timeout specified by the -timeout flag.
  func (v T) Deadline() (deadline time.Time, ok bool)

// InternalTest is an internal type but exported because it is cross-package; it is part of the implementation of the "go test" command.
type InternalTest struct{}

  // Callback invoked by the generated test harness. Define a matching function in a `_test.go` file instead of constructing `InternalTest` manually.
  Name string

  // Callback invoked by the generated test harness. Define a matching function in a `_test.go` file instead of constructing `InternalTest` manually.
  F func(*T)

// Main is an internal function, part of the implementation of the "go test" command. It was exported because it is cross-package and predates "internal" packages. It is no longer used by "go test" but preserved, as much as possible, for other systems that simulate "go test" using Main, but Main sometimes cannot be updated as new functionality is added to the testing package. Systems simulating "go test" should be updated to use [MainStart].
func Main(matchString func(pat, str string) (bool, error), tests []InternalTest, benchmarks []InternalBenchmark, examples []InternalExample)

// M is a type passed to a TestMain function to run the actual tests.
type M struct{}

  // Run runs the tests. It returns an exit code to pass to os.Exit. The exit code is zero when all tests pass, and non-zero for any kind of failure. For machine readable test results, parse the output of 'go test -json'.
  func (v M) Run() (code int)

// MainStart is meant for use by tests generated by 'go test'. It is not meant to be called directly and is not subject to the Go 1 compatibility document. It may change signature from release to release.
func MainStart(deps testDeps, tests []InternalTest, benchmarks []InternalBenchmark, fuzzTargets []InternalFuzzTarget, examples []InternalExample) *M

// RunTests is an internal function but exported because it is cross-package; it is part of the implementation of the "go test" command.
func RunTests(matchString func(pat, str string) (bool, error), tests []InternalTest) (ok bool)
