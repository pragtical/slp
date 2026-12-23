/** Indexed collection of elements. Check the length before accessing the first or last element. */
module Array: {

  /** Apply the supplied transformation to each element in order. Use a filter to exclude elements. */
  let map: (array: array<a>, f: a => b) => array<b>

  /** Keep elements for which the predicate succeeds. */
  let filter: (array: array<a>, predicate: a => bool) => array<a>

  /** Read the length of the sequence. */
  let length: (array: array<a>) => int

  /** Retrieve a value by key. Supply a fallback when missing keys are expected. */
  let get: (array: array<a>, index: int) => option<a>

  /** Append a value to the end of the sequence. */
  let push: (array: array<a>, element: a) => int
}
