## A shortcut for binding input.
class Shortcut extends Resource:

  ## Returns the shortcut's first valid `InputEvent` as a `String`.
  func get_as_text() -> String: pass

  ## Returns whether `events` contains an `InputEvent` which is valid.
  func has_valid_event() -> bool: pass

  ## Returns whether any `InputEvent` in `events` equals `event`. This uses `InputEvent.is_match` to compare events.
  func matches_event(event: InputEvent) -> bool: pass

  ## The shortcut's `InputEvent` array.
  var events: Array
