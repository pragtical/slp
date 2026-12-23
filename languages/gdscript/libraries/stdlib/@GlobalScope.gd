## Returns the absolute value of a `Variant` parameter `x` (i.e. non-negative value). Supported types: `int`, `float`, `Vector2`, `Vector2i`, `Vector3`, `Vector3i`, `Vector4`, `Vector4i`.
func abs(x: Variant) -> Variant: pass

## Returns the absolute value of float parameter `x` (i.e. positive value).
func absf(x: float) -> float: pass

## Returns the absolute value of int parameter `x` (i.e. positive value).
func absi(x: int) -> int: pass

## Returns the arc cosine of `x` in radians. Use to get the angle of cosine `x`. `x` will be clamped between `-1.0` and `1.0` (inclusive), in order to prevent `acos` from returning [constant @GDScript.NAN].
func acos(x: float) -> float: pass

## Returns the hyperbolic arc (also called inverse) cosine of `x`, returning a value in radians. Use it to get the angle from an angle's cosine in hyperbolic space if `x` is larger or equal to 1. For values of `x` lower than 1, it will return 0, in order to prevent `acosh` from returning [constant @GDScript.NAN].
func acosh(x: float) -> float: pass

## Returns the difference between the two angles (in radians), in the range of `[-PI, +PI]`. When `from` and `to` are opposite, returns `-PI` if `from` is smaller than `to`, or `PI` otherwise.
func angle_difference(from: float, to: float) -> float: pass

## Returns the arc sine of `x` in radians. Use to get the angle of sine `x`. `x` will be clamped between `-1.0` and `1.0` (inclusive), in order to prevent `asin` from returning [constant @GDScript.NAN].
func asin(x: float) -> float: pass

## Returns the hyperbolic arc (also called inverse) sine of `x`, returning a value in radians. Use it to get the angle from an angle's sine in hyperbolic space.
func asinh(x: float) -> float: pass

## Returns the arc tangent of `x` in radians. Use it to get the angle from an angle's tangent in trigonometry.
func atan(x: float) -> float: pass

## Returns the arc tangent of `y/x` in radians. Use to get the angle of tangent `y/x`. To compute the value, the method takes into account the sign of both arguments in order to determine the quadrant.
func atan2(y: float, x: float) -> float: pass

## Returns the hyperbolic arc (also called inverse) tangent of `x`, returning a value in radians. Use it to get the angle from an angle's tangent in hyperbolic space if `x` is between -1 and 1 (non-inclusive).
func atanh(x: float) -> float: pass

## Returns the derivative at the given `t` on a one-dimensional [url=https://en.wikipedia.org/wiki/B%C3%A9zier_curve]Bézier curve[/url] defined by the given `control_1`, `control_2`, and `end` points.
func bezier_derivative(start: float, control_1: float, control_2: float, end: float, t: float) -> float: pass

## Returns the point at the given `t` on a one-dimensional [url=https://en.wikipedia.org/wiki/B%C3%A9zier_curve]Bézier curve[/url] defined by the given `control_1`, `control_2`, and `end` points.
func bezier_interpolate(start: float, control_1: float, control_2: float, end: float, t: float) -> float: pass

## Decodes a byte array back to a `Variant` value, without decoding objects.
func bytes_to_var(bytes: PackedByteArray) -> Variant: pass

## Decodes a byte array back to a `Variant` value. Decoding objects is allowed.
func bytes_to_var_with_objects(bytes: PackedByteArray) -> Variant: pass

## Rounds `x` upward (towards positive infinity), returning the smallest whole number that is not less than `x`. Supported types: `int`, `float`, `Vector2`, `Vector2i`, `Vector3`, `Vector3i`, `Vector4`, `Vector4i`.
func ceil(x: Variant) -> Variant: pass

## Rounds `x` upward (towards positive infinity), returning the smallest whole number that is not less than `x`.
func ceilf(x: float) -> float: pass

## Rounds `x` upward (towards positive infinity), returning the smallest whole number that is not less than `x`.
func ceili(x: float) -> int: pass

## Clamps the `value`, returning a `Variant` not less than `min` and not more than `max`. Any values that can be compared with the less than and greater than operators will work.
func clamp(value: Variant, min: Variant, max: Variant) -> Variant: pass

## Clamps the `value`, returning a `float` not less than `min` and not more than `max`.
func clampf(value: float, min: float, max: float) -> float: pass

## Clamps the `value`, returning an `int` not less than `min` and not more than `max`.
func clampi(value: int, min: int, max: int) -> int: pass

## Returns the cosine of angle `angle_rad` in radians.
func cos(angle_rad: float) -> float: pass

## Returns the hyperbolic cosine of `x` in radians.
func cosh(x: float) -> float: pass

## Cubic interpolates between two values by the factor defined in `weight` with `pre` and `post` values.
func cubic_interpolate(from: float, to: float, pre: float, post: float, weight: float) -> float: pass

## Cubic interpolates between two rotation values with shortest path by the factor defined in `weight` with `pre` and `post` values. See also `lerp_angle`.
func cubic_interpolate_angle(from: float, to: float, pre: float, post: float, weight: float) -> float: pass

## Cubic interpolates between two rotation values with shortest path by the factor defined in `weight` with `pre` and `post` values. See also `lerp_angle`.
func cubic_interpolate_angle_in_time(from: float, to: float, pre: float, post: float, weight: float, to_t: float, pre_t: float, post_t: float) -> float: pass

## Cubic interpolates between two values by the factor defined in `weight` with `pre` and `post` values.
func cubic_interpolate_in_time(from: float, to: float, pre: float, post: float, weight: float, to_t: float, pre_t: float, post_t: float) -> float: pass

## Converts from decibels to linear energy (audio).
func db_to_linear(db: float) -> float: pass

## Converts an angle expressed in degrees to radians.
func deg_to_rad(deg: float) -> float: pass

## Returns an "eased" value of `x` based on an easing function defined with `curve`. This easing function is based on an exponent. The `curve` can be any floating-point number, with specific values leading to the following behaviors:
func ease(x: float, curve: float) -> float: pass

## Returns a human-readable name for the given `Error` code.
func error_string(error: int) -> String: pass

## The natural exponential function. It raises the mathematical constant e to the power of `x` and returns it.
func exp(x: float) -> float: pass

## Rounds `x` downward (towards negative infinity), returning the largest whole number that is not more than `x`. Supported types: `int`, `float`, `Vector2`, `Vector2i`, `Vector3`, `Vector3i`, `Vector4`, `Vector4i`.
func floor(x: Variant) -> Variant: pass

## Rounds `x` downward (towards negative infinity), returning the largest whole number that is not more than `x`.
func floorf(x: float) -> float: pass

## Rounds `x` downward (towards negative infinity), returning the largest whole number that is not more than `x`.
func floori(x: float) -> int: pass

## Returns the floating-point remainder of `x` divided by `y`, keeping the sign of `x`.
func fmod(x: float, y: float) -> float: pass

## Returns the floating-point modulus of `x` divided by `y`, wrapping equally in positive and negative.
func fposmod(x: float, y: float) -> float: pass

## Returns the integer hash of the passed `variable`.
func hash(variable: Variant) -> int: pass

## Returns the `Object` that corresponds to `instance_id`. All Objects have a unique instance ID. See also `Object.get_instance_id`.
func instance_from_id(instance_id: int) -> Object: pass

## Returns an interpolation or extrapolation factor considering the range specified in `from` and `to`, and the interpolated value specified in `weight`. The returned value will be between `0.0` and `1.0` if `weight` is between `from` and `to` (inclusive). If `weight` is located outside this range, then an extrapolation factor will be returned (return value lower than `0.0` or greater than `1.0`). Use `clamp` on the result of `inverse_lerp` if this is not desired.
func inverse_lerp(from: float, to: float, weight: float) -> float: pass

## Returns `true` if `a` and `b` are approximately equal to each other.
func is_equal_approx(a: float, b: float) -> bool: pass

## Returns whether `x` is a finite value, i.e. it is not [constant @GDScript.NAN], positive infinity, or negative infinity. See also `is_inf` and `is_nan`.
func is_finite(x: float) -> bool: pass

## Returns `true` if `x` is either positive infinity or negative infinity. See also `is_finite` and `is_nan`.
func is_inf(x: float) -> bool: pass

## Returns `true` if the Object that corresponds to `id` is a valid object (e.g. has not been deleted from memory). All Objects have a unique instance ID.
func is_instance_id_valid(id: int) -> bool: pass

## Returns `true` if `instance` is a valid Object (e.g. has not been deleted from memory).
func is_instance_valid(instance: Variant) -> bool: pass

## Returns `true` if `x` is a NaN ("Not a Number" or invalid) value. This method is needed as [constant @GDScript.NAN] is not equal to itself, which means `x == NAN` can't be used to check whether a value is a NaN.
func is_nan(x: float) -> bool: pass

## Returns `true`, for value types, if `a` and `b` share the same value. Returns `true`, for reference types, if the references of `a` and `b` are the same.
func is_same(a: Variant, b: Variant) -> bool: pass

## Returns `true` if `x` is zero or almost zero. The comparison is done using a tolerance calculation with a small internal epsilon.
func is_zero_approx(x: float) -> bool: pass

## Linearly interpolates between two values by the factor defined in `weight`. To perform interpolation, `weight` should be between `0.0` and `1.0` (inclusive). However, values outside this range are allowed and can be used to perform extrapolation. If this is not desired, use `clampf` to limit `weight`.
func lerp(from: Variant, to: Variant, weight: Variant) -> Variant: pass

