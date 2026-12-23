import "core:math/ease"

// Use `import "core:math/ease"` for ease support. The module provides `back_in`, `back_in_out`, `back_out` and `bounce_in`.
package ease

  // Modeled after the overshooting cubic y = x^3-x*sin(x*pi)
  back_in :: proc(p: $T) -> T where intrinsics.type_is_float(T)

  // Modeled after the piecewise overshooting cubic function: y = (1/2)*((2x)^3-(2x)*sin(2*x*pi)) ; [0, 0.5) y = (1/2)*(1-((1-x)^3-(1-x)*sin((1-x)*pi))+1) ; [0.5, 1]
  back_in_out :: proc(p: $T) -> T where intrinsics.type_is_float(T)

  // Modeled after overshooting cubic y = 1-((1-x)^3-(1-x)*sin((1-x)*pi))
  back_out :: proc(p: $T) -> T where intrinsics.type_is_float(T)
  // Bounce in for `math.ease`. Usage: `ease.bounce_in(p)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/ease/ease.odin#L322)
  bounce_in :: proc(p: $T) -> T where intrinsics.type_is_float(T)
  // Bounce in out for `math.ease`. When `p < 0.5`, returns `0.5 * bounce_in(p*2)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/ease/ease.odin#L346)
  bounce_in_out :: proc(p: $T) -> T where intrinsics.type_is_float(T)
  // Bounce out for `math.ease`. When `p < 4/11.0`, returns `(121 * p * p)/16.0`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/ease/ease.odin#L330)
  bounce_out :: proc(p: $T) -> T where intrinsics.type_is_float(T)

  // Modeled after shifted quadrant IV of unit circle
  circular_in :: proc(p: $T) -> T where intrinsics.type_is_float(T)

  // Inverse of circular_in x = sqrt(2y - y²)
  circular_in_inverse :: proc(p: $T) -> T where intrinsics.type_is_float(T)

  // Modeled after the piecewise circular function y = (1/2)(1 - sqrt(1 - 4x^2)) ; [0, 0.5) y = (1/2)(sqrt(-(2x - 3)*(2x - 1)) + 1) ; [0.5, 1]
  circular_in_out :: proc(p: $T) -> T where intrinsics.type_is_float(T)

  // Inverse of circular_in_out x = sqrt(1 - (1-2y)²) / 2 ; [0, 0.5) x = 1 - sqrt(1 - (2y-1)²) / 2 ; [0.5, 1]
  circular_in_out_inverse :: proc(p: $T) -> T where intrinsics.type_is_float(T)

  // Modeled after shifted quadrant II of unit circle
  circular_out :: proc(p: $T) -> T where intrinsics.type_is_float(T)

  // Inverse of circular_out x = 1 - sqrt(1 - y²)
  circular_out_inverse :: proc(p: $T) -> T where intrinsics.type_is_float(T)

  // Modeled after the cubic y = x^3
  cubic_in :: proc(p: $T) -> T where intrinsics.type_is_float(T)

  // Inverse of cubic_in x = y^(1/3)
  cubic_in_inverse :: proc(p: $T) -> T where intrinsics.type_is_float(T)

  // Modeled after the piecewise cubic y = (1/2)((2x)^3) ; [0, 0.5) y = (1/2)((2x-2)^3 + 2) ; [0.5, 1]
  cubic_in_out :: proc(p: $T) -> T where intrinsics.type_is_float(T)

  // Inverse of cubic_in_out x = (y/4)^(1/3) ; [0, 0.5) x = ((y-1)*2)^(1/3)/2 + 1 ; [0.5, 1]
  cubic_in_out_inverse :: proc(p: $T) -> T where intrinsics.type_is_float(T)

  // Modeled after the cubic y = (x - 1)^3 + 1
  cubic_out :: proc(p: $T) -> T where intrinsics.type_is_float(T)

  // Inverse of cubic_out x = (y - 1)^(1/3) + 1
  cubic_out_inverse :: proc(p: $T) -> T where intrinsics.type_is_float(T)
  // Ease for `math.ease`. Usage: `ease.ease(type, p)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/ease/ease.odin#L404)
  ease :: proc(type: Ease, p: $T) -> T where intrinsics.type_is_float(T)
  // Ease inverse for `math.ease`. Usage: `ease.ease_inverse(type, p)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/math/ease/ease_inverse.odin#L278)
  ease_inverse :: proc(type: Ease, p: $T) -> T where intrinsics.type_is_float(T)

  // Modeled after the damped sine wave y = sin(13pi/2*x)*pow(2, 10 * (x - 1))
  elastic_in :: proc(p: $T) -> T where intrinsics.type_is_float(T)

  // Modeled after the piecewise exponentially-damped sine wave: y = (1/2)*sin(13pi/2*(2*x))*pow(2, 10 * ((2*x) - 1)) ; [0,0.5) y = (1/2)*(sin(-13pi/2*((2x-1)+1))*pow(2,-10(2*x-1)) + 2) ; [0.5, 1]
  elastic_in_out :: proc(p: $T) -> T where intrinsics.type_is_float(T)

  // Modeled after the damped sine wave y = sin(-13pi/2*(x + 1))*pow(2, -10x) + 1
  elastic_out :: proc(p: $T) -> T where intrinsics.type_is_float(T)

  // Modeled after the exponential function y = 2^(10(x - 1))
  exponential_in :: proc(p: $T) -> T where intrinsics.type_is_float(T)

  // Inverse of exponential_in x = log₂(y) / 10 + 1
  exponential_in_inverse :: proc(p: $T) -> T where intrinsics.type_is_float(T)

  // Modeled after the piecewise exponential y = (1/2)2^(10(2x - 1)) ; [0,0.5) y = -(1/2)*2^(-10(2x - 1))) + 1 ; [0.5,1]
  exponential_in_out :: proc(p: $T) -> T where intrinsics.type_is_float(T)

  // Inverse of exponential_in_out x = (log₂(2y) + 10) / 20 ; [0, 0.5) x = (10 - log₂(2(1-y))) / 20 ; [0.5, 1]
  exponential_in_out_inverse :: proc(p: $T) -> T where intrinsics.type_is_float(T)

  // Modeled after the exponential function y = -2^(-10x) + 1
  exponential_out :: proc(p: $T) -> T where intrinsics.type_is_float(T)

  // Inverse of exponential_out x = -log₂(1 - y) / 10
  exponential_out_inverse :: proc(p: $T) -> T where intrinsics.type_is_float(T)

  // clear map content, stops all animations
  flux_clear :: proc(flux: ^Flux_Map($T))

  // delete map content
  flux_destroy :: proc(flux: Flux_Map($T), loc := #caller_location)

  // init flux map to a float type and a wanted cap
  flux_init :: proc($T: typeid, value_capacity := 8, allocator := context.allocator, loc := #caller_location) -> Flux_Map(T) where intrinsics.type_is_float(T)

  // stop a specific key inside the map returns true when it successfully removed the key
  flux_stop :: proc(flux: ^Flux_Map($T), key: ^T) -> bool where intrinsics.type_is_float(T)

  // init internal properties
  flux_tween_init :: proc(tween: ^Flux_Tween($T), duration: time.Duration)

  // returns the amount of time left for the tween animation, if the key exists in the map returns 0 if the tween doesn't exist on the map
  flux_tween_time_left :: proc(flux: Flux_Map($T), key: ^T) -> f64

  // update all tweens, wait for their delay if one exists calls callbacks in all stages, when they're filled deletes tween from the map after completion
  flux_update :: proc(flux: ^Flux_Map($T), dt: f64)

  // Modeled after the parabola y = x^2
  quadratic_in :: proc(p: $T) -> T where intrinsics.type_is_float(T)

  // Inverse of quadratic_in x = sqrt(y)
  quadratic_in_inverse :: proc(p: $T) -> T where intrinsics.type_is_float(T)

  // Modeled after the piecewise quadratic y = (1/2)((2x)^2) ; [0, 0.5) y = -(1/2)((2x-1)*(2x-3) - 1) ; [0.5, 1]
  quadratic_in_out :: proc(p: $T) -> T where intrinsics.type_is_float(T)

  // Inverse of quadratic_in_out x = sqrt(y/2) ; [0, 0.5) x = 1 - sqrt((1-y)/2) ; [0.5, 1]
  quadratic_in_out_inverse :: proc(p: $T) -> T where intrinsics.type_is_float(T)

  // Modeled after the parabola y = -x^2 + 2x
  quadratic_out :: proc(p: $T) -> T where intrinsics.type_is_float(T)

  // Inverse of quadratic_out x = 1 - sqrt(1 - y)
  quadratic_out_inverse :: proc(p: $T) -> T where intrinsics.type_is_float(T)

  // Modeled after the quartic x^4
  quartic_in :: proc(p: $T) -> T where intrinsics.type_is_float(T)

  // Inverse of quartic_in x = y^(1/4)
  quartic_in_inverse :: proc(p: $T) -> T where intrinsics.type_is_float(T)

  // Modeled after the piecewise quartic y = (1/2)((2x)^4) ; [0, 0.5) y = -(1/2)((2x-2)^4 - 2) ; [0.5, 1]
  quartic_in_out :: proc(p: $T) -> T where intrinsics.type_is_float(T)

  // Inverse of quartic_in_out x = (y/8)^(1/4) ; [0, 0.5) x = 1 - ((1-y)/8)^(1/4) ; [0.5, 1]
  quartic_in_out_inverse :: proc(p: $T) -> T where intrinsics.type_is_float(T)

  // Modeled after the quartic y = 1 - (x - 1)^4
  quartic_out :: proc(p: $T) -> T where intrinsics.type_is_float(T)

  // Inverse of quartic_out x = 1 - (1 - y)^(1/4)
  quartic_out_inverse :: proc(p: $T) -> T where intrinsics.type_is_float(T)

  // Modeled after the quintic y = x^5
  quintic_in :: proc(p: $T) -> T where intrinsics.type_is_float(T)

  // Inverse of quintic_in x = y^(1/5)
  quintic_in_inverse :: proc(p: $T) -> T where intrinsics.type_is_float(T)

  // Modeled after the piecewise quintic y = (1/2)((2x)^5) ; [0, 0.5) y = (1/2)((2x-2)^5 + 2) ; [0.5, 1]
  quintic_in_out :: proc(p: $T) -> T where intrinsics.type_is_float(T)

  // Inverse of quintic_in_out x = (y/16)^(1/5) ; [0, 0.5) x = ((y-1)*2)^(1/5)/2 + 1 ; [0.5, 1]
  quintic_in_out_inverse :: proc(p: $T) -> T where intrinsics.type_is_float(T)

  // Modeled after the quintic y = (x - 1)^5 + 1
  quintic_out :: proc(p: $T) -> T where intrinsics.type_is_float(T)

  // Inverse of quintic_out x = (y - 1)^(1/5) + 1
  quintic_out_inverse :: proc(p: $T) -> T where intrinsics.type_is_float(T)

  // Modeled after quarter-cycle of sine wave
  sine_in :: proc(p: $T) -> T where intrinsics.type_is_float(T)

  // Inverse of sine_in x = asin(y - 1) * 2/π + 1
  sine_in_inverse :: proc(p: $T) -> T where intrinsics.type_is_float(T)

  // Modeled after half sine wave
  sine_in_out :: proc(p: $T) -> T where intrinsics.type_is_float(T)

  // Inverse of sine_in_out x = acos(1 - 2y) / π
  sine_in_out_inverse :: proc(p: $T) -> T where intrinsics.type_is_float(T)

  // Modeled after quarter-cycle of sine wave (different phase)
  sine_out :: proc(p: $T) -> T where intrinsics.type_is_float(T)

  // Inverse of sine_out x = asin(y) * 2/π
  sine_out_inverse :: proc(p: $T) -> T where intrinsics.type_is_float(T)
