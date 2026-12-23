## A popup with a panel background.
class PopupPanel extends Popup:

  ## Overrides `Viewport.canvas_item_default_texture_filter` on `PopupPanel`. Defaults to `4`.
  var canvas_item_default_texture_filter: int

  ## Overrides `Viewport.canvas_item_default_texture_repeat` on `PopupPanel`. Defaults to `3`.
  var canvas_item_default_texture_repeat: int

  ## Overrides `Window.transparent` on `PopupPanel`. Defaults to `true`.
  var transparent: bool

  ## Overrides `Viewport.transparent_bg` on `PopupPanel`. Defaults to `true`.
  var transparent_bg: bool