## Linearly interpolates between two angles (in radians) by a `weight` value between 0.0 and 1.0.
func lerp_angle(from: float, to: float, weight: float) -> float: pass

## Linearly interpolates between two values by the factor defined in `weight`. To perform interpolation, `weight` should be between `0.0` and `1.0` (inclusive). However, values outside this range are allowed and can be used to perform extrapolation. If this is not desired, use `clampf` on the result of this function.
func lerpf(from: float, to: float, weight: float) -> float: pass

## Converts from linear energy to decibels (audio). Since volume is not normally linear, this can be used to implement volume sliders that behave as expected.
func linear_to_db(lin: float) -> float: pass

## Returns the [url=https://en.wikipedia.org/wiki/Natural_logarithm]natural logarithm[/url] of `x` (base [url=https://en.wikipedia.org/wiki/E_(mathematical_constant)]e[/url], with e being approximately 2.71828). This is the amount of time needed to reach a certain level of continuous growth.
func log(x: float) -> float: pass

## Returns the maximum of the given numeric values. This function can take any number of arguments.
func max(...) -> Variant: pass

## Returns the maximum of two `float` values.
func maxf(a: float, b: float) -> float: pass

## Returns the maximum of two `int` values.
func maxi(a: int, b: int) -> int: pass

## Returns the minimum of the given numeric values. This function can take any number of arguments.
func min(...) -> Variant: pass

## Returns the minimum of two `float` values.
func minf(a: float, b: float) -> float: pass

## Returns the minimum of two `int` values.
func mini(a: int, b: int) -> int: pass

## Moves `from` toward `to` by the `delta` amount. Will not go past `to`.
func move_toward(from: float, to: float, delta: float) -> float: pass

## Returns the smallest integer power of 2 that is greater than or equal to `value`.
func nearest_po2(value: int) -> int: pass

## Wraps `value` between `0` and the `length`. If the limit is reached, the next value the function returns is decreased to the `0` side or increased to the `length` side (like a triangle wave). If `length` is less than zero, it becomes positive.
func pingpong(value: float, length: float) -> float: pass

## Returns the integer modulus of `x` divided by `y` that wraps equally in positive and negative.
func posmod(x: int, y: int) -> int: pass

## Returns the result of `base` raised to the power of `exp`.
func pow(base: float, exp: float) -> float: pass

## Converts one or more arguments of any type to string in the best way possible and prints them to the console.
func print(...) -> void: pass

## Converts one or more arguments of any type to string in the best way possible and prints them to the console.
func print_rich(...) -> void: pass

## If verbose mode is enabled (`OS.is_stdout_verbose` returning `true`), converts one or more arguments of any type to string in the best way possible and prints them to the console.
func print_verbose(...) -> void: pass

## Prints one or more arguments to strings in the best way possible to standard error line.
func printerr(...) -> void: pass

## Prints one or more arguments to strings in the best way possible to the OS terminal. Unlike `print`, no newline is automatically added at the end.
func printraw(...) -> void: pass

## Prints one or more arguments to the console with a space between each argument.
func prints(...) -> void: pass

## Prints one or more arguments to the console with a tab between each argument.
func printt(...) -> void: pass

## Pushes an error message to Godot's built-in debugger and to the OS terminal.
func push_error(...) -> void: pass

## Pushes a warning message to Godot's built-in debugger and to the OS terminal.
func push_warning(...) -> void: pass

## Converts an angle expressed in radians to degrees.
func rad_to_deg(rad: float) -> float: pass

## Given a `seed`, returns a `PackedInt64Array` of size `2`, where its first element is the randomized `int` value, and the second element is the same as `seed`. Passing the same `seed` consistently returns the same array.
func rand_from_seed(seed: int) -> PackedInt64Array: pass

## Returns a random floating-point value between `0.0` and `1.0` (inclusive).
func randf() -> float: pass

## Returns a random floating-point value between `from` and `to` (inclusive).
func randf_range(from: float, to: float) -> float: pass

## Returns a [url=https://en.wikipedia.org/wiki/Normal_distribution]normally-distributed[/url], pseudo-random floating-point value from the specified `mean` and a standard `deviation`. This is also known as a Gaussian distribution.
func randfn(mean: float, deviation: float) -> float: pass

## Returns a random unsigned 32-bit integer. Use remainder to obtain a random value in the interval `[0, N - 1]` (where N is smaller than 2^32).
func randi() -> int: pass

## Returns a random signed 32-bit integer between `from` and `to` (inclusive). If `to` is lesser than `from`, they are swapped.
func randi_range(from: int, to: int) -> int: pass

## Randomizes the seed (or the internal state) of the random number generator. The current implementation uses a number based on the device's time.
func randomize() -> void: pass

## Maps a `value` from range `[istart, istop]` to `[ostart, ostop]`. See also `lerp` and `inverse_lerp`. If `value` is outside `[istart, istop]`, then the resulting value will also be outside `[ostart, ostop]`. If this is not desired, use `clamp` on the result of this function.
func remap(value: float, istart: float, istop: float, ostart: float, ostop: float) -> float: pass

## Allocates a unique ID which can be used by the implementation to construct an RID. This is used mainly from native extensions to implement servers.
func rid_allocate_id() -> int: pass

## Creates an RID from a `base`. This is used mainly from native extensions to build servers.
func rid_from_int64(base: int) -> RID: pass

## Rotates `from` toward `to` by the `delta` amount. Will not go past `to`.
func rotate_toward(from: float, to: float, delta: float) -> float: pass

## Rounds `x` to the nearest whole number, with halfway cases rounded away from 0. Supported types: `int`, `float`, `Vector2`, `Vector2i`, `Vector3`, `Vector3i`, `Vector4`, `Vector4i`.
func round(x: Variant) -> Variant: pass

## Rounds `x` to the nearest whole number, with halfway cases rounded away from 0.
func roundf(x: float) -> float: pass

## Rounds `x` to the nearest whole number, with halfway cases rounded away from 0.
func roundi(x: float) -> int: pass

## Sets the seed for the random number generator to `base`. Setting the seed manually can ensure consistent, repeatable results for most random functions.
func seed(base: int) -> void: pass

## Returns the same type of `Variant` as `x`, with `-1` for negative values, `1` for positive values, and `0` for zeros. For `nan` values it returns 0.
func sign(x: Variant) -> Variant: pass

## Returns `-1.0` if `x` is negative, `1.0` if `x` is positive, and `0.0` if `x` is zero. For `nan` values of `x` it returns 0.0.
func signf(x: float) -> float: pass

## Returns `-1` if `x` is negative, `1` if `x` is positive, and `0` if `x` is zero.
func signi(x: int) -> int: pass

## Returns the sine of angle `angle_rad` in radians.
func sin(angle_rad: float) -> float: pass

## Returns the hyperbolic sine of `x`.
func sinh(x: float) -> float: pass

## Returns a smooth cubic Hermite interpolation between `0` and `1`.
func smoothstep(from: float, to: float, x: float) -> float: pass

## Returns the multiple of `step` that is the closest to `x`. This can also be used to round a floating-point number to an arbitrary number of decimals.
func snapped(x: Variant, step: Variant) -> Variant: pass

## Returns the multiple of `step` that is the closest to `x`. This can also be used to round a floating-point number to an arbitrary number of decimals.
func snappedf(x: float, step: float) -> float: pass

## Returns the multiple of `step` that is the closest to `x`.
func snappedi(x: float, step: int) -> int: pass

## Returns the square root of `x`, where `x` is a non-negative number.
func sqrt(x: float) -> float: pass

## Returns the position of the first non-zero digit, after the decimal point. Note that the maximum return value is 10, which is a design decision in the implementation.
func step_decimals(x: float) -> int: pass

## Converts one or more arguments of any `Variant` type to a `String` in the best way possible.
func str(...) -> String: pass

## Converts a formatted `string` that was returned by `var_to_str` to the original `Variant`.
func str_to_var(string: String) -> Variant: pass

## Returns the tangent of angle `angle_rad` in radians.
func tan(angle_rad: float) -> float: pass

## Returns the hyperbolic tangent of `x`.
func tanh(x: float) -> float: pass

## Converts the given `variant` to the given `type`, using the `Variant.Type` values. This method is generous with how it handles types, it can automatically convert between array types, convert numeric `String`s to `int`, and converting most things to `String`.
func type_convert(variant: Variant, type: int) -> Variant: pass

## Returns a human-readable name of the given `type`, using the `Variant.Type` values.
func type_string(type: int) -> String: pass

## Returns the internal type of the given `variable`, using the `Variant.Type` values.
func typeof(variable: Variant) -> int: pass

## Encodes a `Variant` value to a byte array, without encoding objects. Deserialization can be done with `bytes_to_var`.
func var_to_bytes(variable: Variant) -> PackedByteArray: pass

## Encodes a `Variant` value to a byte array. Encoding objects is allowed (and can potentially include executable code). Deserialization can be done with `bytes_to_var_with_objects`.
func var_to_bytes_with_objects(variable: Variant) -> PackedByteArray: pass

## Converts a `Variant` `variable` to a formatted `String` that can then be parsed using `str_to_var`.
func var_to_str(variable: Variant) -> String: pass

## Returns a `WeakRef` instance holding a weak reference to `obj`. Returns an empty `WeakRef` instance if `obj` is `null`. Prints an error and returns `null` if `obj` is neither `Object`-derived nor `null`.
func weakref(obj: Variant) -> Variant: pass

## Wraps the `Variant` `value` between `min` and `max`. `min` is inclusive while `max` is exclusive. This can be used for creating loop-like behavior or infinite surfaces.
func wrap(value: Variant, min: Variant, max: Variant) -> Variant: pass

