## Abstract base class for the game's main loop.
class MainLoop extends Object:

  ## Called before the program exits.
  func _finalize() -> void: pass

  ## Called once during initialization.
  func _initialize() -> void: pass

  ## Called each physics tick. `delta` is the logical time between physics ticks in seconds and is equal to `Engine.time_scale` / `Engine.physics_ticks_per_second`. Equivalent to `Node._physics_process`.
  func _physics_process(delta: float) -> bool: pass

  ## Called on each idle frame, prior to rendering, and after physics ticks have been processed. `delta` is the time between frames in seconds. Equivalent to `Node._process`.
  func _process(delta: float) -> bool: pass

  ## Emitted when a user responds to a permission request.
  signal on_request_permissions_result(permission: String, granted: bool)

  ## Notification received from the OS when the application is exceeding its allocated memory.
  const NOTIFICATION_OS_MEMORY_WARNING = 2009

  ## Notification received when translations may have changed. Can be triggered by the user changing the locale. Can be used to respond to language changes, for example to change the UI strings on the fly. Useful when working with the built-in translation support, like `Object.tr`.
  const NOTIFICATION_TRANSLATION_CHANGED = 2010

  ## Notification received from the OS when a request for "About" information is sent.
  const NOTIFICATION_WM_ABOUT = 2011

  ## Notification received from Godot's crash handler when the engine is about to crash.
  const NOTIFICATION_CRASH = 2012

  ## Notification received from the OS when an update of the Input Method Engine occurs (e.g. change of IME cursor position or composition string).
  const NOTIFICATION_OS_IME_UPDATE = 2013

  ## Notification received from the OS when the application is resumed.
  const NOTIFICATION_APPLICATION_RESUMED = 2014

  ## Notification received from the OS when the application is paused.
  const NOTIFICATION_APPLICATION_PAUSED = 2015

  ## Notification received from the OS when the application is focused, i.e. when changing the focus from the OS desktop or a thirdparty application to any open window of the Godot instance.
  const NOTIFICATION_APPLICATION_FOCUS_IN = 2016

  ## Notification received from the OS when the application is defocused, i.e. when changing the focus from any open window of the Godot instance to the OS desktop or a thirdparty application.
  const NOTIFICATION_APPLICATION_FOCUS_OUT = 2017

  ## Notification received when text server is changed.
  const NOTIFICATION_TEXT_SERVER_CHANGED = 2018

  ## Notification received when the application enters picture-in-picture mode.
  const NOTIFICATION_APPLICATION_PIP_MODE_ENTERED = 2019

  ## Notification received when the application exits picture-in-picture mode.
  const NOTIFICATION_APPLICATION_PIP_MODE_EXITED = 2020
