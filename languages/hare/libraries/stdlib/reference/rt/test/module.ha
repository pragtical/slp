use rt::test;

// Import `rt::test` to use these exported functions.
export namespace test {

  // Use `test::entrypoint()` after importing `rt::test`. The result has type `never`.
  export fn entrypoint() never;

  // Use `test::entrypoint()` after importing `rt::test`. The result has type `void`.
  export fn entrypoint() void;

  // Use `test::main()` after importing `rt::test`. The result has type `void`.
  export fn main() void;

}
