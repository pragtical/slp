/// Typst operations available through `dictionary.`.
#let dictionary = (

  /// The number of pairs in the dictionary.
  #let len() = int

  /// Returns the value associated with the specified key in the dictionary.
  #let at(key, default: default) = value

  /// Inserts a new pair into the dictionary. If the dictionary already contains this key, the value is updated.
  #let insert(key, value) = none

  /// Removes a pair from the dictionary by key and return the value.
  #let remove(key, default: default) = value

  /// Returns the keys of the dictionary as an array in insertion order.
  #let keys() = array

  /// Returns the values of the dictionary as an array in insertion order.
  #let values() = array

  /// Returns the keys and values of the dictionary as an array of pairs. Each pair is represented as an array of length two.
  #let pairs() = array

  /// Produces a new dictionary with only the pairs from the original one for which the given function returns `{true}`.
  #let filter(test) = dictionary

  /// Produces a new dictionary where the keys are the same, but the values are transformed with the given function.
  /// ```typst
  /// #(a: 0, b: 1, c: 2).map(v => v + 1)
  /// ```
  #let map(mapper) = dictionary

)
