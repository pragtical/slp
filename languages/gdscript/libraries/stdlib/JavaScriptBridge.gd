## Singleton that connects the engine with the browser's JavaScript context in Web export.
class JavaScriptBridge extends Object:

  ## Creates a reference to a `Callable` that can be used as a callback by JavaScript. The reference must be kept until the callback happens, or it won't be called at all. See `JavaScriptObject` for usage.
  func create_callback(callable: Callable) -> JavaScriptObject: pass

  ## Creates a new JavaScript object using the `new` constructor. The `object` must a valid property of the JavaScript `window`. See `JavaScriptObject` for usage.
  func create_object(object: String, ...) -> Variant: pass

  ## Prompts the user to download a file containing the specified `buffer`. The file will have the given `name` and `mime` type.
  func download_buffer(buffer: PackedByteArray, name: String, mime: String = "application/octet-stream") -> void: pass

  ## Execute the string `code` as JavaScript code within the browser window. This is a call to the actual global JavaScript function [code skip-lint]eval()[/code].
  func eval(code: String, use_global_execution_context: bool = false) -> Variant: pass

  ## Force synchronization of the persistent file system (when enabled).
  func force_fs_sync() -> void: pass

  ## Returns an interface to a JavaScript object that can be used by scripts. The `interface` must be a valid property of the JavaScript `window`. The callback must accept a single `Array` argument, which will contain the JavaScript `arguments`. See `JavaScriptObject` for usage.
  func get_interface(interface: String) -> JavaScriptObject: pass

  ## Returns `true` if the given `javascript_object` is of type [url=https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/ArrayBuffer]ArrayBuffer[/url], [url=https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/DataView]DataView[/url], or one of the many [url=https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/TypedArray]typed array objects[/url].
  func is_js_buffer(javascript_object: JavaScriptObject) -> bool: pass

  ## Returns a copy of `javascript_buffer`'s contents as a `PackedByteArray`. See also `is_js_buffer`.
  func js_buffer_to_packed_byte_array(javascript_buffer: JavaScriptObject) -> PackedByteArray: pass

  ## Returns `true` if a new version of the progressive web app is waiting to be activated.
  func pwa_needs_update() -> bool: pass

  ## Performs the live update of the progressive web app. Forcing the new version to be installed and the page to be reloaded.
  func pwa_update() -> int: pass

  ## Emitted when an update for this progressive web app has been detected but is waiting to be activated because a previous version is active. See `pwa_update` to force the update to take place immediately.
  signal pwa_update_available()
