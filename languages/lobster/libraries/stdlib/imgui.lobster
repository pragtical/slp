// Call `im.init(dark_style: bool = false, flags: int = 0, rounding: float = 0.000000, border: float = 0.000000)` from the imgui built-ins.
def im.init(dark_style: bool = false, flags: int = 0, rounding: float = 0.000000, border: float = 0.000000):

// not required to be called, this is done automatically, but useful if you want to call im.init again
def im.cleanup():

// glyph_ranges will activate additional unicode ranges to be rasterized, and can be Default (most European languages), SimplifiedChinese, Chinese, Japanese, Korean, Cyrillic, Thai, Vietnamese, Greek, ..
def im.add_font(font_path: string, size: float, glyph_ranges: string = nil) -> int:

// allows you to restart your add_font calls
def im.clear_fonts():

// Call `im.set_style_color(i: int, color: float4)` from the imgui built-ins.
def im.set_style_color(i: int, color: float4):

// Call `im.set_style_spacing(spacing: float2)` from the imgui built-ins.
def im.set_style_spacing(spacing: float2):

// Call `im.set_style_inner_spacing(spacing: float2)` from the imgui built-ins.
def im.set_style_inner_spacing(spacing: float2):

// Call `im.set_style_window_padding(spacing: float2)` from the imgui built-ins.
def im.set_style_window_padding(spacing: float2):

// Call `im.set_style_frame_padding(spacing: float2)` from the imgui built-ins.
def im.set_style_frame_padding(spacing: float2):

// Call `im.set_style_tabs_extra_padding(spacing: float2)` from the imgui built-ins.
def im.set_style_tabs_extra_padding(spacing: float2):

// (use im.frame instead)
def im.frame_start():

// Call `im.frame_end()` from the imgui built-ins.
def im.frame_end():

// Call `im.dockspace_over_viewport()` from the imgui built-ins.
def im.dockspace_over_viewport():

// Call `im.window_demo()` from the imgui built-ins.
def im.window_demo() -> int:

// (use im.window instead)
def im.window_start(title: string, flags: int, dock: int) -> int:

// Call `im.window_end()` from the imgui built-ins.
def im.window_end():

// size in pixels
def im.next_window_size(size: float2, cond: int):

// pos in pixels, pivot values 0..1 relative to pos
def im.next_window_pos(pos: float2, pivot: float2, cond: int):

// Call `im.button(label: string, size: float2 = nil)` from the imgui built-ins.
def im.button(label: string, size: float2 = nil) -> int:

// Call `im.button_small(label: string)` from the imgui built-ins.
def im.button_small(label: string) -> int:

// Call `im.selectable(label: string, selected: bool = false)` from the imgui built-ins.
def im.selectable(label: string, selected: bool = false) -> int:

// Call `im.same_line()` from the imgui built-ins.
def im.same_line():

// Call `im.new_line()` from the imgui built-ins.
def im.new_line():

// Call `im.separator()` from the imgui built-ins.
def im.separator():

// Call `im.spacing()` from the imgui built-ins.
def im.spacing():

// returns true if the last item was made inactive and made a value change when it was active
def im.is_item_deactivated_after_edit() -> int:

// returns true if the last item is focused
def im.is_item_focused() -> int:

// sets the last item created to have focus
def im.set_item_default_focus():

// sets the last item to have keyboard focus
def im.set_keyboard_focus_here():

// get the y scroll amount in the range [0, get_scroll_max_y()]
def im.get_scroll_y() -> float:

// get the maximum y scroll amount
def im.get_scroll_max_y() -> float:

// scroll the pane in the X dimension so the imgui cursor is visible. Use 0.5 to center the pane on the item
def im.set_scroll_here_x(center_x_ratio: float):

// scroll the pane in the Y dimension so the imgui cursor is visible. Use 0.5 to center the pane on the item
def im.set_scroll_here_y(center_y_ratio: float):

// returns true if imgui wants to capture the mouse
def im.want_capture_mouse() -> int:

// returns the status of the shift, ctrl and alt keys
def im.get_modifiers() -> int, int, int:

// Call `im.get_layout_pos()` from the imgui built-ins.
def im.get_layout_pos() -> float2:

// Call `im.set_layout_pos(pos: float2)` from the imgui built-ins.
def im.set_layout_pos(pos: float2):

