/// Typst operations available through `selector.`.
#let selector = (

  /// Selects all elements that match this or any of the other selectors.
  #let or(..others) = selector

  /// Selects all elements that match this and all of the other selectors.
  #let and(..others) = selector

  /// Returns a modified selector that will only match elements that occur before the first match of `end`.
  #let before(end, inclusive: inclusive) = selector

  /// Returns a modified selector that will only match elements that occur after the first match of `start`.
  #let after(start, inclusive: inclusive) = selector

  /// Returns a modified selector that will only match elements that are contained within any elements matching the `ancestor` selector.
  #let within(ancestor) = selector

)
