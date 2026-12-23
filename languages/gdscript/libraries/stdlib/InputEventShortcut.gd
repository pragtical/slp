## Represents a triggered keyboard `Shortcut`.
class InputEventShortcut extends InputEvent:

  ## The `Shortcut` represented by this event. Its `Shortcut.matches_event` method will always return `true` for this event.
  var shortcut: Shortcut
