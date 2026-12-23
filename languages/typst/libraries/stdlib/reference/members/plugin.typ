/// Typst operations available through `plugin.`.
#let plugin = (

  /// Calls a plugin function that has side effects and returns a new module with plugin functions that are guaranteed to have observed the results of the mutable call.
  #let transition(func, ..arguments) = module

)
