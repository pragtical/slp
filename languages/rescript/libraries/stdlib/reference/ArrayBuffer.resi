/** Use `ArrayBuffer` from the ReScript standard library. */
module ArrayBuffer: {

  /** `make(length)` creates a new ArrayBuffer with the specified length in bytes. See [`ArrayBuffer`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/ArrayBuffer/ArrayBuffer) on MDN. */
  let make: (int) => t

  /** `byteLength(arrayBuffer)` returns the size, in bytes, of the ArrayBuffer. See [`ArrayBuffer.byteLength`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/ArrayBuffer/byteLength) on MDN. */
  let byteLength: (t) => int

  /** `slice(arrayBuffer, ~start, ~end)` returns a new ArrayBuffer whose contents are a copy of this ArrayBuffer's bytes from `start`, inclusive, up to `end`, exclusive. See [`ArrayBuffer.slice`](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/ArrayBuffer/slice) on MDN. */
  let slice: (t, ~start: int=?, ~end: int=?) => t

  /** `ignore(arrayBuffer)` ignores the provided arrayBuffer and returns unit. */
  let ignore: (t) => unit

}
