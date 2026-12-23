import "core:sys/wasm/js"

// Use `import "core:sys/wasm/js"` for JS support. The module provides `add_custom_event_listener`, `add_document_event_listener`, `add_event_listener` and `add_window_event_listener`.
package wasm_js_interface
  // Add custom event listener for `sys.wasm.js`. Usage: `wasm_js_interface.add_custom_event_listener(id, name, user_data, callback, use_capture)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/wasm/js/events.odin#L409)
  add_custom_event_listener :: proc(id: string, name: string, user_data: rawptr, callback: proc(e: Event), use_capture := false) -> bool
  // Add document event listener for `sys.wasm.js`. Usage: `wasm_js_interface.add_document_event_listener(kind, user_data, callback, use_capture)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/wasm/js/events.odin#L376)
  add_document_event_listener :: proc(kind: Event_Kind, user_data: rawptr, callback: proc(e: Event), use_capture := false) -> bool
  // Add event listener for `sys.wasm.js`. Usage: `wasm_js_interface.add_event_listener(id, kind, user_data, callback, use_capture)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/wasm/js/events.odin#L339)
  add_event_listener :: proc(id: string, kind: Event_Kind, user_data: rawptr, callback: proc(e: Event), use_capture := false) -> bool
  // Add window event listener for `sys.wasm.js`. Usage: `wasm_js_interface.add_window_event_listener(kind, user_data, callback, use_capture)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/wasm/js/events.odin#L358)
  add_window_event_listener :: proc(kind: Event_Kind, user_data: rawptr, callback: proc(e: Event), use_capture := false) -> bool
  // Do event callback for `sys.wasm.js`. Usage: `wasm_js_interface.do_event_callback(user_data, callback)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/wasm/js/events.odin#L448)
  do_event_callback :: proc(user_data: rawptr, callback: proc(e: Event))
  // Read bounding client rect for `wasm_js_interface`.
  get_bounding_client_rect :: proc(id: string) -> (rect: Rect)
  // Read element key string for `wasm_js_interface`.
  get_element_key_string :: proc(id: string, key: string, buf: []byte) -> string
  // Read element minimum maximum for `wasm_js_interface`.
  get_element_min_max :: proc(id: string) -> (min, max: f64)
  // Read element value string for `wasm_js_interface`.
  get_element_value_string :: proc(id: string, buf: []byte) -> string
  // Read gamepad state for `wasm_js_interface`.
  get_gamepad_state :: proc(index: int, s: ^Gamepad_State) -> bool
  // Page alloc for `sys.wasm.js`. Delegates to `panic("vendor:wasm/js not supported on non-js targets")`. Inspect `err` before consuming the other returned values. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/wasm/js/memory_all_targets.odin#L7)
  page_alloc :: proc(page_count: int) -> (data: []byte, err: runtime.Allocator_Error)
  // Page allocator for `sys.wasm.js`. Delegates to `panic("vendor:wasm/js not supported on non-js targets")`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/wasm/js/memory_all_targets.odin#L11)
  page_allocator :: proc() -> runtime.Allocator
  // Remove custom event listener for `sys.wasm.js`. Usage: `wasm_js_interface.remove_custom_event_listener(id, name, user_data, callback, use_capture)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/wasm/js/events.odin#L417)
  remove_custom_event_listener :: proc(id: string, name: string, user_data: rawptr, callback: proc(e: Event), use_capture := false) -> bool
  // Remove document event listener for `sys.wasm.js`. Usage: `wasm_js_interface.remove_document_event_listener(kind, user_data, callback, use_capture)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/wasm/js/events.odin#L385)
  remove_document_event_listener :: proc(kind: Event_Kind, user_data: rawptr, callback: proc(e: Event), use_capture := false) -> bool
  // Remove event listener for `sys.wasm.js`. Usage: `wasm_js_interface.remove_event_listener(id, kind, user_data, callback, use_capture)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/wasm/js/events.odin#L349)
  remove_event_listener :: proc(id: string, kind: Event_Kind, user_data: rawptr, callback: proc(e: Event), use_capture := false) -> bool
  // Remove event listener from event for `sys.wasm.js`. Usage: `wasm_js_interface.remove_event_listener_from_event(e)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/wasm/js/events.odin#L394)
  remove_event_listener_from_event :: proc(e: Event) -> bool
  // Remove window event listener for `sys.wasm.js`. Usage: `wasm_js_interface.remove_window_event_listener(kind, user_data, callback, use_capture)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/wasm/js/events.odin#L367)
  remove_window_event_listener :: proc(kind: Event_Kind, user_data: rawptr, callback: proc(e: Event), use_capture := false) -> bool
  // Window get rect for `sys.wasm.js`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/wasm/js/dom.odin#L78)
  window_get_rect :: proc() -> (rect: Rect)
  // Window get scroll for `sys.wasm.js`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/wasm/js/dom.odin#L88)
  window_get_scroll :: proc() -> (x, y: f64)
