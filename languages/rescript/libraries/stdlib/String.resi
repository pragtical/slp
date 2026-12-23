/** Text value. Use the library’s comparison and slicing operations when working with substrings. */
module String: {

  /** Read the length of the sequence. */
  let length: (input: string) => int

  /** Remove leading and trailing whitespace. */
  let trim: (input: string) => string

  /** Separate text into parts at matching delimiters. */
  let split: (input: string, separator: string) => array<string>

  /** Convert letters to lowercase. */
  let toLowerCase: (input: string) => string
}
