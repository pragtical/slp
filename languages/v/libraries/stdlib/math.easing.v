// Use `import math.easing` for easing support. The module provides `in_back`, `in_bounce`, `in_circ` and `in_cubic`.
module easing

  // in_back returns the equivalent of https://easings.net/#easeInBack .
  pub fn in_back(x f64) f64

  // in_bounce returns the equivalent of https://easings.net/#easeInBounce .
  pub fn in_bounce(x f64) f64

  // in_circ returns the equivalent of https://easings.net/#easeInCirc .
  pub fn in_circ(x f64) f64

  // in_cubic returns the equivalent of https://easings.net/#easeInCubic .
  pub fn in_cubic(x f64) f64

  // in_elastic returns the equivalent of https://easings.net/#easeInElastic .
  pub fn in_elastic(x f64) f64

  // in_expo returns the equivalent of https://easings.net/#easeInExpo .
  pub fn in_expo(x f64) f64

  // in_out_back returns the equivalent of https://easings.net/#easeInOutBack .
  pub fn in_out_back(x f64) f64

  // in_out_bounce returns the equivalent of https://easings.net/#easeInOutBounce .
  pub fn in_out_bounce(x f64) f64

  // in_out_circ returns the equivalent of https://easings.net/#easeInOutCirc .
  pub fn in_out_circ(x f64) f64

  // in_out_cubic returns the equivalent of https://easings.net/#easeInOutCubic .
  pub fn in_out_cubic(x f64) f64

  // in_out_elastic returns the equivalent of https://easings.net/#easeInOutElastic .
  pub fn in_out_elastic(x f64) f64

  // in_out_expo returns the equivalent of https://easings.net/#easeInOutExpo .
  pub fn in_out_expo(x f64) f64

  // in_out_quad returns the equivalent of https://easings.net/#easeInOutQuad .
  pub fn in_out_quad(x f64) f64

  // in_out_quart returns the equivalent of https://easings.net/#easeInOutQuart .
  pub fn in_out_quart(x f64) f64

  // in_out_quint returns the equivalent of https://easings.net/#easeInOutQuint .
  pub fn in_out_quint(x f64) f64

  // in_out_sine returns the equivalent of https://easings.net/#easeInOutSine .
  pub fn in_out_sine(x f64) f64

  // in_quad returns the equivalent of https://easings.net/#easeInQuad .
  pub fn in_quad(x f64) f64

  // in_quart returns the equivalent of https://easings.net/#easeInQuart .
  pub fn in_quart(x f64) f64

  // in_quint returns the equivalent of https://easings.net/#easeInQuint .
  pub fn in_quint(x f64) f64

  // in_sine returns the equivalent of https://easings.net/#easeInSine .
  pub fn in_sine(x f64) f64

  // linear just returns the parameter x, without changes .
  pub fn linear(x f64) f64

  // out_back returns the equivalent of https://easings.net/#easeOutBack .
  pub fn out_back(x f64) f64

  // out_bounce returns the equivalent of https://easings.net/#easeOutBounce .
  pub fn out_bounce(x f64) f64

  // out_circ returns the equivalent of https://easings.net/#easeOutCirc .
  pub fn out_circ(x f64) f64

  // out_cubic returns the equivalent of https://easings.net/#easeOutCubic .
  pub fn out_cubic(x f64) f64

  // out_elastic returns the equivalent of https://easings.net/#easeOutElastic .
  pub fn out_elastic(x f64) f64

  // out_expo returns the equivalent of https://easings.net/#easeOutExpo .
  pub fn out_expo(x f64) f64

  // out_quad returns the equivalent of https://easings.net/#easeOutQuad .
  pub fn out_quad(x f64) f64

  // out_quart returns the equivalent of https://easings.net/#easeOutQuart .
  pub fn out_quart(x f64) f64

  // out_quint returns the equivalent of https://easings.net/#easeOutQuint .
  pub fn out_quint(x f64) f64

  // out_sine returns the equivalent of https://easings.net/#easeOutSine .
  pub fn out_sine(x f64) f64

  // EasingFN defines the common shape of an easing function, so that you can define your own, and pass them everywhere,
  // that expects easing.EasingFN . It is just a function that accepts a floating point number and returns one too.
  pub type EasingFN
