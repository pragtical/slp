## An input event type for actions.
class InputEventAction extends InputEvent:

  ## The action's name. This is usually the name of an existing action in the `InputMap` which you want this custom event to match.
  var action: StringName

  ## The real event index in action this event corresponds to (from events defined for this action in the `InputMap`). If `-1`, a unique ID will be used and actions pressed with this ID will need to be released with another `InputEventAction`.
  var event_index: int

  ## If `true`, the action's state is pressed. If `false`, the action's state is released.
  var pressed: bool

  ## The action's strength between 0 and 1. This value is considered as equal to 0 if pressed is `false`. The event strength allows faking analog joypad motion events, by specifying how strongly the joypad axis is bent or pressed.
  var strength: float
