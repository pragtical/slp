## A button that brings up a `PopupMenu` when clicked.
class MenuButton extends Button:

  ## Returns the `PopupMenu` contained in this button.
  func get_popup() -> PopupMenu: pass

  ## If `true`, shortcuts are disabled and cannot be used to trigger the button.
  func set_disable_shortcuts(disabled: bool) -> void: pass

  ## Adjusts popup position and sizing for the `MenuButton`, then shows the `PopupMenu`. Prefer this over using `get_popup().popup()`.
  func show_popup() -> void: pass

  ## Emitted when the `PopupMenu` of this MenuButton is about to show.
  signal about_to_popup()

  ## Overrides `BaseButton.action_mode` on `MenuButton`. Defaults to `0`.
  var action_mode: int

  ## Overrides `Button.flat` on `MenuButton`. Defaults to `true`.
  var flat: bool

  ## Overrides `Control.focus_mode` on `MenuButton`. Defaults to `3`.
  var focus_mode: int

  ## The number of items currently in the list.
  var item_count: int

  ## The checkable item type of the item at `index`.
  var popup/item_{index}/checkable: int

  ## If `true`, the item at `index` is checked.
  var popup/item_{index}/checked: bool

  ## If `true`, the item at `index` is disabled.
  var popup/item_{index}/disabled: bool

  ## The icon of the item at `index`.
  var popup/item_{index}/icon: Texture2D

  ## The ID of the item at `index`.
  var popup/item_{index}/id: int

  ## If `true`, the item at `index` is in an indeterminate state.
  var popup/item_{index}/indeterminate: bool

  ## If `true`, the item at `index` is a separator.
  var popup/item_{index}/separator: bool

  ## The text of the item at `index`.
  var popup/item_{index}/text: String

  ## If `true`, when the cursor hovers above another `MenuButton` within the same parent which also has `switch_on_hover` enabled, it will close the current `MenuButton` and open the other one.
  var switch_on_hover: bool

  ## Overrides `BaseButton.toggle_mode` on `MenuButton`. Defaults to `true`.
  var toggle_mode: bool
