/** Use `Console` from the ReScript standard library. */
module Console: {

  /** `assert_(assertion, value)` print a message to console if `assertion` evaluates `false`. Does nothing if it's `true`. */
  let assert_: (bool, 'a) => unit

  /** `assert2(v1, v2)`. Like `assert_`, but with two arguments. */
  let assert2: (bool, 'a, 'b) => unit

  /** `assert3(v1, v2, v3)`. Like `assert_`, but with three arguments. */
  let assert3: (bool, 'a, 'b, 'c) => unit

  /** `assert4(v1, v2, v3, v4)`. Like `assert_`, but with four arguments. */
  let assert4: (bool, 'a, 'b, 'c, 'd) => unit

  /** `assert5(v1, v2, v3, v4, v5)`. Like `assert_`, but with five arguments. */
  let assert5: (bool, 'a, 'b, 'c, 'd, 'e) => unit

  /** `assert6(v1, v2)`. Like `assert_`, but with six arguments. */
  let assert6: (bool, 'a, 'b, 'c, 'd, 'e, 'f) => unit

  /** `assertMany(assertion, arr)`. Like `assert_`, but variadic. */
  let assertMany: (bool, array<_>) => unit

  /** `clear()` clears the console, if allowed. */
  let clear: (unit) => unit

  /** `count(label)` prints to the console the number of times it's been called with the given label. */
  let count: (string) => unit

  /** `countReset(label)` resets the count for the given label to 0. */
  let countReset: (string) => unit

  /** `debug(value)` print a debug message to console. */
  let debug: ('a) => unit

  /** `debug2(v1, v2)`. Like `debug`, but with two arguments. */
  let debug2: ('a, 'b) => unit

  /** `debug3(v1, v2, v3)`. Like `debug`, but with three arguments. */
  let debug3: ('a, 'b, 'c) => unit

  /** `debug4(v1, v2, v3, v4)`. Like `debug`, but with four arguments. */
  let debug4: ('a, 'b, 'c, 'd) => unit

  /** `debug5(v1, v2, v3, v4, v5)`. Like `debug`, but with five arguments. */
  let debug5: ('a, 'b, 'c, 'd, 'e) => unit

  /** `debug6(v1, v2, v3, v4, v5, v6)`. Like `debug`, but with six arguments. */
  let debug6: ('a, 'b, 'c, 'd, 'e, 'f) => unit

  /** `debugMany(arr)`. Like `debug`, but variadic. */
  let debugMany: (array<_>) => unit

  /** `dir(object, options)` displays an interactive view of the object in the console. */
  let dir: ('a, ~options: dirOptions=?) => unit

  /** `dirxml(object)` displays an interactive tree view of an XML/HTML element in the console. */
  let dirxml: ('a) => unit

  /** `error(value)` prints an error message to console. */
  let error: ('a) => unit

  /** `error(v1, v2)`. Like `error`, but two arguments. */
  let error2: ('a, 'b) => unit

  /** `error3(v1, v2, v3)`. Like `error`, but three arguments. */
  let error3: ('a, 'b, 'c) => unit

  /** `error4(v1, v2, v3, v4)`. Like `error`, but with four arguments. */
  let error4: ('a, 'b, 'c, 'd) => unit

  /** `error5(v1, v2, v3, v4, v5)`. Like `error`, but with five arguments. */
  let error5: ('a, 'b, 'c, 'd, 'e) => unit

  /** `error6(v1, v2, v3, v4, v5, v6)`. Like `error`, but with six arguments. */
  let error6: ('a, 'b, 'c, 'd, 'e, 'f) => unit

  /** `group(label)` creates a new "group" level with the given label. */
  let group: (string) => unit

  /** `groupCollapsed(label)`. Like `group` but collapses the group initially. */
  let groupCollapsed: (string) => unit

  /** `groupEnd()` ends the current group. */
  let groupEnd: (unit) => unit

  /** `errorMany(arr)`. Like `error`, but variadic. */
  let errorMany: (array<_>) => unit

  /** `info(value)` print an informational message to console. */
  let info: ('a) => unit

  /** `info2(v1, v2)`. Like `info`, but with two arguments. */
  let info2: ('a, 'b) => unit

  /** `info3(v1, v2, v3)`. Like `info`, but with three arguments. */
  let info3: ('a, 'b, 'c) => unit

  /** `info4(v1, v2, v3, v4)`. Like `info`, but with four arguments. */
  let info4: ('a, 'b, 'c, 'd) => unit

  /** `info5(v1, v2, v3, v4, v5)`. Like `info`, but with five arguments. */
  let info5: ('a, 'b, 'c, 'd, 'e) => unit

  /** `info6(v1, v2, v3, v4, v5, v6)`. Like `info`, but with six arguments. */
  let info6: ('a, 'b, 'c, 'd, 'e, 'f) => unit

  /** `infoMany(arr)`. Like `info`, but variadic. */
  let infoMany: (array<_>) => unit

  /** `log(value)` print a message to console. */
  let log: ('a) => unit

  /** `log2(v1, v2)`. Like `log`, but with two arguments. */
  let log2: ('a, 'b) => unit

  /** `log3(v1, v2, v3)`. Like `log`, but with three arguments. */
  let log3: ('a, 'b, 'c) => unit

  /** `log4(v1, v2, v3, v4)`. Like `log`, but with four arguments. */
  let log4: ('a, 'b, 'c, 'd) => unit

  /** `log5(v1, v2, v3, v4, v5)`. Like `log`, but with five arguments. */
  let log5: ('a, 'b, 'c, 'd, 'e) => unit

  /** `log6(v1, v2, v3, v4, v5, v6)`. Like `log`, but with six arguments. */
  let log6: ('a, 'b, 'c, 'd, 'e, 'f) => unit

  /** `logMany(arr)`. Like `log`, but variadic. */
  let logMany: (array<_>) => unit

  /** `table(object)` displays an tabular view of the object in the console. */
  let table: ('a) => unit

  /** `time(label)` creates a timer to measure how long an operation takes. `label` must be a unique name. Call `console.timeEnd` with the same `label` to print output time. */
  let time: (string) => unit

  /** `timeEnd(label)` stops a timer created by `time`. */
  let timeEnd: (string) => unit

  /** `timeLog(label)` prints the current elapsed time of the given timer to the console. */
  let timeLog: (string) => unit

  /** `trace()` print a stack trace to console. */
  let trace: (unit) => unit

  /** `warn(value)` print a warning message to console. */
  let warn: ('a) => unit

  /** `warn2(v1, v2)`. Like `warn`, but two arguments. */
  let warn2: ('a, 'b) => unit

  /** `warn3(v1, v2, v3)`. Like `warn`, but three arguments. */
  let warn3: ('a, 'b, 'c) => unit

  /** `warn4(v1, v2, v3, v4)`. Like `warn`, but with four arguments. */
  let warn4: ('a, 'b, 'c, 'd) => unit

  /** `warn5(v1, v2, v3, v4, v5)`. Like `warn`, but with five arguments. */
  let warn5: ('a, 'b, 'c, 'd, 'e) => unit

  /** `warn6(v1, v2, v3, v4, v5, v6)`. Like `warn`, but with six arguments. */
  let warn6: ('a, 'b, 'c, 'd, 'e, 'f) => unit

  /** `warnMany(arr)`. Like `warn`, but variadic. */
  let warnMany: (array<_>) => unit

}
