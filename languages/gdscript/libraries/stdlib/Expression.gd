## A class that stores an expression you can execute.
class Expression extends RefCounted:

  ## Executes the expression that was previously parsed by `parse` and returns the result. Before you use the returned object, you should check if the method failed by calling `has_execute_failed`.
  func execute(inputs: Array = [], base_instance: Object = null, show_error: bool = true, const_calls_only: bool = false) -> Variant: pass

  ## Returns the error text if `parse` or `execute` has failed.
  func get_error_text() -> String: pass

  ## Returns `true` if `execute` has failed.
  func has_execute_failed() -> bool: pass

  ## Parses the expression and returns an `Error` code.
  func parse(expression: String, input_names: PackedStringArray = PackedStringArray()) -> int: pass
