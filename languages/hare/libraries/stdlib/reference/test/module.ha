use test;

// Import `test` to use these exported functions.
export namespace test {

  // Returns the name of the currently running test.
  export fn current() str;

  // Expect the currently running test to abort. The test will fail if it doesn't
  // abort.
  export fn expectabort() void;

  // Skip the currently running test, formatting the message like with
  // `fmt::fprint`.
  export fn skip(why: fmt::formattable...) never;

  // Skip the currently running test, formatting the message like with
  // `fmt::fprintf`.
  export fn skipf(fmt: str, args: fmt::field...) never;

  // Check the $HARETEST_INCLUDE space-delimited environment variable for
  // keywords. If any of the keywords aren't present, the currently running test
  // is skipped.
  export fn require(keywords: str...) void;

}
