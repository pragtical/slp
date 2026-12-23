## Base class for contextual windows and panels with fixed position.
class Popup extends Window:

  ## Emitted when the popup is hidden.
  signal popup_hide()

  ## Overrides `Window.borderless` on `Popup`. Defaults to `true`.
  var borderless: bool

  ## Overrides `Window.maximize_disabled` on `Popup`. Defaults to `true`.
  var maximize_disabled: bool

  ## Overrides `Window.minimize_disabled` on `Popup`. Defaults to `true`.
  var minimize_disabled: bool

  ## Overrides `Window.popup_window` on `Popup`. Defaults to `true`.
  var popup_window: bool

  ## Overrides `Window.popup_wm_hint` on `Popup`. Defaults to `true`.
  var popup_wm_hint: bool

  ## Overrides `Window.transient` on `Popup`. Defaults to `true`.
  var transient: bool

  ## Overrides `Window.unresizable` on `Popup`. Defaults to `true`.
  var unresizable: bool

  ## Overrides `Window.visible` on `Popup`. Defaults to `false`.
  var visible: bool

  ## Overrides `Window.wrap_controls` on `Popup`. Defaults to `true`.
  var wrap_controls: bool
