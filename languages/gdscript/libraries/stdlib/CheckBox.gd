## A button that represents a binary choice.
class CheckBox extends Button:

  ## Overrides `Button.alignment` on `CheckBox`. Defaults to `0`.
  var alignment: int

  ## Overrides `BaseButton.toggle_mode` on `CheckBox`. Defaults to `true`.
  var toggle_mode: bool
