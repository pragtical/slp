## Abstract base class for controls that represent a number within a range.
class Range extends Control:

  ## Called when the `Range`'s value is changed (following the same conditions as `value_changed`).
  func _value_changed(new_value: float) -> void: pass

  ## Sets the `Range`'s current value to the specified `value`, without emitting the `value_changed` signal.
  func set_value_no_signal(value: float) -> void: pass

  ## Binds two `Range`s together along with any ranges previously grouped with either of them. When any of range's member variables change, it will share the new value with all other ranges in its group.
  func share(with: Node) -> void: pass

  ## Stops the `Range` from sharing its member variables with any other.
  func unshare() -> void: pass

  ## Emitted when `min_value`, `max_value`, `page`, or `step` change.
  signal changed()

  ## Emitted when `value` changes. When used on a `Slider`, this is called continuously while dragging (potentially every frame). If you are performing an expensive operation in a function connected to `value_changed`, consider using a debouncing `Timer` to call the function less often.
  signal value_changed(value: float)

  ## If `true`, `value` may be greater than `max_value`.
  var allow_greater: bool

  ## If `true`, `value` may be less than `min_value`.
  var allow_lesser: bool

  ## If `true`, and `min_value` is greater or equal to `0`, `value` will be represented exponentially rather than linearly.
  var exp_edit: bool

  ## Maximum value. Range is clamped if `value` is greater than `max_value`.
  var max_value: float

  ## Minimum value. Range is clamped if `value` is less than `min_value`.
  var min_value: float

  ## Page size. Used mainly for `ScrollBar`. A `ScrollBar`'s grabber length is the `ScrollBar`'s size multiplied by `page` over the difference between `min_value` and `max_value`.
  var page: float

  ## The value mapped between 0 and 1.
  var ratio: float

  ## If `true`, `value` will always be rounded to the nearest integer.
  var rounded: bool

  ## Overrides `Control.size_flags_vertical` on `Range`. Defaults to `0`.
  var size_flags_vertical: int

  ## If greater than `0.0`, `value` will always be rounded to a multiple of this property's value above `min_value`. For example, if `min_value` is `0.1` and step is `0.2`, then `value` is limited to `0.1`, `0.3`, `0.5`, and so on. If `rounded` is also `true`, `value` will first be rounded to a multiple of this property's value, then rounded to the nearest integer.
  var step: float

  ## Range's current value. Changing this property (even via code) will trigger `value_changed` signal. Use `set_value_no_signal` if you want to avoid it.
  var value: float
