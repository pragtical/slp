import std/unittest

## :Author: Zahary Karadjov
module unittest
  ## Change the set of formatters that receive unit test results. Register a formatter before running the suite.
  proc addOutputFormatter*(formatter: OutputFormatter)
  ## Change the set of formatters that receive unit test results. Register a formatter before running the suite.
  proc delOutputFormatter*(formatter: OutputFormatter)
  ## Create the default test reporter that prints suite and test results to the terminal.
  proc defaultConsoleFormatter*(): ConsoleOutputFormatter

  ## Creates a formatter that writes report to the specified stream in JUnit format. The ``stream`` is NOT closed automatically when the test are finished, because the formatter has no way to know when all tests are finished. You should invoke formatter.close() to finalize the report.
  proc newJUnitOutputFormatter*(stream: Stream): JUnitOutputFormatter

  ## Completes the report and closes the underlying stream.
  proc close*(formatter: JUnitOutputFormatter)

  ## Declare a test suite identified by `name` with optional ``setup`` and/or ``teardown`` section.
  template suite*(name, body)

  ## Define a single test case identified by `name`.
  template test*(name, body)

  ## Set a checkpoint identified by `msg`. Upon test failure all checkpoints encountered so far are printed out. Example:
  proc checkpoint*(msg: string)

  ## Verify if a statement or a list of statements is true. A helpful error message and set checkpoints are printed out on failure (if ``outputLevel`` is not ``PRINT_NONE``).
  macro check*(conditions: untyped): untyped

  ## Same as `check` except any failed test causes the program to quit immediately. Any teardown statements are not executed and the failed test output is not generated.
  template require*(conditions: untyped)

  ## Test if `body` raises an exception found in the passed `exceptions`. The test passes if the raised exception is part of the acceptable exceptions. Otherwise, it fails.
  macro expect*(exceptions: varargs[typed], body: untyped): untyped