## Wraps the float `value` between `min` and `max`. `min` is inclusive while `max` is exclusive. This can be used for creating loop-like behavior or infinite surfaces.
func wrapf(value: float, min: float, max: float) -> float: pass

## Wraps the integer `value` between `min` and `max`. `min` is inclusive while `max` is exclusive. This can be used for creating loop-like behavior or infinite surfaces.
func wrapi(value: int, min: int, max: int) -> int: pass

## The `AccessibilityServer` singleton.
var AccessibilityServer: AccessibilityServer

## The `AudioServer` singleton.
var AudioServer: AudioServer

## The `CameraServer` singleton.
var CameraServer: CameraServer

## The `ClassDB` singleton.
var ClassDB: ClassDB

## The `DisplayServer` singleton.
var DisplayServer: DisplayServer

## The `EditorInterface` singleton.
var EditorInterface: EditorInterface

## The `Engine` singleton.
var Engine: Engine

## The `EngineDebugger` singleton.
var EngineDebugger: EngineDebugger

## The `GDExtensionManager` singleton.
var GDExtensionManager: GDExtensionManager

## The `GDScriptLanguageProtocol` singleton.
var GDScriptLanguageProtocol: GDScriptLanguageProtocol

## The `Geometry2D` singleton.
var Geometry2D: Geometry2D

## The `Geometry3D` singleton.
var Geometry3D: Geometry3D

## The `IP` singleton.
var IP: IP

## The `Input` singleton.
var Input: Input

## The `InputMap` singleton.
var InputMap: InputMap

## The `JavaClassWrapper` singleton.
var JavaClassWrapper: JavaClassWrapper

## The `JavaScriptBridge` singleton.
var JavaScriptBridge: JavaScriptBridge

## The `Marshalls` singleton.
var Marshalls: Marshalls

## The `NativeMenu` singleton.
var NativeMenu: NativeMenu

## The `NavigationMeshGenerator` singleton.
var NavigationMeshGenerator: NavigationMeshGenerator

## The `NavigationServer2D` singleton.
var NavigationServer2D: NavigationServer2D

## The `NavigationServer2DManager` singleton.
var NavigationServer2DManager: NavigationServer2DManager

## The `NavigationServer3D` singleton.
var NavigationServer3D: NavigationServer3D

## The `NavigationServer3DManager` singleton.
var NavigationServer3DManager: NavigationServer3DManager

## The `OS` singleton.
var OS: OS

## The `Performance` singleton.
var Performance: Performance

## The `PhysicsServer2D` singleton.
var PhysicsServer2D: PhysicsServer2D

## The `PhysicsServer2DManager` singleton.
var PhysicsServer2DManager: PhysicsServer2DManager

## The `PhysicsServer3D` singleton.
var PhysicsServer3D: PhysicsServer3D

## The `PhysicsServer3DManager` singleton.
var PhysicsServer3DManager: PhysicsServer3DManager

## The `ProjectSettings` singleton.
var ProjectSettings: ProjectSettings

## The `RenderingServer` singleton.
var RenderingServer: RenderingServer

## The `ResourceLoader` singleton.
var ResourceLoader: ResourceLoader

## The `ResourceSaver` singleton.
var ResourceSaver: ResourceSaver

## The `ResourceUID` singleton.
var ResourceUID: ResourceUID

## The `TextServerManager` singleton.
var TextServerManager: TextServerManager

## The `TextureStreaming` singleton.
var TextureStreaming: TextureStreaming

## The `ThemeDB` singleton.
var ThemeDB: ThemeDB

## The `Time` singleton.
var Time: Time

## The `TranslationServer` singleton.
var TranslationServer: TranslationServer

## The `WorkerThreadPool` singleton.
var WorkerThreadPool: WorkerThreadPool

## The `XRServer` singleton.
var XRServer: XRServer

## Left side, usually used for `Control` or `StyleBox`-derived classes.
const SIDE_LEFT = 0

## Top side, usually used for `Control` or `StyleBox`-derived classes.
const SIDE_TOP = 1

## Right side, usually used for `Control` or `StyleBox`-derived classes.
const SIDE_RIGHT = 2

## Bottom side, usually used for `Control` or `StyleBox`-derived classes.
const SIDE_BOTTOM = 3

## Top-left corner.
const CORNER_TOP_LEFT = 0

## Top-right corner.
const CORNER_TOP_RIGHT = 1

## Bottom-right corner.
const CORNER_BOTTOM_RIGHT = 2

## Bottom-left corner.
const CORNER_BOTTOM_LEFT = 3

## General vertical alignment, usually used for `Separator`, `ScrollBar`, `Slider`, etc.
const VERTICAL = 1

## General horizontal alignment, usually used for `Separator`, `ScrollBar`, `Slider`, etc.
const HORIZONTAL = 0

## Clockwise rotation. Used by some methods (e.g. `Image.rotate_90`).
const CLOCKWISE = 0

## Counter-clockwise rotation. Used by some methods (e.g. `Image.rotate_90`).
const COUNTERCLOCKWISE = 1

## Horizontal left alignment, usually for text-derived classes.
const HORIZONTAL_ALIGNMENT_LEFT = 0

## Horizontal center alignment, usually for text-derived classes.
const HORIZONTAL_ALIGNMENT_CENTER = 1

## Horizontal right alignment, usually for text-derived classes.
const HORIZONTAL_ALIGNMENT_RIGHT = 2

## Expand row to fit width, usually for text-derived classes.
const HORIZONTAL_ALIGNMENT_FILL = 3

## Vertical top alignment, usually for text-derived classes.
const VERTICAL_ALIGNMENT_TOP = 0

## Vertical center alignment, usually for text-derived classes.
const VERTICAL_ALIGNMENT_CENTER = 1

## Vertical bottom alignment, usually for text-derived classes.
const VERTICAL_ALIGNMENT_BOTTOM = 2

## Expand rows to fit height, usually for text-derived classes.
const VERTICAL_ALIGNMENT_FILL = 3

## Aligns the top of the inline object (e.g. image, table) to the position of the text specified by `INLINE_ALIGNMENT_TO_*` constant.
const INLINE_ALIGNMENT_TOP_TO = 0

## Aligns the center of the inline object (e.g. image, table) to the position of the text specified by `INLINE_ALIGNMENT_TO_*` constant.
const INLINE_ALIGNMENT_CENTER_TO = 1

## Aligns the baseline (user defined) of the inline object (e.g. image, table) to the position of the text specified by `INLINE_ALIGNMENT_TO_*` constant.
const INLINE_ALIGNMENT_BASELINE_TO = 3

## Aligns the bottom of the inline object (e.g. image, table) to the position of the text specified by `INLINE_ALIGNMENT_TO_*` constant.
const INLINE_ALIGNMENT_BOTTOM_TO = 2

## Aligns the position of the inline object (e.g. image, table) specified by `INLINE_ALIGNMENT_*_TO` constant to the top of the text.
const INLINE_ALIGNMENT_TO_TOP = 0

## Aligns the position of the inline object (e.g. image, table) specified by `INLINE_ALIGNMENT_*_TO` constant to the center of the text.
const INLINE_ALIGNMENT_TO_CENTER = 4

## Aligns the position of the inline object (e.g. image, table) specified by `INLINE_ALIGNMENT_*_TO` constant to the baseline of the text.
const INLINE_ALIGNMENT_TO_BASELINE = 8

## Aligns inline object (e.g. image, table) to the bottom of the text.
const INLINE_ALIGNMENT_TO_BOTTOM = 12

## Aligns top of the inline object (e.g. image, table) to the top of the text. Equivalent to `INLINE_ALIGNMENT_TOP_TO | INLINE_ALIGNMENT_TO_TOP`.
const INLINE_ALIGNMENT_TOP = 0

## Aligns center of the inline object (e.g. image, table) to the center of the text. Equivalent to `INLINE_ALIGNMENT_CENTER_TO | INLINE_ALIGNMENT_TO_CENTER`.
const INLINE_ALIGNMENT_CENTER = 5

## Aligns bottom of the inline object (e.g. image, table) to the bottom of the text. Equivalent to `INLINE_ALIGNMENT_BOTTOM_TO | INLINE_ALIGNMENT_TO_BOTTOM`.
const INLINE_ALIGNMENT_BOTTOM = 14

## A bit mask for `INLINE_ALIGNMENT_*_TO` alignment constants.
const INLINE_ALIGNMENT_IMAGE_MASK = 3

## A bit mask for `INLINE_ALIGNMENT_TO_*` alignment constants.
const INLINE_ALIGNMENT_TEXT_MASK = 12

## Specifies that Euler angles should be in intrinsic XYZ order. When composing, the rotations happen around the local X, Y, and Z axes, in that order. When decomposing, the order is reversed, first Z, then Y, and X last.
const EULER_ORDER_XYZ = 0

## Specifies that Euler angles should be in intrinsic XZY order. When composing, the rotations happen around the local X, Z, and Y axes, in that order. When decomposing, the order is reversed, first Y, then Z, and X last.
const EULER_ORDER_XZY = 1

## Specifies that Euler angles should be in intrinsic YXZ order. When composing, the rotations happen around the local Y, X, and Z axes, in that order. When decomposing, the order is reversed, first Z, then X, and Y last.
const EULER_ORDER_YXZ = 2

## Specifies that Euler angles should be in intrinsic YZX order. When composing, the rotations happen around the local Y, Z, and X axes, in that order. When decomposing, the order is reversed, first X, then Z, and Y last.
const EULER_ORDER_YZX = 3

