## A horizontal menu bar that creates a menu for each `PopupMenu` child.
class MenuBar extends Control:

  ## Returns number of menu items.
  func get_menu_count() -> int: pass

  ## Returns `PopupMenu` associated with menu item.
  func get_menu_popup(menu: int) -> PopupMenu: pass

  ## Returns menu item title.
  func get_menu_title(menu: int) -> String: pass

  ## Returns menu item tooltip.
  func get_menu_tooltip(menu: int) -> String: pass

  ## Returns `true` if the menu item is disabled.
  func is_menu_disabled(menu: int) -> bool: pass

  ## Returns `true` if the menu item is hidden.
  func is_menu_hidden(menu: int) -> bool: pass

  ## Returns `true` if the current system's global menu is supported and used by this `MenuBar`.
  func is_native_menu() -> bool: pass

  ## If `true`, shortcuts are disabled and cannot be used to trigger the button.
  func set_disable_shortcuts(disabled: bool) -> void: pass

  ## If `true`, menu item is disabled.
  func set_menu_disabled(menu: int, disabled: bool) -> void: pass

  ## If `true`, menu item is hidden.
  func set_menu_hidden(menu: int, hidden: bool) -> void: pass

  ## Sets menu item title.
  func set_menu_title(menu: int, title: String) -> void: pass

  ## Sets menu item tooltip.
  func set_menu_tooltip(menu: int, tooltip: String) -> void: pass

  ## Flat `MenuBar` don't display item decoration.
  var flat: bool

  ## Overrides `Control.focus_mode` on `MenuBar`. Defaults to `3`.
  var focus_mode: int

  ## Language code used for line-breaking and text shaping algorithms. If left empty, the current locale is used instead.
  var language: String

  ## If `true`, `MenuBar` will use system global menu when supported.
  var prefer_global_menu: bool

  ## Position order in the global menu to insert `MenuBar` items at. All menu items in the `MenuBar` are always inserted as a continuous range. Menus with lower `start_index` are inserted first. Menus with `start_index` equal to `-1` are inserted last.
  var start_index: int

  ## If `true`, when the cursor hovers above menu item, it will close the current `PopupMenu` and open the other one.
  var switch_on_hover: bool

  ## Base text writing direction.
  var text_direction: int