// Call `im.get_layout_screen_pos()` from the imgui built-ins.
def im.get_layout_screen_pos() -> float2:

// Call `im.set_layout_screen_pos(pos: float2)` from the imgui built-ins.
def im.set_layout_screen_pos(pos: float2):

// returns the amount of space left in the current region from the cursor pos
def im.get_content_region_avail() -> float2:

// returns the amount of space used by the given text in the current font
def im.calc_text_size(text: string) -> float2:

// returns the wrap point of the given text in the current font. If width is 0 then use the current region's available width
def im.calc_word_wrap_position(text: string, width: float) -> int:

// returns the width of an item given the current cursor position
def im.calc_item_width() -> float:

// returns whether the given mouse button was clicked anywhere
def im.mouse_clicked(button: int) -> int:

// Call `im.text(label: string)` from the imgui built-ins.
def im.text(label: string):

// Call `im.text_wrapped(label: string)` from the imgui built-ins.
def im.text_wrapped(label: string):

// Call `im.text_bullet(label: string)` from the imgui built-ins.
def im.text_bullet(label: string):

// Call `im.text_markdown(text: string)` from the imgui built-ins.
def im.text_markdown(text: string):

// (use im.indent instead)
def im.indent_start(amount: float):

// Call `im.indent_end()` from the imgui built-ins.
def im.indent_end():

// (use im.font instead)
def im.font_start(font_idx: int):

// Call `im.font_end()` from the imgui built-ins.
def im.font_end():

// (use im.font_size instead)
def im.font_size_start(size: float):

// Call `im.font_size_end()` from the imgui built-ins.
def im.font_size_end():

// (use im.color instead)
def im.color_start(color: float4):

// Call `im.color_end()` from the imgui built-ins.
def im.color_end():

// Call `im.tooltip(label: string)` from the imgui built-ins.
def im.tooltip(label: string):

// (use im.tooltip_multi instead)
def im.tooltip_multi_start() -> int:

// Call `im.tooltip_multi_end()` from the imgui built-ins.
def im.tooltip_multi_end():

// Call `im.tooltip_style(font_size: float, frame_size: float2)` from the imgui built-ins.
def im.tooltip_style(font_size: float, frame_size: float2):

// Call `im.checkbox(label: string, bool: int)` from the imgui built-ins.
def im.checkbox(label: string, bool: int) -> int:

// Call `im.input_text(label: string, str: string)` from the imgui built-ins.
def im.input_text(label: string, str: string) -> string:

// Call `im.input_text(label: string, str: string, flags: int)` from the imgui built-ins.
def im.input_text(label: string, str: string, flags: int) -> string, int:

// Call `im.input_text_multi_line(label: string, str: string, num_lines: int, flags: int = 0)` from the imgui built-ins.
def im.input_text_multi_line(label: string, str: string, num_lines: int, flags: int = 0) -> string:

// Call `im.input_int(label: string, val: int, min: int, max: int)` from the imgui built-ins.
def im.input_int(label: string, val: int, min: int, max: int) -> int:

// Call `im.input_int(label: string, val: int)` from the imgui built-ins.
def im.input_int(label: string, val: int) -> int:

// Call `im.input_float(label: string, val: float)` from the imgui built-ins.
def im.input_float(label: string, val: float) -> float:

// active to select which one is activated, -2 for last frame's selection or 0
def im.radio(labels: [string], active: int, horiz: int) -> int:

// display progress bar filled up to the given fraction. size.x < 0 to use all available space, size.x > 0 for a specific pixel width
def im.progress_bar(fraction: float, size: float2, overlay: string):

// active to select which one is activated, -2 for last frame's selection or 0
def im.combo(label: string, labels: [string], active: int) -> int:

// active to select which one is activated, -1 for no initial selection, -2 for last frame's selection or none
def im.listbox(label: string, labels: [string], active: int, height: int) -> int:

// Call `im.sliderint(label: string, i: int, min: int, max: int)` from the imgui built-ins.
def im.sliderint(label: string, i: int, min: int, max: int) -> int:

// Call `im.sliderfloat(label: string, f: float, min: float, max: float)` from the imgui built-ins.
def im.sliderfloat(label: string, f: float, min: float, max: float) -> float:

