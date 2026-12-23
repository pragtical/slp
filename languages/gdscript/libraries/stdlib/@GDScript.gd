## Returns a `Color` constructed from red (`r8`), green (`g8`), blue (`b8`), and optionally alpha (`a8`) integer channels, each divided by `255.0` for their final value. Using `Color8` instead of the standard `Color` constructor is useful when you need to match exact color values in an `Image`.
func Color8(r8: int, g8: int, b8: int, a8: int = 255) -> Color: pass

## Asserts that the `condition` is `true`. If the `condition` is `false`, an error is generated and the current method returns a default value. When running from the editor, failed asserts also cause a debugger break. This can be used as a stronger form of [method @GlobalScope.push_error] for reporting errors to project developers or add-on users.
func assert(condition: bool, message: String = "") -> void: pass

## Returns a single character (as a `String` of length 1) of the given Unicode code point `code`.
func char(code: int) -> String: pass

## Converts `what` to `type` in the best way possible. The `type` uses the `Variant.Type` values.
func convert(what: Variant, type: int) -> Variant: pass

## Converts a `dictionary` (created with `inst_to_dict`) back to an Object instance. Can be useful for deserializing.
func dict_to_inst(dictionary: Dictionary) -> Object: pass

## Returns an array of dictionaries representing the current call stack.
func get_stack() -> Array: pass

## Returns the passed `instance` converted to a `Dictionary`. Can be useful for serializing.
func inst_to_dict(instance: Object) -> Dictionary: pass

## Returns `true` if `value` is an instance of `type`. The `type` value must be one of the following:
func is_instance_of(value: Variant, type: Variant) -> bool: pass

## Returns the length of the given Variant `var`. The length can be the character count of a `String` or `StringName`, the element count of any array type, or the size of a `Dictionary`. For every other Variant type, a run-time error is generated and execution is stopped.
func len(var: Variant) -> int: pass

## Returns a `Resource` from the filesystem located at the absolute `path`. Unless it's already referenced elsewhere (such as in another script or in the scene), the resource is loaded from disk on function call, which might cause a slight delay, especially when loading large scenes. To avoid unnecessary delays when loading something multiple times, either store the resource in a variable or use `preload`. This method is equivalent of using `ResourceLoader.load` with `ResourceLoader.CACHE_MODE_REUSE`.
func load(path: String) -> Resource: pass

## Returns an integer representing the Unicode code point of the given character `char`, which should be a string of length 1.
func ord(char: String) -> int: pass

## Returns a `Resource` from the filesystem located at `path`. During run-time, the resource is loaded when the script is being parsed. This function effectively acts as a reference to that resource. Note that this function requires `path` to be a constant `String`. If you want to load a resource from a dynamic/variable path, use `load`.
func preload(path: String) -> Resource: pass

## Like [method @GlobalScope.print], but includes the current stack frame when running with the debugger turned on.
func print_debug(...) -> void: pass

## Prints a stack trace at the current code location.
func print_stack() -> void: pass

## Returns an array with the given range. `range` can be called in three ways:
func range(...) -> Array: pass

## Returns `true` if the given `Object`-derived class exists in `ClassDB`. Note that `Variant` data types are not registered in `ClassDB`.
func type_exists(type: StringName) -> bool: pass

## Constant that represents how many times the diameter of a circle fits around its perimeter. This is equivalent to `TAU / 2`, or 180 degrees in rotations.
const PI = 3.14159265358979

## The circle constant, the circumference of the unit circle in radians. This is equivalent to `PI * 2`, or 360 degrees in rotations.
const TAU = 6.28318530717959

## Positive floating-point infinity. This is the result of floating-point division when the divisor is `0.0`. For negative infinity, use `-INF`. Dividing by `-0.0` will result in negative infinity if the numerator is positive, so dividing by `0.0` is not the same as dividing by `-0.0` (despite `0.0 == -0.0` returning `true`).
const INF = inf

## "Not a Number", an invalid floating-point value. It is returned by some invalid operations, such as dividing floating-point `0.0` by `0.0`.
const NAN = nan