## Specifies that Euler angles should be in intrinsic ZXY order. When composing, the rotations happen around the local Z, X, and Y axes, in that order. When decomposing, the order is reversed, first Y, then X, and Z last.
const EULER_ORDER_ZXY = 4

## Specifies that Euler angles should be in intrinsic ZYX order. When composing, the rotations happen around the local Z, Y, and X axes, in that order. When decomposing, the order is reversed, first X, then Y, and Z last.
const EULER_ORDER_ZYX = 5

## Enum value which doesn't correspond to any key. This is used to initialize `Key` properties with a generic state.
const KEY_NONE = 0

## Keycodes with this bit applied are non-printable.
const KEY_SPECIAL = 4194304

## Escape key.
const KEY_ESCAPE = 4194305

## Tab key.
const KEY_TAB = 4194306

## Shift + Tab key.
const KEY_BACKTAB = 4194307

## Backspace key.
const KEY_BACKSPACE = 4194308

## Return key (on the main keyboard).
const KEY_ENTER = 4194309

## Enter key on the numeric keypad.
const KEY_KP_ENTER = 4194310

## Insert key.
const KEY_INSERT = 4194311

## Delete key.
const KEY_DELETE = 4194312

## Pause key.
const KEY_PAUSE = 4194313

## Print Screen key.
const KEY_PRINT = 4194314

## System Request key.
const KEY_SYSREQ = 4194315

## Clear key.
const KEY_CLEAR = 4194316

## Home key.
const KEY_HOME = 4194317

## End key.
const KEY_END = 4194318

## Left arrow key.
const KEY_LEFT = 4194319

## Up arrow key.
const KEY_UP = 4194320

## Right arrow key.
const KEY_RIGHT = 4194321

## Down arrow key.
const KEY_DOWN = 4194322

## Page Up key.
const KEY_PAGEUP = 4194323

## Page Down key.
const KEY_PAGEDOWN = 4194324

## Shift key.
const KEY_SHIFT = 4194325

## Control key.
const KEY_CTRL = 4194326

## Meta key.
const KEY_META = 4194327

## Alt key.
const KEY_ALT = 4194328

## Caps Lock key.
const KEY_CAPSLOCK = 4194329

## Num Lock key.
const KEY_NUMLOCK = 4194330

## Scroll Lock key.
const KEY_SCROLLLOCK = 4194331

## F1 key.
const KEY_F1 = 4194332

## F2 key.
const KEY_F2 = 4194333

## F3 key.
const KEY_F3 = 4194334

## F4 key.
const KEY_F4 = 4194335

## F5 key.
const KEY_F5 = 4194336

## F6 key.
const KEY_F6 = 4194337

## F7 key.
const KEY_F7 = 4194338

## F8 key.
const KEY_F8 = 4194339

## F9 key.
const KEY_F9 = 4194340

## F10 key.
const KEY_F10 = 4194341

## F11 key.
const KEY_F11 = 4194342

## F12 key.
const KEY_F12 = 4194343

## F13 key.
const KEY_F13 = 4194344

## F14 key.
const KEY_F14 = 4194345

## F15 key.
const KEY_F15 = 4194346

## F16 key.
const KEY_F16 = 4194347

## F17 key.
const KEY_F17 = 4194348

## F18 key.
const KEY_F18 = 4194349

## F19 key.
const KEY_F19 = 4194350

## F20 key.
const KEY_F20 = 4194351

## F21 key.
const KEY_F21 = 4194352

## F22 key.
const KEY_F22 = 4194353

## F23 key.
const KEY_F23 = 4194354

## F24 key.
const KEY_F24 = 4194355

## F25 key. Only supported on macOS and Linux due to a Windows limitation.
const KEY_F25 = 4194356

## F26 key. Only supported on macOS and Linux due to a Windows limitation.
const KEY_F26 = 4194357

## F27 key. Only supported on macOS and Linux due to a Windows limitation.
const KEY_F27 = 4194358

## F28 key. Only supported on macOS and Linux due to a Windows limitation.
const KEY_F28 = 4194359

## F29 key. Only supported on macOS and Linux due to a Windows limitation.
const KEY_F29 = 4194360

## F30 key. Only supported on macOS and Linux due to a Windows limitation.
const KEY_F30 = 4194361

## F31 key. Only supported on macOS and Linux due to a Windows limitation.
const KEY_F31 = 4194362

## F32 key. Only supported on macOS and Linux due to a Windows limitation.
const KEY_F32 = 4194363

## F33 key. Only supported on macOS and Linux due to a Windows limitation.
const KEY_F33 = 4194364

## F34 key. Only supported on macOS and Linux due to a Windows limitation.
const KEY_F34 = 4194365

## F35 key. Only supported on macOS and Linux due to a Windows limitation.
const KEY_F35 = 4194366

## Multiply (*) key on the numeric keypad.
const KEY_KP_MULTIPLY = 4194433

## Divide (/) key on the numeric keypad.
const KEY_KP_DIVIDE = 4194434

## Subtract (-) key on the numeric keypad.
const KEY_KP_SUBTRACT = 4194435

## Period (.) key on the numeric keypad.
const KEY_KP_PERIOD = 4194436

## Add (+) key on the numeric keypad.
const KEY_KP_ADD = 4194437

## Number 0 on the numeric keypad.
const KEY_KP_0 = 4194438

## Number 1 on the numeric keypad.
const KEY_KP_1 = 4194439

## Number 2 on the numeric keypad.
const KEY_KP_2 = 4194440

## Number 3 on the numeric keypad.
const KEY_KP_3 = 4194441

## Number 4 on the numeric keypad.
const KEY_KP_4 = 4194442

## Number 5 on the numeric keypad.
const KEY_KP_5 = 4194443

## Number 6 on the numeric keypad.
const KEY_KP_6 = 4194444

## Number 7 on the numeric keypad.
const KEY_KP_7 = 4194445

## Number 8 on the numeric keypad.
const KEY_KP_8 = 4194446

## Number 9 on the numeric keypad.
const KEY_KP_9 = 4194447

## Context menu key.
const KEY_MENU = 4194370

## Hyper key. (On Linux/X11 only).
const KEY_HYPER = 4194371

## Help key.
const KEY_HELP = 4194373

## Back key.
const KEY_BACK = 4194376

## Forward key.
const KEY_FORWARD = 4194377

## Media stop key.
const KEY_STOP = 4194378

## Refresh key.
const KEY_REFRESH = 4194379

## Volume down key.
const KEY_VOLUMEDOWN = 4194380

## Mute volume key.
const KEY_VOLUMEMUTE = 4194381

## Volume up key.
const KEY_VOLUMEUP = 4194382

## Media play key.
const KEY_MEDIAPLAY = 4194388

## Media stop key.
const KEY_MEDIASTOP = 4194389

## Previous song key.
const KEY_MEDIAPREVIOUS = 4194390

## Next song key.
const KEY_MEDIANEXT = 4194391

## Media record key.
const KEY_MEDIARECORD = 4194392

## Home page key.
const KEY_HOMEPAGE = 4194393

## Favorites key.
const KEY_FAVORITES = 4194394

## Search key.
const KEY_SEARCH = 4194395

## Standby key.
const KEY_STANDBY = 4194396

## Open URL / Launch Browser key.
const KEY_OPENURL = 4194397

## Launch Mail key.
const KEY_LAUNCHMAIL = 4194398

## Launch Media key.
const KEY_LAUNCHMEDIA = 4194399

## Launch Shortcut 0 key.
const KEY_LAUNCH0 = 4194400

## Launch Shortcut 1 key.
const KEY_LAUNCH1 = 4194401

## Launch Shortcut 2 key.
const KEY_LAUNCH2 = 4194402

## Launch Shortcut 3 key.
const KEY_LAUNCH3 = 4194403

## Launch Shortcut 4 key.
const KEY_LAUNCH4 = 4194404

## Launch Shortcut 5 key.
const KEY_LAUNCH5 = 4194405

## Launch Shortcut 6 key.
const KEY_LAUNCH6 = 4194406

## Launch Shortcut 7 key.
const KEY_LAUNCH7 = 4194407

## Launch Shortcut 8 key.
const KEY_LAUNCH8 = 4194408

## Launch Shortcut 9 key.
const KEY_LAUNCH9 = 4194409

## Launch Shortcut A key.
const KEY_LAUNCHA = 4194410

## Launch Shortcut B key.
const KEY_LAUNCHB = 4194411

## Launch Shortcut C key.
const KEY_LAUNCHC = 4194412

## Launch Shortcut D key.
const KEY_LAUNCHD = 4194413

## Launch Shortcut E key.
const KEY_LAUNCHE = 4194414

## Launch Shortcut F key.
const KEY_LAUNCHF = 4194415

## "Globe" key on Mac / iPad keyboard.
const KEY_GLOBE = 4194416

## "On-screen keyboard" key on iPad keyboard.
const KEY_KEYBOARD = 4194417

## 英数 key on Mac keyboard.
const KEY_JIS_EISU = 4194418

## かな key on Mac keyboard.
const KEY_JIS_KANA = 4194419

## Unknown key.
const KEY_UNKNOWN = 8388607

## Space key.
const KEY_SPACE = 32

## Exclamation mark (`!`) key.
const KEY_EXCLAM = 33

## Double quotation mark (`"`) key.
const KEY_QUOTEDBL = 34

## Number sign or hash (`#`) key.
const KEY_NUMBERSIGN = 35

## Dollar sign (`$`) key.
const KEY_DOLLAR = 36

## Percent sign (`%`) key.
const KEY_PERCENT = 37

## Ampersand (`&`) key.
const KEY_AMPERSAND = 38

