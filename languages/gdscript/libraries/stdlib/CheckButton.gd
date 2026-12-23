## A button that represents a binary choice.
class CheckButton extends Button:

  ## Overrides `Button.alignment` on `CheckButton`. Defaults to `0`.
  var alignment: int

  ## Overrides `BaseButton.toggle_mode` on `CheckButton`. Defaults to `true`.
  var toggle_mode: bool
