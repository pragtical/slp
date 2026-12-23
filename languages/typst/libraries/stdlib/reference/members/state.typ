/// Typst operations available through `state.`.
#let state = (

  /// Use `state.get()` in Typst code.
  #let get() = value

  /// Use `state.at(selector)` in Typst code.
  #let at(selector) = value

  /// Retrieves the value of the state at the end of the document.
  #let final() = value

  /// Updates the value of the state.
  #let update(update) = content

)