## Apostrophe (`'`) key.
const KEY_APOSTROPHE = 39

## Left parenthesis (`(`) key.
const KEY_PARENLEFT = 40

## Right parenthesis (`)`) key.
const KEY_PARENRIGHT = 41

## Asterisk (`*`) key.
const KEY_ASTERISK = 42

## Plus (`+`) key.
const KEY_PLUS = 43

## Comma (`,`) key.
const KEY_COMMA = 44

## Minus (`-`) key.
const KEY_MINUS = 45

## Period (`.`) key.
const KEY_PERIOD = 46

## Slash (`/`) key.
const KEY_SLASH = 47

## Number 0 key.
const KEY_0 = 48

## Number 1 key.
const KEY_1 = 49

## Number 2 key.
const KEY_2 = 50

## Number 3 key.
const KEY_3 = 51

## Number 4 key.
const KEY_4 = 52

## Number 5 key.
const KEY_5 = 53

## Number 6 key.
const KEY_6 = 54

## Number 7 key.
const KEY_7 = 55

## Number 8 key.
const KEY_8 = 56

## Number 9 key.
const KEY_9 = 57

## Colon (`:`) key.
const KEY_COLON = 58

## Semicolon (`;`) key.
const KEY_SEMICOLON = 59

## Less-than sign (`<`) key.
const KEY_LESS = 60

## Equal sign (`=`) key.
const KEY_EQUAL = 61

## Greater-than sign (`>`) key.
const KEY_GREATER = 62

## Question mark (`?`) key.
const KEY_QUESTION = 63

## At sign (`@`) key.
const KEY_AT = 64

## A key.
const KEY_A = 65

## B key.
const KEY_B = 66

## C key.
const KEY_C = 67

## D key.
const KEY_D = 68

## E key.
const KEY_E = 69

## F key.
const KEY_F = 70

## G key.
const KEY_G = 71

## H key.
const KEY_H = 72

## I key.
const KEY_I = 73

## J key.
const KEY_J = 74

## K key.
const KEY_K = 75

## L key.
const KEY_L = 76

## M key.
const KEY_M = 77

## N key.
const KEY_N = 78

## O key.
const KEY_O = 79

## P key.
const KEY_P = 80

## Q key.
const KEY_Q = 81

## R key.
const KEY_R = 82

## S key.
const KEY_S = 83

## T key.
const KEY_T = 84

## U key.
const KEY_U = 85

## V key.
const KEY_V = 86

## W key.
const KEY_W = 87

## X key.
const KEY_X = 88

## Y key.
const KEY_Y = 89

## Z key.
const KEY_Z = 90

## Left bracket ([code skip-lint][[/code]) key.
const KEY_BRACKETLEFT = 91

## Backslash (`\`) key.
const KEY_BACKSLASH = 92

## Right bracket (`]`) key.
const KEY_BRACKETRIGHT = 93

## Caret (`^`) key.
const KEY_ASCIICIRCUM = 94

## Underscore (`_`) key.
const KEY_UNDERSCORE = 95

## Backtick (```) key.
const KEY_QUOTELEFT = 96

## Left brace (`{`) key.
const KEY_BRACELEFT = 123

## Vertical bar or pipe (`|`) key.
const KEY_BAR = 124

## Right brace (`}`) key.
const KEY_BRACERIGHT = 125

## Tilde (`~`) key.
const KEY_ASCIITILDE = 126

## Yen symbol (`¥`) key.
const KEY_YEN = 165

## Section sign (`§`) key.
const KEY_SECTION = 167

## Bit mask with all bits enabled except for modifier keys. Apply it to remove modifiers.
const KEY_CODE_MASK = 8388607

## Bit mask with all modifier bits enabled. Apply it to isolate modifiers.
const KEY_MODIFIER_MASK = 2130706432

## Automatically remapped to `KEY_META` on macOS and `KEY_CTRL` on other platforms, this mask is never set in the actual events, and should be used for key mapping only.
const KEY_MASK_CMD_OR_CTRL = 16777216

## Shift key mask.
const KEY_MASK_SHIFT = 33554432

## Alt or Option (on macOS) key mask.
const KEY_MASK_ALT = 67108864

## Command (on macOS) or Meta/Windows key mask.
const KEY_MASK_META = 134217728

## Control key mask.
const KEY_MASK_CTRL = 268435456

## Keypad key mask.
const KEY_MASK_KPAD = 536870912

## Group Switch key mask.
const KEY_MASK_GROUP_SWITCH = 1073741824

## Used for keys which only appear once, or when a comparison doesn't need to differentiate the `LEFT` and `RIGHT` versions.
const KEY_LOCATION_UNSPECIFIED = 0

## A key which is to the left of its twin.
const KEY_LOCATION_LEFT = 1

## A key which is to the right of its twin.
const KEY_LOCATION_RIGHT = 2

## Enum value which doesn't correspond to any mouse button. This is used to initialize `MouseButton` properties with a generic state.
const MOUSE_BUTTON_NONE = 0

## Primary mouse button, usually assigned to the left button.
const MOUSE_BUTTON_LEFT = 1

## Secondary mouse button, usually assigned to the right button.
const MOUSE_BUTTON_RIGHT = 2

## Middle mouse button.
const MOUSE_BUTTON_MIDDLE = 3

## Mouse wheel scrolling up.
const MOUSE_BUTTON_WHEEL_UP = 4

## Mouse wheel scrolling down.
const MOUSE_BUTTON_WHEEL_DOWN = 5

## Mouse wheel left button (only present on some mice).
const MOUSE_BUTTON_WHEEL_LEFT = 6

## Mouse wheel right button (only present on some mice).
const MOUSE_BUTTON_WHEEL_RIGHT = 7

## Extra mouse button 1. This is sometimes present, usually to the sides of the mouse.
const MOUSE_BUTTON_XBUTTON1 = 8

## Extra mouse button 2. This is sometimes present, usually to the sides of the mouse.
const MOUSE_BUTTON_XBUTTON2 = 9

## Primary mouse button mask, usually for the left button.
const MOUSE_BUTTON_MASK_LEFT = 1

## Secondary mouse button mask, usually for the right button.
const MOUSE_BUTTON_MASK_RIGHT = 2

## Middle mouse button mask.
const MOUSE_BUTTON_MASK_MIDDLE = 4

## Extra mouse button 1 mask.
const MOUSE_BUTTON_MASK_MB_XBUTTON1 = 128

## Extra mouse button 2 mask.
const MOUSE_BUTTON_MASK_MB_XBUTTON2 = 256

## An invalid game controller button.
const JOY_BUTTON_INVALID = -1

## Game controller SDL button A. Corresponds to the bottom action button: Sony Cross, Xbox A, Nintendo B.
const JOY_BUTTON_A = 0

## Game controller SDL button B. Corresponds to the right action button: Sony Circle, Xbox B, Nintendo A.
const JOY_BUTTON_B = 1

## Game controller SDL button X. Corresponds to the left action button: Sony Square, Xbox X, Nintendo Y.
const JOY_BUTTON_X = 2

## Game controller SDL button Y. Corresponds to the top action button: Sony Triangle, Xbox Y, Nintendo X.
const JOY_BUTTON_Y = 3

## Game controller SDL back button. Corresponds to the Sony Select, Xbox Back, Nintendo - button.
const JOY_BUTTON_BACK = 4

## Game controller SDL guide button. Corresponds to the Sony PS, Xbox Home button.
const JOY_BUTTON_GUIDE = 5

## Game controller SDL start button. Corresponds to the Sony Options, Xbox Menu, Nintendo + button.
const JOY_BUTTON_START = 6

## Game controller SDL left stick button. Corresponds to the Sony L3, Xbox L/LS button.
const JOY_BUTTON_LEFT_STICK = 7

## Game controller SDL right stick button. Corresponds to the Sony R3, Xbox R/RS button.
const JOY_BUTTON_RIGHT_STICK = 8

## Game controller SDL left shoulder button. Corresponds to the Sony L1, Xbox LB button.
const JOY_BUTTON_LEFT_SHOULDER = 9

## Game controller SDL right shoulder button. Corresponds to the Sony R1, Xbox RB button.
const JOY_BUTTON_RIGHT_SHOULDER = 10

## Game controller D-pad up button.
const JOY_BUTTON_DPAD_UP = 11

## Game controller D-pad down button.
const JOY_BUTTON_DPAD_DOWN = 12

## Game controller D-pad left button.
const JOY_BUTTON_DPAD_LEFT = 13

## Game controller D-pad right button.
const JOY_BUTTON_DPAD_RIGHT = 14

## Game controller SDL miscellaneous button. Corresponds to Xbox share button, PS5 microphone button, Nintendo Switch capture button.
const JOY_BUTTON_MISC1 = 15

## Game controller SDL paddle 1 button.
const JOY_BUTTON_PADDLE1 = 16

## Game controller SDL paddle 2 button.
const JOY_BUTTON_PADDLE2 = 17

## Game controller SDL paddle 3 button.
const JOY_BUTTON_PADDLE3 = 18

## Game controller SDL paddle 4 button.
const JOY_BUTTON_PADDLE4 = 19

## Game controller SDL touchpad button.
const JOY_BUTTON_TOUCHPAD = 20

## Game controller SDL miscellaneous button. Used by Nintendo Switch 2 Pro Controller and Horipad Steam controllers.
const JOY_BUTTON_MISC2 = 21

## Game controller SDL miscellaneous button.
const JOY_BUTTON_MISC3 = 22

## Game controller SDL miscellaneous button.
const JOY_BUTTON_MISC4 = 23

## Game controller SDL miscellaneous button.
const JOY_BUTTON_MISC5 = 24

