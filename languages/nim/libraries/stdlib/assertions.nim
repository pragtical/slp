import std/assertions
## Use `import std/assertions` for assertions support. The module provides `raiseAssert`, `failedAssertImpl`, `assert` and `doAssert`.
module assertions

  ## Raises an `AssertionDefect` with `msg`.
  proc raiseAssert*(msg: string)

  ## Raises an `AssertionDefect` with `msg`, but this is hidden from the effect system. Called when an assertion failed.
  proc failedAssertImpl*(msg: string)

  ## Raises `AssertionDefect` with `msg` if `cond` is false. Note that `AssertionDefect` is hidden from the effect system, so it doesn't produce `{.raises: [AssertionDefect].}`. This exception is only supposed to be caught by unit testing frameworks.
  template assert*(cond: untyped, msg = "")

  ## Similar to `assert <#assert.t,untyped,string>`_ but is always turned on regardless of `--assertions`.
  template doAssert*(cond: untyped, msg = "")

  ## Sets an assertion failure handler that will intercept any assert statements following `onFailedAssert` in the current scope.
  template onFailedAssert*(msg, code: untyped): untyped

  ## Raises `AssertionDefect` if specified `code` does not raise `exception`.
  template doAssertRaises*(exception: typedesc, code: untyped)
