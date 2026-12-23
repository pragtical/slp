/// Typst operations available through `gradient.`.
#let gradient = (

  /// Creates a new linear gradient, in which colors transition along a straight line.
  /// ```typst
  /// #rect(
  /// width: 100%,
  /// height: 20pt,
  /// fill: gradient.linear(
  /// ..color.map.viridis,
  /// ),
  /// )
  /// ```
  #let linear(..stops, space: space, relative: relative, dir, angle) = gradient

  /// Creates a new radial gradient, in which colors radiate away from an origin.
  #let radial(..stops, space: space, relative: relative, center: center, radius: radius, focal-center: focal-center, focal-radius: focal-radius) = gradient

  /// Creates a new conic gradient, in which colors change radially around a center point.
  #let conic(..stops, angle: angle, space: space, relative: relative, center: center) = gradient

  /// Creates a sharp version of this gradient.
  #let sharp(steps, smoothness: smoothness) = gradient

  /// Repeats this gradient a given number of times, optionally mirroring it at every second repetition.
  /// ```typst
  /// #circle(
  /// radius: 40pt,
  /// fill: gradient
  /// .radial(aqua, white)
  /// .repeat(4),
  /// )
  /// ```
  #let repeat(repetitions, mirror: mirror) = gradient

  /// Returns the kind of this gradient.
  #let kind() = function

  /// Returns the stops of this gradient.
  #let stops() = array

  /// Returns the mixing space of this gradient.
  #let space() = colorspace

  /// Returns the relative placement of this gradient.
  #let relative() = smart

  /// Returns the angle of this gradient.
  #let angle() = value

  /// Returns the center of this gradient.
  #let center() = value

  /// Returns the radius of this gradient.
  #let radius() = value

  /// Returns the focal-center of this gradient.
  #let focal-center() = value

  /// Returns the focal-radius of this gradient.
  #let focal-radius() = value

  /// Sample the gradient at a given position.
  #let sample(t) = color

  /// Samples the gradient at multiple positions at once and returns the results as an array.
  #let samples(..ts) = array

)