## Game controller SDL miscellaneous button.
const JOY_BUTTON_MISC6 = 25

## The number of SDL game controller buttons.
const JOY_BUTTON_SDL_MAX = 26

## The maximum number of game controller buttons supported by the engine. The actual limit may be lower on specific platforms:
const JOY_BUTTON_MAX = 128

## An invalid game controller axis.
const JOY_AXIS_INVALID = -1

## Game controller left joystick x-axis.
const JOY_AXIS_LEFT_X = 0

## Game controller left joystick y-axis.
const JOY_AXIS_LEFT_Y = 1

## Game controller right joystick x-axis.
const JOY_AXIS_RIGHT_X = 2

## Game controller right joystick y-axis.
const JOY_AXIS_RIGHT_Y = 3

## Game controller left trigger axis.
const JOY_AXIS_TRIGGER_LEFT = 4

## Game controller right trigger axis.
const JOY_AXIS_TRIGGER_RIGHT = 5

## The number of SDL game controller axes.
const JOY_AXIS_SDL_MAX = 6

## The maximum number of game controller axes: OpenVR supports up to 5 Joysticks making a total of 10 axes.
const JOY_AXIS_MAX = 10

## Does not correspond to any MIDI message. This is the default value of `InputEventMIDI.message`.
const MIDI_MESSAGE_NONE = 0

## MIDI message sent when a note is released.
const MIDI_MESSAGE_NOTE_OFF = 8

## MIDI message sent when a note is pressed.
const MIDI_MESSAGE_NOTE_ON = 9

## MIDI message sent to indicate a change in pressure while a note is being pressed down, also called aftertouch.
const MIDI_MESSAGE_AFTERTOUCH = 10

## MIDI message sent when a controller value changes. In a MIDI device, a controller is any input that doesn't play notes. These may include sliders for volume, balance, and panning, as well as switches and pedals. See the [url=https://en.wikipedia.org/wiki/General_MIDI#Controller_events]General MIDI specification[/url] for a small list.
const MIDI_MESSAGE_CONTROL_CHANGE = 11

## MIDI message sent when the MIDI device changes its current instrument (also called program or preset).
const MIDI_MESSAGE_PROGRAM_CHANGE = 12

## MIDI message sent to indicate a change in pressure for the whole channel. Some MIDI devices may send this instead of `MIDI_MESSAGE_AFTERTOUCH`.
const MIDI_MESSAGE_CHANNEL_PRESSURE = 13

## MIDI message sent when the value of the pitch bender changes, usually a wheel on the MIDI device.
const MIDI_MESSAGE_PITCH_BEND = 14

## MIDI system exclusive (SysEx) message. This type of message is not standardized and it's highly dependent on the MIDI device sending it.
const MIDI_MESSAGE_SYSTEM_EXCLUSIVE = 240

## MIDI message sent every quarter frame to keep connected MIDI devices synchronized. Related to `MIDI_MESSAGE_TIMING_CLOCK`.
const MIDI_MESSAGE_QUARTER_FRAME = 241

## MIDI message sent to jump onto a new position in the current sequence or song.
const MIDI_MESSAGE_SONG_POSITION_POINTER = 242

## MIDI message sent to select a sequence or song to play.
const MIDI_MESSAGE_SONG_SELECT = 243

## MIDI message sent to request a tuning calibration. Used on analog synthesizers. Most modern MIDI devices do not need this message.
const MIDI_MESSAGE_TUNE_REQUEST = 246

## MIDI message sent 24 times after `MIDI_MESSAGE_QUARTER_FRAME`, to keep connected MIDI devices synchronized.
const MIDI_MESSAGE_TIMING_CLOCK = 248

## MIDI message sent to start the current sequence or song from the beginning.
const MIDI_MESSAGE_START = 250

## MIDI message sent to resume from the point the current sequence or song was paused.
const MIDI_MESSAGE_CONTINUE = 251

## MIDI message sent to pause the current sequence or song.
const MIDI_MESSAGE_STOP = 252

## MIDI message sent repeatedly while the MIDI device is idle, to tell the receiver that the connection is alive. Most MIDI devices do not send this message.
const MIDI_MESSAGE_ACTIVE_SENSING = 254

## MIDI message sent to reset a MIDI device to its default state, as if it was just turned on. It should not be sent when the MIDI device is being turned on.
const MIDI_MESSAGE_SYSTEM_RESET = 255

## Methods that return `Error` return `OK` when no error occurred.
const OK = 0

## Generic error.
const FAILED = 1

## Unavailable error.
const ERR_UNAVAILABLE = 2

## Unconfigured error.
const ERR_UNCONFIGURED = 3

## Unauthorized error.
const ERR_UNAUTHORIZED = 4

## Parameter range error.
const ERR_PARAMETER_RANGE_ERROR = 5

## Out of memory (OOM) error.
const ERR_OUT_OF_MEMORY = 6

## File: Not found error.
const ERR_FILE_NOT_FOUND = 7

## File: Bad drive error.
const ERR_FILE_BAD_DRIVE = 8

## File: Bad path error.
const ERR_FILE_BAD_PATH = 9

## File: No permission error.
const ERR_FILE_NO_PERMISSION = 10

## File: Already in use error.
const ERR_FILE_ALREADY_IN_USE = 11

## File: Can't open error.
const ERR_FILE_CANT_OPEN = 12

## File: Can't write error.
const ERR_FILE_CANT_WRITE = 13

## File: Can't read error.
const ERR_FILE_CANT_READ = 14

## File: Unrecognized error.
const ERR_FILE_UNRECOGNIZED = 15

## File: Corrupt error.
const ERR_FILE_CORRUPT = 16

## File: Missing dependencies error.
const ERR_FILE_MISSING_DEPENDENCIES = 17

## File: End of file (EOF) error.
const ERR_FILE_EOF = 18

## Can't open error.
const ERR_CANT_OPEN = 19

## Can't create error.
const ERR_CANT_CREATE = 20

## Query failed error.
const ERR_QUERY_FAILED = 21

## Already in use error.
const ERR_ALREADY_IN_USE = 22

## Locked error.
const ERR_LOCKED = 23

## Timeout error.
const ERR_TIMEOUT = 24

## Can't connect error.
const ERR_CANT_CONNECT = 25

## Can't resolve error.
const ERR_CANT_RESOLVE = 26

## Connection error.
const ERR_CONNECTION_ERROR = 27

## Can't acquire resource error.
const ERR_CANT_ACQUIRE_RESOURCE = 28

## Can't fork process error.
const ERR_CANT_FORK = 29

## Invalid data error.
const ERR_INVALID_DATA = 30

## Invalid parameter error.
const ERR_INVALID_PARAMETER = 31

## Already exists error.
const ERR_ALREADY_EXISTS = 32

## Does not exist error.
const ERR_DOES_NOT_EXIST = 33

## Database: Read error.
const ERR_DATABASE_CANT_READ = 34

## Database: Write error.
const ERR_DATABASE_CANT_WRITE = 35

## Compilation failed error.
const ERR_COMPILATION_FAILED = 36

## Method not found error.
const ERR_METHOD_NOT_FOUND = 37

## Linking failed error.
const ERR_LINK_FAILED = 38

## Script failed error.
const ERR_SCRIPT_FAILED = 39

## Cycling link (import cycle) error.
const ERR_CYCLIC_LINK = 40

## Invalid declaration error.
const ERR_INVALID_DECLARATION = 41

## Duplicate symbol error.
const ERR_DUPLICATE_SYMBOL = 42

## Parse error.
const ERR_PARSE_ERROR = 43

## Busy error.
const ERR_BUSY = 44

## Skip error.
const ERR_SKIP = 45

## Help error. Used internally when passing `--version` or `--help` as executable options.
const ERR_HELP = 46

## Bug error, caused by an implementation issue in the method.
const ERR_BUG = 47

## Printer on fire error (this is an easter egg, no built-in methods return this error code).
const ERR_PRINTER_ON_FIRE = 48

## The property has no hint for the editor. However, the hint string is still read, which can be used to specify a suffix for a property that has no range limit (see `PROPERTY_HINT_RANGE`'s description).
const PROPERTY_HINT_NONE = 0

## Hints that an `int`, `float`, or packed/typed `Array` property containing `int` or `float` types should be within a range specified via the hint string `"min,max"` or `"min,max,step"`. The hint string can optionally include `"or_greater"` and/or `"or_less"` to allow manual input going respectively above the max or below the min values.
const PROPERTY_HINT_RANGE = 1

## Hints that an `int`, `String`, or `StringName` property is an enumerated value to pick in a list specified via a hint string.
const PROPERTY_HINT_ENUM = 2

## Hints that a `String` or `StringName` property can be an enumerated value to pick in a list specified via a hint string such as `"Hello,Something,Else"`. See `PROPERTY_HINT_ENUM` for details.
const PROPERTY_HINT_ENUM_SUGGESTION = 3

## Hints that a `float` property should be edited using a curve editor showing an exponential easing function. The hint string can include `"attenuation"` to flip the curve horizontally and/or `"positive_only"` to exclude in/out easing and limit values to be greater than or equal to zero. This displays differently to a property that uses `PROPERTY_HINT_RANGE` with the `"exp"` keyword, as it's edited with a slider instead of a curve editor.
const PROPERTY_HINT_EXP_EASING = 4

## Hints that a vector property should allow its components to be linked. For example, this allows `Vector2.x` and `Vector2.y` to be edited together. This hint is supported on `Vector2`, `Vector2i`, `Vector3`, `Vector3i`, `Vector4`, and `Vector4i`. The hint string can be used to specify a suffix indicating each value's unit with the `"suffix:px/s"` syntax.
const PROPERTY_HINT_LINK = 5

