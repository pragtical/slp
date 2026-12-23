import "core:testing"


// The implementation of the `odin test` runner and procedures user tests can use for this purpose.
package testing

  // IMPORTANT NOTE: Compiler requires this layout
  Test_Signature :: proc(^T)

  // cleanup registers a procedure and user_data, which will be called when the test, and all its subtests, complete. Cleanup procedures will be called in LIFO (last added, first called) order.
  cleanup :: proc(t: ^T, procedure: proc(rawptr), user_data: rawptr)
  // Destroy report for `testing`. Usage: `testing.destroy_report(report)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/testing/reporting.odin#L131)
  destroy_report :: proc(report: ^Report)
  // Destroy task allocator for `testing`. Usage: `testing.destroy_task_allocator(ta)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/testing/runner.odin#L146)
  destroy_task_allocator :: proc(ta: ^Task_Allocator)
  // Convert do go to error friendly location.
  do_go_to_error_friendly_location :: proc(opts: log.Options, buf: ^strings.Builder, location := #caller_location)
  // Draw status bar for `testing`. Usage: `testing.draw_status_bar(w, threads_string, total_done_count, total_test_count)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/testing/reporting.odin#L351)
  draw_status_bar :: proc(w: io.Writer, threads_string: string, total_done_count, total_test_count: int)
  // End t for `testing`. Updates `t.cleanups`. [Source](https://github.com/odin-lang/Odin/blob/master/core/testing/runner.odin#L101)
  end_t :: proc(t: ^T)
  // Expect for `testing`. [Source](https://github.com/odin-lang/Odin/blob/master/core/testing/testing.odin#L141)
  expect :: proc(t: ^T, ok: bool, msg := "", expr := #caller_expression(ok), loc := #caller_location) -> bool

  // Let the test runner know that it should expect an assertion failure from a specific location in the source code for this test. The test fails if it returns without one.
  expect_assert_from :: proc(t: ^T, expected_place: runtime.Source_Code_Location, caller_loc := #caller_location)

  // Let the test runner know that it should expect an assertion failure with a specific message for this test. The test fails if it returns without one.
  expect_assert_message :: proc(t: ^T, expected_message: string, caller_loc := #caller_location)
  // Expect leaks for `testing`. Usage: `testing.expect_leaks(t, client_test, verifier)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/testing/testing.odin#L175)
  expect_leaks :: proc(t: ^T, client_test: proc(t: ^T), verifier: Memory_Verifier_Proc)

  // Let the test runner know that it should expect a signal to be raised within this test. The test fails if it returns without one.
  expect_signal :: proc(t: ^T, #any_int sig: i32, loc := #caller_location)
  // Expect value for `testing`. [Source](https://github.com/odin-lang/Odin/blob/master/core/testing/testing.odin#L163)
  expect_value :: proc(t: ^T, value, expected: $T, loc := #caller_location, value_expr := #caller_expression(value)) -> bool where intrinsics.type_is_comparable(T)
  // Expectf for `testing`. [Source](https://github.com/odin-lang/Odin/blob/master/core/testing/testing.odin#L154)
  expectf :: proc(t: ^T, ok: bool, format: string, args: ..any, loc := #caller_location) -> bool
  // Fail for `testing`. [Source](https://github.com/odin-lang/Odin/blob/master/core/testing/testing.odin#L79)
  fail :: proc(t: ^T, loc := #caller_location)

  // fail_now will cause a test to immediately fail and abort, much in the same way a failed assertion or panic call will stop a thread.
  fail_now :: proc(t: ^T, msg := "", loc := #caller_location) -> !
  // Returns `t.error_count != 0`.
  failed :: proc(t: ^T) -> bool
  // Format log text for `testing`. The allocator determines the lifetime of the returned storage. [Source](https://github.com/odin-lang/Odin/blob/master/core/testing/logging.odin#L80)
  format_log_text :: proc(level: runtime.Logger_Level, text: string, options: runtime.Logger_Options, location: runtime.Source_Code_Location, at_time: time.Time, allocator := context.allocator) -> string
  // Inline pool add task for `testing`. Updates `pool.task` and `pool.waiting`. The allocator determines the lifetime of the returned storage. [Source](https://github.com/odin-lang/Odin/blob/master/core/testing/runner.odin#L191)
  inline_pool_add_task :: proc(pool: ^Inline_Pool, allocator: mem.Allocator, procedure: thread.Task_Proc, data: rawptr, user_index: int = 0)
  // Returns `!pool.waiting && !pool.done`.
  inline_pool_is_empty :: proc(pool: ^Inline_Pool) -> bool
  // Inline pool join for `testing`. Usage: `testing.inline_pool_join(pool)`.
  inline_pool_join :: proc(pool: ^Inline_Pool)
  // Inline pool pop done for `testing`. Updates `pool.done`. [Source](https://github.com/odin-lang/Odin/blob/master/core/testing/runner.odin#L224)
  inline_pool_pop_done :: proc(pool: ^Inline_Pool) -> (task: thread.Task, got_task: bool)
  // Inline pool run for `testing`. Updates `pool.done`, `pool.done_count` and `pool.failure_count`. [Source](https://github.com/odin-lang/Odin/blob/master/core/testing/runner.odin#L205)
  inline_pool_run :: proc(pool: ^Inline_Pool, done_count, failure_count, test_count: int)
  // Inline pool shutdown for `testing`. Updates `pool.done` and `pool.waiting`. [Source](https://github.com/odin-lang/Odin/blob/master/core/testing/runner.odin#L236)
  inline_pool_shutdown :: proc(pool: ^Inline_Pool, exit_code: int = 1)
  // Inline pool stop task for `testing`. Usage: `testing.inline_pool_stop_task(pool, user_index, exit_code)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/testing/runner.odin#L232)
  inline_pool_stop_task :: proc(pool: ^Inline_Pool, user_index: int, exit_code: int = 1) -> bool

  // Organize all tests by package and sort out test state data.
  make_report :: proc(internal_tests: []Internal_Test) -> (report: Report, error: runtime.Allocator_Error)
  // Convert needs to redraw.
  needs_to_redraw :: proc(report: Report) -> bool
  // New task allocator for `testing`. [Source](https://github.com/odin-lang/Odin/blob/master/core/testing/runner.odin#L134)
  new_task_allocator :: proc() -> ^Task_Allocator
  // Package done for `testing`. When `state <= .Running`, returns `false`. [Source](https://github.com/odin-lang/Odin/blob/master/core/testing/reporting.odin#L263)
  package_done :: proc(pkg: ^Package_Run) -> bool
  // Consume cli options from the `testing` input.
  parse_cli_options :: proc(argv: []string, opts: ^Options, stdout, stderr: io.Writer)
  // Recv event for `testing`. Check `ok` before reading the other returned values. [Source](https://github.com/odin-lang/Odin/blob/master/core/testing/runner.odin#L253)
  recv_event :: proc(task_channel: ^Task_Channel, t: ^T) -> (event: Channel_Event, ok: bool)
  // Redraw package for `testing`. Usage: `testing.redraw_package(w, report, pkg)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/testing/reporting.odin#L141)
  redraw_package :: proc(w: io.Writer, report: Report, pkg: ^Package_Run)
  // Redraw report for `testing`. Usage: `testing.redraw_report(w, report, fit_to_terminal)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/testing/reporting.odin#L272)
  redraw_report :: proc(w: io.Writer, report: Report, fit_to_terminal: bool) -> (lines: int)
  // Render package for `testing`. Updates `pkg.frame_ready` and `pkg.redraw_string`. [Source](https://github.com/odin-lang/Odin/blob/master/core/testing/reporting.odin#L146)
  render_package :: proc(report: Report, pkg: ^Package_Run)
  // Report inline trap for `testing`. [Source](https://github.com/odin-lang/Odin/blob/master/core/testing/runner.odin#L261)
  report_inline_trap :: proc()
  // Restore old codepage for `testing`. Delegates to `win32.SetConsoleOutputCP(old_console_codepage)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/testing/terminal_window.odin#L14)
  restore_old_codepage :: proc()
  // Run the test task case with the supplied test context. Inspect the recorded failures after the run.
  run_test_task :: proc(task: thread.Task)
  // Runner for `testing`. Usage: `testing.runner(internal_tests)`.
  runner :: proc(internal_tests: []Internal_Test) -> bool
  // Runner logger proc for `testing`. [Source](https://github.com/odin-lang/Odin/blob/master/core/testing/logging.odin#L67)
  runner_logger_proc :: proc(logger_data: rawptr, level: runtime.Logger_Level, text: string, options: runtime.Logger_Options, location := #caller_location)
  // Send event for `testing`. Usage: `testing.send_event(t, event)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/testing/runner.odin#L244)
  send_event :: proc(t: ^T, event: Channel_Event)

  // Set a timeout after which the currently running test will fail.
  set_fail_timeout :: proc(t: ^T, duration: time.Duration, loc := #caller_location)
  // Set UTF8 codepage for `testing`.
  set_utf8_codepage :: proc()
  // Setup signal handler for `testing`. [Source](https://github.com/odin-lang/Odin/blob/master/core/testing/signal_handler.odin#L57)
  setup_signal_handler :: proc()
  // Setup task signal handler for `testing`. Usage: `testing.setup_task_signal_handler(test_index)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/testing/signal_handler.odin#L63)
  setup_task_signal_handler :: proc(test_index: int)
  // Returns `_should_stop_runner()`.
  should_stop_runner :: proc() -> bool
  // Returns `_should_stop_test()`.
  should_stop_test :: proc() -> (test_index: int, reason: Stop_Reason, ok: bool)
  // Task allocator interface for `testing`. Usage: `testing.task_allocator_interface(ta)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/testing/runner.odin#L154)
  task_allocator_interface :: proc(ta: ^Task_Allocator) -> mem.Allocator
  // Verify assertion failure proc using the test runner for `testing`. Failed expectations are reported through the test context.
  test_assertion_failure_proc :: proc(prefix, message: string, loc: runtime.Source_Code_Location) -> !
  // Verify logger proc using the test runner for `testing`. Failed expectations are reported through the test context.
  test_logger_proc :: proc(logger_data: rawptr, level: runtime.Logger_Level, text: string, options: runtime.Logger_Options, location := #caller_location)
  // Write log messages to the destination.
  write_log_messages :: proc(w: io.Writer, log_messages: ^[dynamic]Log_Message)
  // Write memory report to the destination.
  write_memory_report :: proc(w: io.Writer, tracker: ^mem.Tracking_Allocator, pkg, name: string)
