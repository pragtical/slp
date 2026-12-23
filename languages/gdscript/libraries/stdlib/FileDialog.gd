## A dialog for selecting files or directories in the filesystem.
class FileDialog extends ConfirmationDialog:

  ## Adds a comma-separated file extension `filter` and comma-separated MIME type `mime_type` option to the `FileDialog` with an optional `description`, which restricts what files can be picked.
  func add_filter(filter: String, description: String = "", mime_type: String = "") -> void: pass

  ## Adds an additional `OptionButton` to the file dialog. If `values` is empty, a `CheckBox` is added instead.
  func add_option(name: String, values: PackedStringArray, default_value_index: int) -> void: pass

  ## Clear the filter for file names.
  func clear_filename_filter() -> void: pass

  ## Clear all the added filters in the dialog.
  func clear_filters() -> void: pass

  ## Clear all currently selected items in the dialog.
  func deselect_all() -> void: pass

  ## Returns the list of favorite directories, which is shared by all `FileDialog` nodes. Useful to store the list of favorites between project sessions. This method can be called only from the main thread.
  static func get_favorite_list() -> PackedStringArray: pass

  ## Returns the LineEdit for the selected file.
  func get_line_edit() -> LineEdit: pass

  ## Returns the default value index of the `OptionButton` or `CheckBox` with index `option`.
  func get_option_default(option: int) -> int: pass

  ## Returns the name of the `OptionButton` or `CheckBox` with index `option`.
  func get_option_name(option: int) -> String: pass

  ## Returns an array of values of the `OptionButton` with index `option`.
  func get_option_values(option: int) -> PackedStringArray: pass

  ## Returns the list of recent directories, which is shared by all `FileDialog` nodes. Useful to store the list of recents between project sessions. This method can be called only from the main thread.
  static func get_recent_list() -> PackedStringArray: pass

  ## Returns a `Dictionary` with the selected values of the additional `OptionButton`s and/or `CheckBox`es. `Dictionary` keys are names and values are selected value indices.
  func get_selected_options() -> Dictionary: pass

  ## Returns the vertical box container of the dialog, custom controls can be added to it.
  func get_vbox() -> VBoxContainer: pass

  ## Invalidates and updates this dialog's content list.
  func invalidate() -> void: pass

  ## Returns `true` if the provided `flag` is enabled.
  func is_customization_flag_enabled(flag: int) -> bool: pass

  ## Shows the `FileDialog` using the default size and position for file dialogs, and selects the file name if there is a current file.
  func popup_file_dialog() -> void: pass

  ## Sets the specified customization `flag`, allowing to customize the features available in this `FileDialog`.
  func set_customization_flag_enabled(flag: int, enabled: bool) -> void: pass

  ## Sets the list of favorite directories, which is shared by all `FileDialog` nodes. Useful to restore the list of favorites saved with `get_favorite_list`. This method can be called only from the main thread.
  static func set_favorite_list(favorites: PackedStringArray) -> void: pass

  ## Sets the callback used by the `FileDialog` nodes to get a file icon, when `DISPLAY_LIST` mode is used. The callback should take a single `String` argument (file path), and return a `Texture2D`. If an invalid texture is returned, the [theme_item file] icon will be used instead.
  static func set_get_icon_callback(callback: Callable) -> void: pass

  ## Sets the callback used by the `FileDialog` nodes to get a file icon, when `DISPLAY_THUMBNAILS` mode is used. The callback should take a single `String` argument (file path), and return a `Texture2D`. If an invalid texture is returned, the [theme_item file_thumbnail] icon will be used instead.
  static func set_get_thumbnail_callback(callback: Callable) -> void: pass

  ## Sets the default value index of the `OptionButton` or `CheckBox` with index `option`.
  func set_option_default(option: int, default_value_index: int) -> void: pass

  ## Sets the name of the `OptionButton` or `CheckBox` with index `option`.
  func set_option_name(option: int, name: String) -> void: pass

  ## Sets the option values of the `OptionButton` with index `option`.
  func set_option_values(option: int, values: PackedStringArray) -> void: pass

  ## Sets the list of recent directories, which is shared by all `FileDialog` nodes. Useful to restore the list of recents saved with `set_recent_list`. This method can be called only from the main thread.
  static func set_recent_list(recents: PackedStringArray) -> void: pass

  ## Emitted when the user selects a directory.
  signal dir_selected(dir: String)

  ## Emitted when the user selects a file by double-clicking it or pressing the OK button.
  signal file_selected(path: String)

  ## Emitted when the filter for file names changes.
  signal filename_filter_changed(filter: String)

  ## Emitted when the user selects multiple files.
  signal files_selected(paths: PackedStringArray)

  ## The file system access scope.
  var access: int

  ## The current working directory of the file dialog.
  var current_dir: String

  ## The currently selected file of the file dialog.
  var current_file: String

  ## The currently selected file path of the file dialog.
  var current_path: String

  ## If `true`, the context menu will show the "Delete" option, which allows moving files and folders to trash.
  var deleting_enabled: bool

  ## Overrides `AcceptDialog.dialog_hide_on_ok` on `FileDialog`. Defaults to `false`.
  var dialog_hide_on_ok: bool

  ## Display mode of the dialog's file list.
  var display_mode: int

  ## If `true`, shows the drive select dropdown next to the current path.
  var drive_selector_enabled: bool

  ## If `true`, shows the toggle favorite button and favorite list on the left side of the dialog.
  var favorites_enabled: bool

  ## If `true`, shows the toggle file filter button.
  var file_filter_toggle_enabled: bool

  ## The dialog's open or save mode, which affects the selection behavior.
  var file_mode: int

  ## If `true`, shows the file sorting options button.
  var file_sort_options_enabled: bool

  ## The filter for file names (case-insensitive). When set to a non-empty string, only files that contains the substring will be shown. `filename_filter` can be edited by the user with the filter button at the top of the file dialog.
  var filename_filter: String

  ## The available file type filters. Each filter string in the array should be formatted like this: `*.png,*.jpg,*.jpeg;Image Files;image/png,image/jpeg`. The description text of the filter is optional and can be omitted. Both file extensions and MIME type should be always set.
  var filters: PackedStringArray

  ## If `true`, shows the file extension filter dropdown next to the file name.
  var filters_enabled: bool

  ## If `true`, shows the button for creating new directories (when using `FILE_MODE_OPEN_DIR`, `FILE_MODE_OPEN_ANY`, or `FILE_MODE_SAVE_FILE`), and the context menu will have the "New Folder..." option.
  var folder_creation_enabled: bool

  ## If `true`, shows the toggle hidden files button.
  var hidden_files_toggle_enabled: bool

  ## If `true`, shows the layout switch buttons (list/thumbnails).
  var layout_toggle_enabled: bool

  ## Has no effect and always equals to `true`.
  var mode_overrides_title: bool

  ## If `true`, shows the go back/forward buttons on the toolbar.
  var navigation_buttons_enabled: bool

  ## The number of additional `OptionButton`s and `CheckBox`es in the dialog.
  var option_count: int

  ## The default value for the option at `index`.
  var option_{index}/default: int

  ## The name of the option at `index`.
  var option_{index}/name: String

  ## The list of values for the option at `index`.
  var option_{index}/values: PackedStringArray

  ## If `true`, the `FileDialog` will warn the user before overwriting files in save mode.
  var overwrite_warning_enabled: bool

  ## If `true`, shows the recent directories list on the left side of the dialog.
  var recent_list_enabled: bool

  ## If non-empty, the given sub-folder will be "root" of this `FileDialog`, i.e. user won't be able to go to its parent directory.
  var root_subfolder: String

  ## If `true`, the dialog will show hidden files.
  var show_hidden_files: bool

  ## Overrides `Window.size` on `FileDialog`. Defaults to `Vector2i(640, 360)`.
  var size: Vector2i

  ## If `true`, and if supported by the current `DisplayServer`, OS native dialog will be used instead of custom one.
  var use_native_dialog: bool

  ## The dialog allows selecting one, and only one file.
  const FILE_MODE_OPEN_FILE = 0

  ## The dialog allows selecting multiple files.
  const FILE_MODE_OPEN_FILES = 1

  ## The dialog only allows selecting a directory, disallowing the selection of any file.
  const FILE_MODE_OPEN_DIR = 2

  ## The dialog allows selecting one file or directory.
  const FILE_MODE_OPEN_ANY = 3

  ## The dialog will warn when a file exists.
  const FILE_MODE_SAVE_FILE = 4

  ## The dialog only allows accessing files under the `Resource` path (`res://`).
  const ACCESS_RESOURCES = 0

  ## The dialog only allows accessing files under user data path (`user://`).
  const ACCESS_USERDATA = 1

  ## The dialog allows accessing files on the whole file system.
  const ACCESS_FILESYSTEM = 2

  ## The dialog displays files as a grid of thumbnails. Use [theme_item thumbnail_size] to adjust their size.
  const DISPLAY_THUMBNAILS = 0

  ## The dialog displays files as a list of filenames.
  const DISPLAY_LIST = 1

  ## If enabled, shows the toggle hidden files button.
  const CUSTOMIZATION_HIDDEN_FILES = 0

  ## If enabled, shows the button for creating new directories (when using `FILE_MODE_OPEN_DIR`, `FILE_MODE_OPEN_ANY`, or `FILE_MODE_SAVE_FILE`).
  const CUSTOMIZATION_CREATE_FOLDER = 1

  ## If enabled, shows the toggle file filter button.
  const CUSTOMIZATION_FILE_FILTER = 2

  ## If enabled, shows the file sorting options button.
  const CUSTOMIZATION_FILE_SORT = 3

  ## If enabled, shows the toggle favorite button and favorite list on the left side of the dialog.
  const CUSTOMIZATION_FAVORITES = 4

  ## If enabled, shows the recent directories list on the left side of the dialog.
  const CUSTOMIZATION_RECENT = 5

  ## If enabled, shows the layout switch buttons (list/thumbnails).
  const CUSTOMIZATION_LAYOUT = 6

  ## If enabled, the `FileDialog` will warn the user before overwriting files in save mode.
  const CUSTOMIZATION_OVERWRITE_WARNING = 7

  ## If enabled, the context menu will show the "Delete" option, which allows moving files and folders to trash.
  const CUSTOMIZATION_DELETE = 8

  ## If enabled, shows the go back/forward buttons on the toolbar.
  const CUSTOMIZATION_NAVIGATION_BUTTONS = 9

  ## If enabled, shows the drive select dropdown next to the current path.
  const CUSTOMIZATION_DRIVE_SELECTOR = 10

  ## If enabled, shows the file extension filter dropdown next to the file name.
  const CUSTOMIZATION_FILTERS = 11
