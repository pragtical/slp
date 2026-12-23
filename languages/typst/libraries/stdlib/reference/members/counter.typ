/// Typst operations available through `counter.`.
#let counter = (

  /// Retrieves the value of the counter at the current location. Always returns an array of integers, even if the counter has just one number.
  #let get() = array

  /// Displays the value of the counter.
  #let display(numbering, at: at, both: both) = value

  /// Retrieves the value of the counter at the given location. Always returns an array of integers, even if the counter has just one number.
  #let at(selector) = array

  /// Retrieves the value of the counter at the end of the document. Always returns an array of integers, even if the counter has just one number.
  #let final() = array

  /// Increases the value of the counter by one.
  #let step(level: level) = content

  /// Updates the value of the counter.
  #let update(update) = content

)