// Call `im.sliderint2(label: string, I2: int2, min: int, max: int)` from the imgui built-ins.
def im.sliderint2(label: string, I2: int2, min: int, max: int) -> int2:

// Call `im.sliderint3(label: string, I3: int3, min: int, max: int)` from the imgui built-ins.
def im.sliderint3(label: string, I3: int3, min: int, max: int) -> int3:

// Call `im.sliderint4(label: string, I4: int4, min: int, max: int)` from the imgui built-ins.
def im.sliderint4(label: string, I4: int4, min: int, max: int) -> int4:

// Call `im.sliderfloat2(label: string, F2: float2, min: float, max: float)` from the imgui built-ins.
def im.sliderfloat2(label: string, F2: float2, min: float, max: float) -> float2:

// Call `im.sliderfloat3(label: string, F3: float3, min: float, max: float)` from the imgui built-ins.
def im.sliderfloat3(label: string, F3: float3, min: float, max: float) -> float3:

// Call `im.sliderfloat4(label: string, F4: float4, min: float, max: float)` from the imgui built-ins.
def im.sliderfloat4(label: string, F4: float4, min: float, max: float) -> float4:

// Call `im.coloredit(label: string, color: float3)` from the imgui built-ins.
def im.coloredit(label: string, color: float3) -> any:

// Call `im.coloredit(label: string, color: float4)` from the imgui built-ins.
def im.coloredit(label: string, color: float4) -> any:

// Call `im.image(tex: resource<texture>, size: float2, flip: bool = false)` from the imgui built-ins.
def im.image(tex: resource<texture>, size: float2, flip: bool = false):

// Call `im.image_button(label: string, tex: resource<texture>, size: float2, bgcol: float4 = nil, flip: bool = false)` from the imgui built-ins.
def im.image_button(label: string, tex: resource<texture>, size: float2, bgcol: float4 = nil, flip: bool = false) -> int:

// Call `im.image_mouseclick(tex: resource<texture>, size: float2)` from the imgui built-ins.
def im.image_mouseclick(tex: resource<texture>, size: float2) -> float2, int:

// Call `im.rect(min: float2, max: float2, color: float4, rounding: float, thickness: float)` from the imgui built-ins.
def im.rect(min: float2, max: float2, color: float4, rounding: float, thickness: float):

// Call `im.rect_filled(min: float2, max: float2, color: float4, rounding: float)` from the imgui built-ins.
def im.rect_filled(min: float2, max: float2, color: float4, rounding: float):

// Set the open state of the next treenode
def im.set_next_item_open(is_open: bool, cond: int):

// (use im.treenode instead)
def im.treenode_start(label: string, flags: int) -> int:

// Call `im.treenode_end(flags: int)` from the imgui built-ins.
def im.treenode_end(flags: int):

// (use im.tab_bar instead)
def im.tab_bar_start(label: string) -> int:

// Call `im.tab_bar_end()` from the imgui built-ins.
def im.tab_bar_end():

// call before any tabs to make a tab other than the first selected
def im.tab_select(label: string):

// (use im.tab instead)
def im.tab_start(label: string, flags: int) -> int:

// Call `im.tab_end()` from the imgui built-ins.
def im.tab_end():

// (use im.menu_bar instead)
def im.menu_bar_start(main: bool) -> int:

// Call `im.menu_bar_end(main: bool)` from the imgui built-ins.
def im.menu_bar_end(main: bool):

// (use im.menu instead)
def im.menu_start(label: string, disabled: bool = false) -> int:

// Call `im.menu_end()` from the imgui built-ins.
def im.menu_end():

// Call `im.menu_item(label: string, shortcut: string = nil, disabled: bool = false)` from the imgui built-ins.
def im.menu_item(label: string, shortcut: string = nil, disabled: bool = false) -> int:

// Call `im.menu_item_toggle(label: string, selected: bool = false, disabled: bool = false)` from the imgui built-ins.
def im.menu_item_toggle(label: string, selected: bool = false, disabled: bool = false) -> int:

// an invisble group around some widgets, useful to ensure these widgets are unique (if they have the same label as widgets in another group that has a different group label). Use im.id instead
def im.id_start(label: string):

// (integer version)
def im.id_start(label: int):

// (reference version)
def im.id_start(label: any):