## Hints that an `int` property is a bitmask with named bit flags.
const PROPERTY_HINT_FLAGS = 6

## Hints that an `int` property is a bitmask using the optionally named 2D render layers.
const PROPERTY_HINT_LAYERS_2D_RENDER = 7

## Hints that an `int` property is a bitmask using the optionally named 2D physics layers.
const PROPERTY_HINT_LAYERS_2D_PHYSICS = 8

## Hints that an `int` property is a bitmask using the optionally named 2D navigation layers.
const PROPERTY_HINT_LAYERS_2D_NAVIGATION = 9

## Hints that an `int` property is a bitmask using the optionally named 3D render layers.
const PROPERTY_HINT_LAYERS_3D_RENDER = 10

## Hints that an `int` property is a bitmask using the optionally named 3D physics layers.
const PROPERTY_HINT_LAYERS_3D_PHYSICS = 11

## Hints that an `int` property is a bitmask using the optionally named 3D navigation layers.
const PROPERTY_HINT_LAYERS_3D_NAVIGATION = 12

## Hints that an integer property is a bitmask using the optionally named avoidance layers.
const PROPERTY_HINT_LAYERS_AVOIDANCE = 37

## Hints that a `String` property is a path to a file. Editing it will show a file dialog for picking the path. The hint string can be a set of filters with wildcards like `"*.png,*.jpg"`. By default the file will be stored as UID whenever available. You can use `ResourceUID` methods to convert it back to path. For storing a raw path, use `PROPERTY_HINT_FILE_PATH`.
const PROPERTY_HINT_FILE = 13

## Hints that a `String` property is a path to a directory. Editing it will show a file dialog for picking the path.
const PROPERTY_HINT_DIR = 14

## Hints that a `String` property is an absolute path to a file outside the project folder. Editing it will show a file dialog for picking the path. The hint string can be a set of filters with wildcards, like `"*.png,*.jpg"`.
const PROPERTY_HINT_GLOBAL_FILE = 15

## Hints that a `String` property is an absolute path to a directory outside the project folder. Editing it will show a file dialog for picking the path.
const PROPERTY_HINT_GLOBAL_DIR = 16

## Hints that a property is an instance of a `Resource`-derived type, optionally specified via the hint string (e.g. `"Texture2D"`). Editing it will show a popup menu of valid resource types to instantiate.
const PROPERTY_HINT_RESOURCE_TYPE = 17

## Hints that a `String` property is text with line breaks. Editing it will show a text input field where line breaks can be typed.
const PROPERTY_HINT_MULTILINE_TEXT = 18

## Hints that a `String` property is an `Expression`.
const PROPERTY_HINT_EXPRESSION = 19

## Hints that a `String` property should show a placeholder text on its input field, if empty. The hint string is the placeholder text to use.
const PROPERTY_HINT_PLACEHOLDER_TEXT = 20

## Hints that a `Color` property should be edited without affecting its transparency (`Color.a` is not editable).
const PROPERTY_HINT_COLOR_NO_ALPHA = 21

## Hints that the property's value is an object encoded as object ID, with its type specified in the hint string. Used by the debugger.
const PROPERTY_HINT_OBJECT_ID = 22

## If a property is `String`, hints that the property represents a particular type (class). This allows to select a type from the create dialog. The property will store the selected type as a string.
const PROPERTY_HINT_TYPE_STRING = 23
## Select property hint node path to edited node in `GlobalScope`.
const PROPERTY_HINT_NODE_PATH_TO_EDITED_NODE = 24

## Hints that an object is too big to be sent via the debugger.
const PROPERTY_HINT_OBJECT_TOO_BIG = 25

## Hints that the hint string specifies valid node types for property of type `NodePath`.
const PROPERTY_HINT_NODE_PATH_VALID_TYPES = 26

## Hints that a `String` property is a path to a file. Editing it will show a file dialog for picking the path for the file to be saved at. The dialog has access to the project's directory. The hint string can be a set of filters with wildcards like `"*.png,*.jpg"`. See also `FileDialog.filters`.
const PROPERTY_HINT_SAVE_FILE = 27

## Hints that a `String` property is a path to a file. Editing it will show a file dialog for picking the path for the file to be saved at. The dialog has access to the entire filesystem. The hint string can be a set of filters with wildcards like `"*.png,*.jpg"`. See also `FileDialog.filters`.
const PROPERTY_HINT_GLOBAL_SAVE_FILE = 28
## Select property hint int is objectid in `GlobalScope`.
const PROPERTY_HINT_INT_IS_OBJECTID = 29

## Hints that an `int` property is a pointer. Used by GDExtension.
const PROPERTY_HINT_INT_IS_POINTER = 30

## Hints that a property is an `Array` with the stored type specified in the hint string. The hint string contains the type of the array (e.g. `"String"`).
const PROPERTY_HINT_ARRAY_TYPE = 31

## Hints that a property is a `Dictionary` with the stored types specified in the hint string. The hint string contains the key and value types separated by a semicolon (e.g. `"int;String"`).
const PROPERTY_HINT_DICTIONARY_TYPE = 38

## Hints that a string property is a locale code. Editing it will show a locale dialog for picking language and country.
const PROPERTY_HINT_LOCALE_ID = 32

## Hints that a dictionary property is string translation map. Dictionary keys are locale codes and, values are translated strings.
const PROPERTY_HINT_LOCALIZABLE_STRING = 33

## Hints that a property is an instance of a `Node`-derived type, optionally specified via the hint string (e.g. `"Node2D"`). Editing it will show a dialog for picking a node from the scene.
const PROPERTY_HINT_NODE_TYPE = 34

## Hints that a quaternion property should disable the temporary euler editor.
const PROPERTY_HINT_HIDE_QUATERNION_EDIT = 35

## Hints that a string property is a password, and every character is replaced with the secret character.
const PROPERTY_HINT_PASSWORD = 36

## Hints that a `Callable` property should be displayed as a clickable button. When the button is pressed, the callable is called. The hint string specifies the button text and optionally an icon from the `"EditorIcons"` theme type.
const PROPERTY_HINT_TOOL_BUTTON = 39

## Hints that a property will be changed on its own after setting, such as `AudioStreamPlayer.playing` or `GPUParticles3D.emitting`.
const PROPERTY_HINT_ONESHOT = 40

## Hints that a boolean property will enable the feature associated with the group that it occurs in. The property will be displayed as a checkbox on the group header. Only works within a group or subgroup.
const PROPERTY_HINT_GROUP_ENABLE = 42

## Hints that a `String` or `StringName` property is the name of an input action. This allows the selection of any action name from the Input Map in the Project Settings. The hint string may contain two options separated by commas:
const PROPERTY_HINT_INPUT_NAME = 43

## Like `PROPERTY_HINT_FILE`, but the property is stored as a raw path, not UID. That means the reference will be broken if you move the file. Consider using `PROPERTY_HINT_FILE` when possible.
const PROPERTY_HINT_FILE_PATH = 44

## Hints that a `String` or `StringName` property is the name of an audio bus. This allows the selection of predefined bus names registered with the audio server.
const PROPERTY_HINT_AUDIO_BUS = 45

## Represents the size of the `PropertyHint` enum.
const PROPERTY_HINT_MAX = 46

## The property is not stored, and does not display in the editor. This is the default for non-exported properties.
const PROPERTY_USAGE_NONE = 0

## The property is serialized and saved in the scene file (default for exported properties).
const PROPERTY_USAGE_STORAGE = 2

## The property is shown in the `EditorInspector` (default for exported properties).
const PROPERTY_USAGE_EDITOR = 4

## The property is excluded from the class reference.
const PROPERTY_USAGE_INTERNAL = 8

## The property can be checked in the `EditorInspector`.
const PROPERTY_USAGE_CHECKABLE = 16

## The property is checked in the `EditorInspector`.
const PROPERTY_USAGE_CHECKED = 32

## Used to group properties together in the editor. See `EditorInspector`.
const PROPERTY_USAGE_GROUP = 64

## Used to categorize properties together in the editor.
const PROPERTY_USAGE_CATEGORY = 128

## Used to group properties together in the editor in a subgroup (under a group). See `EditorInspector`.
const PROPERTY_USAGE_SUBGROUP = 256

## The property is a bitfield, i.e. it contains multiple flags represented as bits.
const PROPERTY_USAGE_CLASS_IS_BITFIELD = 512

## The property does not save its state in `PackedScene`.
const PROPERTY_USAGE_NO_INSTANCE_STATE = 1024

## Editing the property prompts the user for restarting the editor.
const PROPERTY_USAGE_RESTART_IF_CHANGED = 2048

## The property is a script variable. `PROPERTY_USAGE_SCRIPT_VARIABLE` can be used to distinguish between exported script variables from built-in variables (which don't have this usage flag). By default, `PROPERTY_USAGE_SCRIPT_VARIABLE` is not applied to variables that are created by overriding `Object._get_property_list` in a script.
const PROPERTY_USAGE_SCRIPT_VARIABLE = 4096

## The property value of type `Object` will be stored even if its value is `null`.
const PROPERTY_USAGE_STORE_IF_NULL = 8192

## If this property is modified, all inspector fields will be refreshed.
const PROPERTY_USAGE_UPDATE_ALL_IF_MODIFIED = 16384
## Select property usage script default value in `GlobalScope`.
const PROPERTY_USAGE_SCRIPT_DEFAULT_VALUE = 32768

