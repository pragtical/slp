import "core:c/libc/tests"

// Use `import "core:c/libc/tests"` for tests support. The module provides `main`, `test_atexit`, `test_signal` and `test_sjlj`.
package libc_tests
  // Entry point for the `c.libc.tests` example. Run the package directly to exercise the sample.
  main :: proc()
  // Verify atexit using the test runner for `c.libc.tests`. Failed expectations are reported through the test context.
  test_atexit :: proc()
  // Verify signal using the test runner for `c.libc.tests`. Failed expectations are reported through the test context.
  test_signal :: proc()
  // Verify sjlj using the test runner for `c.libc.tests`. Failed expectations are reported through the test context.
  test_sjlj :: proc()
  // Verify stdio using the test runner for `c.libc.tests`. Failed expectations are reported through the test context.
  test_stdio :: proc()
  // Verify thread using the test runner for `c.libc.tests`. Failed expectations are reported through the test context.
  test_thread :: proc()
