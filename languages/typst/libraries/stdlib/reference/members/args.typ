/// Typst operations available through `args.`.
#let args = (

  /// Returns the number of arguments, positional or named.
  /// ```typst
  /// #arguments(a: "b", none, 1).len()
  /// ```
  #let len() = int

  /// Returns the positional argument at the specified index, or the named argument with the specified name.
  /// ```typst
  /// #let args = arguments(1, x: 2, 3)
  /// #args.at(1) \
  /// #args.at("x") \
  /// #args.x
  /// ```
  #let at(key, default: default) = value

  /// Returns the positional arguments as an array.
  /// ```typst
  /// #arguments(1, a: 2, "foo").pos()
  /// ```
  #let pos() = array

  /// Returns the named arguments as a dictionary.
  /// ```typst
  /// #arguments(1, a: 2, "foo").named()
  /// ```
  #let named() = dictionary

  /// Produces a new `arguments` with only the arguments for which the value passes the test.
  /// ```typst
  /// #{
  /// arguments(-1, a: 0, b: 1, 2)
  /// .filter(v => v > 0)
  /// }
  /// ```
  #let filter(test) = args

  /// Produces a new `arguments` by transforming each argument value with the passed function.
  /// ```typst
  /// #{
  /// arguments(0, a: 1, 2)
  /// .map(v => v + 1)
  /// }
  /// ```
  #let map(mapper) = args

)