## The property is a variable of enum type, i.e. it only takes named integer constants from its associated enumeration.
const PROPERTY_USAGE_CLASS_IS_ENUM = 65536

## If property has `nil` as default value, its type will be `Variant`.
const PROPERTY_USAGE_NIL_IS_VARIANT = 131072

## The property is the element count of a property array, i.e. a list of groups of related properties. Properties defined with this usage also need a specific `class_name` field in the form of `label,prefix`. The field may also include additional comma-separated options:
const PROPERTY_USAGE_ARRAY = 262144

## When duplicating a resource with `Resource.duplicate`, and this flag is set on a property of that resource, the property should always be duplicated, regardless of the `subresources` bool parameter.
const PROPERTY_USAGE_ALWAYS_DUPLICATE = 524288

## When duplicating a resource with `Resource.duplicate`, and this flag is set on a property of that resource, the property should never be duplicated, regardless of the `subresources` bool parameter.
const PROPERTY_USAGE_NEVER_DUPLICATE = 1048576

## The property is only shown in the editor if modern renderers are supported (the Compatibility rendering method is excluded).
const PROPERTY_USAGE_HIGH_END_GFX = 2097152

## The `NodePath` property will always be relative to the scene's root. Mostly useful for local resources.
const PROPERTY_USAGE_NODE_PATH_FROM_SCENE_ROOT = 4194304

## Use when a resource is created on the fly, i.e. the getter will always return a different instance. `ResourceSaver` needs this information to properly save such resources.
const PROPERTY_USAGE_RESOURCE_NOT_PERSISTENT = 8388608

## Inserting an animation key frame of this property will automatically increment the value, allowing to easily keyframe multiple values in a row.
const PROPERTY_USAGE_KEYING_INCREMENTS = 16777216
## Select property usage deferred set resource in `GlobalScope`.
const PROPERTY_USAGE_DEFERRED_SET_RESOURCE = 33554432

## When this property is a `Resource` and base object is a `Node`, a resource instance will be automatically created whenever the node is created in the editor.
const PROPERTY_USAGE_EDITOR_INSTANTIATE_OBJECT = 67108864

## The property is considered a basic setting and will appear even when advanced mode is disabled. Used for project settings.
const PROPERTY_USAGE_EDITOR_BASIC_SETTING = 134217728

## The property is read-only in the `EditorInspector`.
const PROPERTY_USAGE_READ_ONLY = 268435456

## An export preset property with this flag contains confidential information and is stored separately from the rest of the export preset configuration.
const PROPERTY_USAGE_SECRET = 536870912

## Default usage (storage and editor).
const PROPERTY_USAGE_DEFAULT = 6

## Default usage but without showing the property in the editor (storage).
const PROPERTY_USAGE_NO_EDITOR = 2

## Flag for a normal method.
const METHOD_FLAG_NORMAL = 1

## Flag for an editor method.
const METHOD_FLAG_EDITOR = 2

## Flag for a constant method.
const METHOD_FLAG_CONST = 4

## Flag for a virtual method.
const METHOD_FLAG_VIRTUAL = 8

## Flag for a method with a variable number of arguments.
const METHOD_FLAG_VARARG = 16

## Flag for a static method.
const METHOD_FLAG_STATIC = 32

## Used internally. Allows to not dump core virtual methods (such as `Object._notification`) to the JSON API.
const METHOD_FLAG_OBJECT_CORE = 64

## Flag for a virtual method that is required. In GDScript, this flag is set for abstract functions.
const METHOD_FLAG_VIRTUAL_REQUIRED = 128

## Default method flags (normal).
const METHOD_FLAGS_DEFAULT = 1

## Maximum value of an 8-bit unsigned integer.
const UINT8_MAX = 255

## Maximum value of a 16-bit unsigned integer.
const UINT16_MAX = 65535

## Maximum value of a 32-bit unsigned integer.
const UINT32_MAX = 4294967295

## Minimum value of an 8-bit signed integer.
const INT8_MIN = -128

## Maximum value of an 8-bit signed integer.
const INT8_MAX = 127

## Minimum value of a 16-bit signed integer.
const INT16_MIN = -32768

## Maximum value of a 16-bit signed integer.
const INT16_MAX = 32767

## Minimum value of a 32-bit signed integer.
const INT32_MIN = -2147483648

## Maximum value of a 32-bit signed integer.
const INT32_MAX = 2147483647

## Minimum value of a 64-bit signed integer.
const INT64_MIN = -9223372036854775808

## Maximum value of a 64-bit signed integer.
const INT64_MAX = 9223372036854775807

## Variable is `null`.
const TYPE_NIL = 0

## Variable is of type `bool`.
const TYPE_BOOL = 1

## Variable is of type `int`.
const TYPE_INT = 2

## Variable is of type `float`.
const TYPE_FLOAT = 3

## Variable is of type `String`.
const TYPE_STRING = 4

## Variable is of type `Vector2`.
const TYPE_VECTOR2 = 5

## Variable is of type `Vector2i`.
const TYPE_VECTOR2I = 6

## Variable is of type `Rect2`.
const TYPE_RECT2 = 7

## Variable is of type `Rect2i`.
const TYPE_RECT2I = 8

## Variable is of type `Vector3`.
const TYPE_VECTOR3 = 9

## Variable is of type `Vector3i`.
const TYPE_VECTOR3I = 10

## Variable is of type `Transform2D`.
const TYPE_TRANSFORM2D = 11

## Variable is of type `Vector4`.
const TYPE_VECTOR4 = 12

## Variable is of type `Vector4i`.
const TYPE_VECTOR4I = 13

## Variable is of type `Plane`.
const TYPE_PLANE = 14

## Variable is of type `Quaternion`.
const TYPE_QUATERNION = 15

## Variable is of type `AABB`.
const TYPE_AABB = 16

## Variable is of type `Basis`.
const TYPE_BASIS = 17

## Variable is of type `Transform3D`.
const TYPE_TRANSFORM3D = 18

## Variable is of type `Projection`.
const TYPE_PROJECTION = 19

## Variable is of type `Color`.
const TYPE_COLOR = 20

## Variable is of type `StringName`.
const TYPE_STRING_NAME = 21

## Variable is of type `NodePath`.
const TYPE_NODE_PATH = 22

## Variable is of type `RID`.
const TYPE_RID = 23

## Variable is of type `Object`.
const TYPE_OBJECT = 24

## Variable is of type `Callable`.
const TYPE_CALLABLE = 25

## Variable is of type `Signal`.
const TYPE_SIGNAL = 26

## Variable is of type `Dictionary`.
const TYPE_DICTIONARY = 27

## Variable is of type `Array`.
const TYPE_ARRAY = 28

## Variable is of type `PackedByteArray`.
const TYPE_PACKED_BYTE_ARRAY = 29

## Variable is of type `PackedInt32Array`.
const TYPE_PACKED_INT32_ARRAY = 30

## Variable is of type `PackedInt64Array`.
const TYPE_PACKED_INT64_ARRAY = 31

## Variable is of type `PackedFloat32Array`.
const TYPE_PACKED_FLOAT32_ARRAY = 32

## Variable is of type `PackedFloat64Array`.
const TYPE_PACKED_FLOAT64_ARRAY = 33

## Variable is of type `PackedStringArray`.
const TYPE_PACKED_STRING_ARRAY = 34

## Variable is of type `PackedVector2Array`.
const TYPE_PACKED_VECTOR2_ARRAY = 35

## Variable is of type `PackedVector3Array`.
const TYPE_PACKED_VECTOR3_ARRAY = 36

## Variable is of type `PackedColorArray`.
const TYPE_PACKED_COLOR_ARRAY = 37

## Variable is of type `PackedVector4Array`.
const TYPE_PACKED_VECTOR4_ARRAY = 38

## Represents the size of the `Variant.Type` enum.
const TYPE_MAX = 39

## Equality operator (`==`).
const OP_EQUAL = 0

## Inequality operator (`!=`).
const OP_NOT_EQUAL = 1

## Less than operator (`<`).
const OP_LESS = 2

## Less than or equal operator (`<=`).
const OP_LESS_EQUAL = 3

## Greater than operator (`>`).
const OP_GREATER = 4

## Greater than or equal operator (`>=`).
const OP_GREATER_EQUAL = 5

## Addition operator (`+`).
const OP_ADD = 6

## Subtraction operator (`-`).
const OP_SUBTRACT = 7

## Multiplication operator (`*`).
const OP_MULTIPLY = 8

## Division operator (`/`).
const OP_DIVIDE = 9

## Unary negation operator (`-`).
const OP_NEGATE = 10

## Unary plus operator (`+`).
const OP_POSITIVE = 11

## Remainder/modulo operator (`%`).
const OP_MODULE = 12

## Power operator (`**`).
const OP_POWER = 13

## Left shift operator (`<<`).
const OP_SHIFT_LEFT = 14

## Right shift operator (`>>`).
const OP_SHIFT_RIGHT = 15

## Bitwise AND operator (`&`).
const OP_BIT_AND = 16

## Bitwise OR operator (`|`).
const OP_BIT_OR = 17

## Bitwise XOR operator (`^`).
const OP_BIT_XOR = 18

## Bitwise NOT operator (`~`).
const OP_BIT_NEGATE = 19

## Logical AND operator (`and` or `&&`).
const OP_AND = 20

## Logical OR operator (`or` or `||`).
const OP_OR = 21

## Logical XOR operator (not implemented in GDScript).
const OP_XOR = 22

## Logical NOT operator (`not` or `!`).
const OP_NOT = 23

## Logical IN operator (`in`).
const OP_IN = 24

## Represents the size of the `Variant.Operator` enum.
const OP_MAX = 25
