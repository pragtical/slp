## A server interface for screen reader support.
class AccessibilityServer extends Object:

  ## Creates a new, empty accessibility element resource.
  func create_element(window_id: int, role: int) -> RID: pass

  ## Creates a new, empty accessibility sub-element resource. Sub-elements can be used to provide accessibility information for objects which are not `Node`s, such as list items, table cells, or menu items. Sub-elements are freed automatically when the parent element is freed, or can be freed early using the `free_element` method.
  func create_sub_element(parent_rid: RID, role: int, insert_pos: int = -1) -> RID: pass

  ## Creates a new, empty accessibility sub-element from the shaped text buffer. Sub-elements are freed automatically when the parent element is freed, or can be freed early using the `free_element` method.
  func create_sub_text_edit_elements(parent_rid: RID, shaped_text: RID, min_height: float, insert_pos: int = -1, is_last_line: bool = false) -> RID: pass

  ## Returns the metadata of the accessibility element `id`.
  func element_get_meta(id: RID) -> Variant: pass

  ## Sets the metadata of the accessibility element `id` to `meta`.
  func element_set_meta(id: RID, meta: Variant) -> void: pass

  ## Frees the accessibility element `id` created by `create_element`, `create_sub_element`, or `create_sub_text_edit_elements`.
  func free_element(id: RID) -> void: pass

  ## Returns the main accessibility element of the OS native window.
  func get_window_root(window_id: int) -> RID: pass

  ## Returns `true` if `id` is a valid accessibility element.
  func has_element(id: RID) -> bool: pass

  ## Returns `true` if screen reader is support by this implementation.
  func is_supported() -> bool: pass

  ## Sets the window focused state for assistive apps.
  func set_window_focused(window_id: int, focused: bool) -> void: pass

  ## Sets window outer (with decorations) and inner (without decorations) bounds for assistive apps.
  func set_window_rect(window_id: int, rect_out: Rect2, rect_in: Rect2) -> void: pass

  ## Adds a callback for the accessibility action (action which can be performed by using a special screen reader command or buttons on the Braille display), and marks this action as supported. The action callback receives one `Variant` argument, which value depends on action type.
  func update_add_action(id: RID, action: int, callable: Callable) -> void: pass

  ## Adds a child accessibility element.
  func update_add_child(id: RID, child_id: RID) -> void: pass

  ## Adds support for a custom accessibility action. `action_id` is passed as an argument to the callback of `ACTION_CUSTOM` action.
  func update_add_custom_action(id: RID, action_id: int, action_description: String) -> void: pass

  ## Adds an element that is controlled by this element.
  func update_add_related_controls(id: RID, related_id: RID) -> void: pass

  ## Adds an element that describes this element.
  func update_add_related_described_by(id: RID, related_id: RID) -> void: pass

  ## Adds an element that details this element.
  func update_add_related_details(id: RID, related_id: RID) -> void: pass

  ## Adds an element that this element flow into.
  func update_add_related_flow_to(id: RID, related_id: RID) -> void: pass

  ## Adds an element that labels this element.
  func update_add_related_labeled_by(id: RID, related_id: RID) -> void: pass

  ## Adds an element that is part of the same radio group.
  func update_add_related_radio_group(id: RID, related_id: RID) -> void: pass

  ## Adds an element that is an active descendant of this element.
  func update_set_active_descendant(id: RID, other_id: RID) -> void: pass

  ## Sets element background color.
  func update_set_background_color(id: RID, color: Color) -> void: pass

  ## Sets element bounding box, relative to the node position.
  func update_set_bounds(id: RID, rect: Rect2) -> void: pass

  ## Sets element accessibility label for Braille display.
  func update_set_braille_label(id: RID, name: String) -> void: pass

  ## Sets element accessibility role description for Braille display.
  func update_set_braille_role_description(id: RID, description: String) -> void: pass

  ## Sets element checked state.
  func update_set_checked(id: RID, checekd: bool) -> void: pass

  ## Sets element class name.
  func update_set_classname(id: RID, classname: String) -> void: pass

  ## Sets element color value.
  func update_set_color_value(id: RID, color: Color) -> void: pass

  ## Sets element accessibility description.
  func update_set_description(id: RID, description: String) -> void: pass

  ## Sets an element which contains an error message for this element.
  func update_set_error_message(id: RID, other_id: RID) -> void: pass

  ## Sets element accessibility extra information added to the element name.
  func update_set_extra_info(id: RID, name: String) -> void: pass

  ## Sets element flag.
  func update_set_flag(id: RID, flag: int, value: bool) -> void: pass

  ## Sets currently focused element.
  func update_set_focus(id: RID) -> void: pass

  ## Sets element foreground color.
  func update_set_foreground_color(id: RID, color: Color) -> void: pass

  ## Sets target element for the link.
  func update_set_in_page_link_target(id: RID, other_id: RID) -> void: pass

  ## Sets element text language.
  func update_set_language(id: RID, language: String) -> void: pass

  ## Sets number of items in the list.
  func update_set_list_item_count(id: RID, size: int) -> void: pass

  ## Sets list/tree item expanded status.
  func update_set_list_item_expanded(id: RID, expanded: bool) -> void: pass

  ## Sets the position of the element in the list.
  func update_set_list_item_index(id: RID, index: int) -> void: pass

  ## Sets the hierarchical level of the element in the list.
  func update_set_list_item_level(id: RID, level: int) -> void: pass

  ## Sets list/tree item selected status.
  func update_set_list_item_selected(id: RID, selected: bool) -> void: pass

  ## Sets the orientation of the list elements.
  func update_set_list_orientation(id: RID, vertical: bool) -> void: pass

  ## Sets the priority of the live region updates.
  func update_set_live(id: RID, live: int) -> void: pass

  ## Sets the element to be a member of the group.
  func update_set_member_of(id: RID, group_id: RID) -> void: pass

  ## Sets element accessibility name.
  func update_set_name(id: RID, name: String) -> void: pass

  ## Sets next element on the line.
  func update_set_next_on_line(id: RID, other_id: RID) -> void: pass

  ## Sets numeric value jump.
  func update_set_num_jump(id: RID, jump: float) -> void: pass

  ## Sets numeric value range.
  func update_set_num_range(id: RID, min: float, max: float) -> void: pass

  ## Sets numeric value step.
  func update_set_num_step(id: RID, step: float) -> void: pass

  ## Sets numeric value.
  func update_set_num_value(id: RID, position: float) -> void: pass

  ## Sets placeholder text.
  func update_set_placeholder(id: RID, placeholder: String) -> void: pass

  ## Sets popup type for popup buttons.
  func update_set_popup_type(id: RID, popup: int) -> void: pass

  ## Sets previous element on the line.
  func update_set_previous_on_line(id: RID, other_id: RID) -> void: pass

  ## Sets element accessibility role.
  func update_set_role(id: RID, role: int) -> void: pass

  ## Sets element accessibility role description text.
  func update_set_role_description(id: RID, description: String) -> void: pass

  ## Sets scroll bar x position.
  func update_set_scroll_x(id: RID, position: float) -> void: pass

  ## Sets scroll bar x range.
  func update_set_scroll_x_range(id: RID, min: float, max: float) -> void: pass

  ## Sets scroll bar y position.
  func update_set_scroll_y(id: RID, position: float) -> void: pass

  ## Sets scroll bar y range.
  func update_set_scroll_y_range(id: RID, min: float, max: float) -> void: pass

  ## Sets the list of keyboard shortcuts used by element.
  func update_set_shortcut(id: RID, shortcut: String) -> void: pass

  ## Sets human-readable description of the current checked state.
  func update_set_state_description(id: RID, description: String) -> void: pass

  ## Sets cell position in the table.
  func update_set_table_cell_position(id: RID, row_index: int, column_index: int) -> void: pass

  ## Sets cell row/column span.
  func update_set_table_cell_span(id: RID, row_span: int, column_span: int) -> void: pass

  ## Sets number of columns in the table.
  func update_set_table_column_count(id: RID, count: int) -> void: pass

  ## Sets position of the column.
  func update_set_table_column_index(id: RID, index: int) -> void: pass

  ## Sets number of rows in the table.
  func update_set_table_row_count(id: RID, count: int) -> void: pass

  ## Sets position of the row in the table.
  func update_set_table_row_index(id: RID, index: int) -> void: pass

  ## Sets element text alignment.
  func update_set_text_align(id: RID, align: int) -> void: pass

  ## Sets text underline/overline/strikethrough.
  func update_set_text_decorations(id: RID, underline: bool, strikethrough: bool, overline: bool, color: Color = Color(0, 0, 0, 1)) -> void: pass

  ## Sets text orientation.
  func update_set_text_orientation(id: RID, vertical: bool) -> void: pass

  ## Sets text selection to the text field. `text_start_id` and `text_end_id` should be elements created by `create_sub_text_edit_elements`. Character offsets are relative to the corresponding element.
  func update_set_text_selection(id: RID, text_start_id: RID, start_char: int, text_end_id: RID, end_char: int) -> void: pass

  ## Sets tooltip text.
  func update_set_tooltip(id: RID, tooltip: String) -> void: pass

  ## Sets element 2D transform.
  func update_set_transform(id: RID, transform: Transform2D) -> void: pass

  ## Sets link URL.
  func update_set_url(id: RID, url: String) -> void: pass

  ## Sets element text value.
  func update_set_value(id: RID, value: String) -> void: pass

  ## Unknown or custom role.
  const ROLE_UNKNOWN = 0

  ## Default dialog button element.
  const ROLE_DEFAULT_BUTTON = 1

  ## Audio player element.
  const ROLE_AUDIO = 2

  ## Video player element.
  const ROLE_VIDEO = 3

  ## Non-editable text label.
  const ROLE_STATIC_TEXT = 4

  ## Container element. Elements with this role are used for internal structure and ignored by screen readers.
  const ROLE_CONTAINER = 5

  ## Panel container element.
  const ROLE_PANEL = 6

  ## Button element.
  const ROLE_BUTTON = 7

  ## Link element.
  const ROLE_LINK = 8

  ## Check box element.
  const ROLE_CHECK_BOX = 9

  ## Radio button element.
  const ROLE_RADIO_BUTTON = 10

  ## Check button element.
  const ROLE_CHECK_BUTTON = 11

  ## Scroll bar element.
  const ROLE_SCROLL_BAR = 12

  ## Scroll container element.
  const ROLE_SCROLL_VIEW = 13

  ## Container splitter handle element.
  const ROLE_SPLITTER = 14

  ## Slider element.
  const ROLE_SLIDER = 15

  ## Spin box element.
  const ROLE_SPIN_BUTTON = 16

  ## Progress indicator element.
  const ROLE_PROGRESS_INDICATOR = 17

  ## Editable text field element.
  const ROLE_TEXT_FIELD = 18

  ## Multiline editable text field element.
  const ROLE_MULTILINE_TEXT_FIELD = 19

  ## Color picker element.
  const ROLE_COLOR_PICKER = 20

  ## Table element.
  const ROLE_TABLE = 21

  ## Table/tree cell element.
  const ROLE_CELL = 22

  ## Table/tree row element.
  const ROLE_ROW = 23

  ## Table/tree row group element.
  const ROLE_ROW_GROUP = 24

  ## Table/tree row header element.
  const ROLE_ROW_HEADER = 25

  ## Table/tree column header element.
  const ROLE_COLUMN_HEADER = 26

  ## Tree view element.
  const ROLE_TREE = 27

  ## Tree view item element.
  const ROLE_TREE_ITEM = 28

  ## List element.
  const ROLE_LIST = 29

  ## List item element.
  const ROLE_LIST_ITEM = 30

  ## List view element.
  const ROLE_LIST_BOX = 31

  ## List view item element.
  const ROLE_LIST_BOX_OPTION = 32

  ## Tab bar element.
  const ROLE_TAB_BAR = 33

  ## Tab bar item element.
  const ROLE_TAB = 34

  ## Tab panel element.
  const ROLE_TAB_PANEL = 35

  ## Menu bar element.
  const ROLE_MENU_BAR = 36

  ## Popup menu element.
  const ROLE_MENU = 37

  ## Popup menu item element.
  const ROLE_MENU_ITEM = 38

  ## Popup menu check button item element.
  const ROLE_MENU_ITEM_CHECK_BOX = 39

  ## Popup menu radio button item element.
  const ROLE_MENU_ITEM_RADIO = 40

  ## Image element.
  const ROLE_IMAGE = 41

  ## Window element.
  const ROLE_WINDOW = 42

  ## Embedded window title bar element.
  const ROLE_TITLE_BAR = 43

  ## Dialog window element.
  const ROLE_DIALOG = 44

  ## Tooltip element.
  const ROLE_TOOLTIP = 45

  ## Region/landmark element. Screen readers can navigate between regions using landmark navigation.
  const ROLE_REGION = 46

  ## Unifor text run.
  const ROLE_TEXT_RUN = 47

  ## Popup menu.
  const POPUP_MENU = 0

  ## Popup list.
  const POPUP_LIST = 1

  ## Popup tree view.
  const POPUP_TREE = 2

  ## Popup dialog.
  const POPUP_DIALOG = 3

  ## Element is hidden for accessibility tools.
  const FLAG_HIDDEN = 0

  ## Element supports multiple item selection.
  const FLAG_MULTISELECTABLE = 1

  ## Element require user input.
  const FLAG_REQUIRED = 2

  ## Element is a visited link.
  const FLAG_VISITED = 3

  ## Element content is not ready (e.g. loading).
  const FLAG_BUSY = 4

  ## Element is modal window.
  const FLAG_MODAL = 5

  ## Element allows touches to be passed through when a screen reader is in touch exploration mode.
  const FLAG_TOUCH_PASSTHROUGH = 6

  ## Element is text field with selectable but read-only text.
  const FLAG_READONLY = 7

  ## Element is disabled.
  const FLAG_DISABLED = 8

  ## Element clips children.
  const FLAG_CLIPS_CHILDREN = 9

  ## Single click action, callback argument is not set.
  const ACTION_CLICK = 0

  ## Focus action, callback argument is not set.
  const ACTION_FOCUS = 1

  ## Blur action, callback argument is not set.
  const ACTION_BLUR = 2

  ## Collapse action, callback argument is not set.
  const ACTION_COLLAPSE = 3

  ## Expand action, callback argument is not set.
  const ACTION_EXPAND = 4

  ## Decrement action, callback argument is not set.
  const ACTION_DECREMENT = 5

  ## Increment action, callback argument is not set.
  const ACTION_INCREMENT = 6

  ## Hide tooltip action, callback argument is not set.
  const ACTION_HIDE_TOOLTIP = 7

  ## Show tooltip action, callback argument is not set.
  const ACTION_SHOW_TOOLTIP = 8

  ## Set text selection action, callback argument is set to `Dictionary` with the following keys:
  const ACTION_SET_TEXT_SELECTION = 9

  ## Replace text action, callback argument is set to `String` with the replacement text.
  const ACTION_REPLACE_SELECTED_TEXT = 10

  ## Scroll backward action, callback argument is not set.
  const ACTION_SCROLL_BACKWARD = 11

  ## Scroll down action, callback argument is set to `AccessibilityScrollUnit`.
  const ACTION_SCROLL_DOWN = 12

  ## Scroll forward action, callback argument is not set.
  const ACTION_SCROLL_FORWARD = 13

  ## Scroll left action, callback argument is set to `AccessibilityScrollUnit`.
  const ACTION_SCROLL_LEFT = 14

  ## Scroll right action, callback argument is set to `AccessibilityScrollUnit`.
  const ACTION_SCROLL_RIGHT = 15

  ## Scroll up action, callback argument is set to `AccessibilityScrollUnit`.
  const ACTION_SCROLL_UP = 16

  ## Scroll into view action, callback argument is set to `AccessibilityScrollHint`.
  const ACTION_SCROLL_INTO_VIEW = 17

  ## Scroll to point action, callback argument is set to `Vector2` with the relative point coordinates.
  const ACTION_SCROLL_TO_POINT = 18

  ## Set scroll offset action, callback argument is set to `Vector2` with the scroll offset.
  const ACTION_SET_SCROLL_OFFSET = 19

  ## Set value action, callback argument is set to `String` or number with the new value.
  const ACTION_SET_VALUE = 20

  ## Show context menu action, callback argument is not set.
  const ACTION_SHOW_CONTEXT_MENU = 21

  ## Custom action, callback argument is set to the integer action ID.
  const ACTION_CUSTOM = 22

  ## Indicates that updates to the live region should not be presented.
  const LIVE_OFF = 0

  ## Indicates that updates to the live region should be presented at the next opportunity (for example at the end of speaking the current sentence).
  const LIVE_POLITE = 1

  ## Indicates that updates to the live region have the highest priority and should be presented immediately.
  const LIVE_ASSERTIVE = 2

  ## The amount by which to scroll. A single item of a list, line of text.
  const SCROLL_UNIT_ITEM = 0

  ## The amount by which to scroll. A single page.
  const SCROLL_UNIT_PAGE = 1

  ## A preferred position for the node scrolled into view. Top-left edge of the scroll container.
  const SCROLL_HINT_TOP_LEFT = 0

  ## A preferred position for the node scrolled into view. Bottom-right edge of the scroll container.
  const SCROLL_HINT_BOTTOM_RIGHT = 1

  ## A preferred position for the node scrolled into view. Top edge of the scroll container.
  const SCROLL_HINT_TOP_EDGE = 2

  ## A preferred position for the node scrolled into view. Bottom edge of the scroll container.
  const SCROLL_HINT_BOTTOM_EDGE = 3

  ## A preferred position for the node scrolled into view. Left edge of the scroll container.
  const SCROLL_HINT_LEFT_EDGE = 4

  ## A preferred position for the node scrolled into view. Right edge of the scroll container.
  const SCROLL_HINT_RIGHT_EDGE = 5
