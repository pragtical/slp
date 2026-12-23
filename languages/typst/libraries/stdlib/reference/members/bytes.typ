/// Typst operations available through `bytes.`.
#let bytes = (

  /// The length in bytes.
  #let len() = int

  /// Returns the byte at the specified index. Returns the default value if the index is out of bounds or fails with an error if no default value was specified.
  #let at(index, default: default) = value

  /// Extracts a subslice of the bytes. Fails with an error if the start or end index is out of bounds.
  #let slice(start, end, count: count) = bytes

)
