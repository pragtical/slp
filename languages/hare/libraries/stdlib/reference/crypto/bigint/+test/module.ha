use crypto::bigint;

// Import `crypto::bigint` to use these exported functions.
export namespace bigint {

  // The caller must free the result.
  // Build selector `+test`.
  export fn fromhex(h: str) []word;

  // 'h' must be lower than 'm'
  // Build selector `+test`.
  export fn fromhexmod(h: str, m: []word) []word;

  // The caller must free the result.
  // Build selector `+test`.
  export fn tohex(x: []word) str;

  // Use `bigint::equalshex(x: []word, h: str)` after importing `crypto::bigint`. The result has type `bool`.
  // Build selector `+test`.
  export fn equalshex(x: []word, h: str) bool;

}