// Call `im.id_end()` from the imgui built-ins.
def im.id_end():

// create a self-contained scrolling/clipping region with a window. use im.child instead
def im.child_start(title: string, size: float2, flags: int) -> int:

// Call `im.child_end()` from the imgui built-ins.
def im.child_end():

// lock the horizontal starting position, and capture all contained widgets into one item. Use im.group instead
def im.group_start():

// Call `im.group_end()` from the imgui built-ins.
def im.group_end():

// (use im.popup instead)
def im.popup_start(label: string, winflags: int, rmbprevitem: bool = false) -> int:

// (use im.popup_modal instead)
def im.popup_modal_start(label: string, winflags: int) -> int:

// Call `im.popup_end()` from the imgui built-ins.
def im.popup_end():

// Call `im.popup_open(label: string)` from the imgui built-ins.
def im.popup_open(label: string):

// Call `im.close_current_popup()` from the imgui built-ins.
def im.close_current_popup():

// (use im.disabled instead)
def im.disabled_start(disabled: bool):

// Call `im.disabled_end()` from the imgui built-ins.
def im.disabled_end():

// (use im.button_repeat instead)
def im.button_repeat_start(repeat: bool):

// Call `im.button_repeat_end()` from the imgui built-ins.
def im.button_repeat_end():

// add a dummy item of a given size
def im.dummy(size: float2):

// (use im.drag_drop_source instead)
def im.drag_drop_source_start(flags: int) -> int:

// Call `im.drag_drop_source_end()` from the imgui built-ins.
def im.drag_drop_source_end():

// Call `im.set_drag_drop_payload(type: string, data: string)` from the imgui built-ins.
def im.set_drag_drop_payload(type: string, data: string):

// (use im.drag_drop_target instead)
def im.drag_drop_target_start() -> int:

// (use im.drag_drop_main_viewport_target instead)
def im.drag_drop_main_viewport_target_start() -> int:

// Call `im.drag_drop_target_end()` from the imgui built-ins.
def im.drag_drop_target_end():

// Call `im.accept_drag_drop_payload(type: string, flags: int)` from the imgui built-ins.
def im.accept_drag_drop_payload(type: string, flags: int) -> string?:

// Sets the width of an item: 0 = default, -1 = use full width without label, any other value is custom width. Use im.width instead
def im.width_start(width: float):

// Call `im.width_end()` from the imgui built-ins.
def im.width_end():

// Call `im.text_table(id: string, num_colums: int, labels: [string])` from the imgui built-ins.
def im.text_table(id: string, num_colums: int, labels: [string]):

// (use im.table instead)
def im.table_start(id: string, num_colums: int, flags: int) -> int:

// (use im.table instead)
def im.table_setup_column(label: string, flags: int, init_width_or_weight: float):

// Call `im.table_headers_row()` from the imgui built-ins.
def im.table_headers_row():

// Call `im.table_next_row()` from the imgui built-ins.
def im.table_next_row():

// Call `im.table_next_column()` from the imgui built-ins.
def im.table_next_column():

// Call `im.table_end()` from the imgui built-ins.
def im.table_end():

// creates a UI for any lobster reference value, and returns the edited version
def im.edit_anything(value: any, label: string = nil) -> any:

// Call `im.graph(label: string, values: [float], ishistogram: int)` from the imgui built-ins.
def im.graph(label: string, values: [float], ishistogram: int):

// Call `im.show_flexbuffer(value: string)` from the imgui built-ins.
def im.show_flexbuffer(value: string):

// shows an automatic editing UI for each global variable in your program
def im.show_vars():

// Call `im.show_engine_stats()` from the imgui built-ins.
def im.show_engine_stats():

// Call `im.show_debug_metrics_window()` from the imgui built-ins.
def im.show_debug_metrics_window():

// Call `im.show_profiling_stats(num: int, histogram: bool)` from the imgui built-ins.
def im.show_profiling_stats(num: int, histogram: bool):

// Call `im.set_style_param_slow(name: string, vals: [float])` from the imgui built-ins.
def im.set_style_param_slow(name: string, vals: [float]):

// Call `im.get_style_param_slow(name: string, vals: [float])` from the imgui built-ins.
def im.get_style_param_slow(name: string, vals: [float]):
