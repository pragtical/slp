/** Use `Global` from the ReScript standard library. */
module Global: {

  /** `setTimeout(callback, durationInMilliseconds)` starts a timer that will execute `callback` after `durationInMilliseconds`. */
  let setTimeout: (unit => unit, int) => timeoutId

  /** `setTimeoutFloat(callback, durationInMilliseconds)` starts a timer that will execute `callback` after `durationInMilliseconds`. */
  let setTimeoutFloat: (unit => unit, float) => timeoutId

  /** `clearTimeout(timeoutId)` clears a scheduled timeout if it hasn't already executed. */
  let clearTimeout: (timeoutId) => unit

  /** `setInterval(callback, intervalInMilliseconds)` starts an interval that will execute `callback` every `durationInMilliseconds` milliseconds. */
  let setInterval: (unit => unit, int) => intervalId

  /** `setIntervalFloat(callback, intervalInMilliseconds)` starts an interval that will execute `callback` every `durationInMilliseconds` milliseconds. */
  let setIntervalFloat: (unit => unit, float) => intervalId

  /** `clearInterval(intervalId)` clears a scheduled interval. */
  let clearInterval: (intervalId) => unit

  /** Encodes a URI by replacing characters in the provided string that aren't valid in a URL. */
  let encodeURI: (string) => string

  /** Decodes a previously encoded URI back to a regular string. */
  let decodeURI: (string) => string

  /** Encodes a string so it can be used as part of a URI. */
  let encodeURIComponent: (string) => string

  /** Decodes a previously URI encoded string back to its original form. */
  let decodeURIComponent: (string) => string

  /** `ignore(timeoutId)` ignores the provided timeoutId and returns unit. */
  let ignore: (timeoutId) => unit

  /** `ignore(intervalId)` ignores the provided intervalId and returns unit. */
  let ignore: (intervalId) => unit

}
