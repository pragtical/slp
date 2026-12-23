import "core:sys/android/native_app_glue"

// Use `import "core:sys/android/native_app_glue"` for native app glue support. The module provides `ANativeActivity_onCreate`, `android_app_post_exec_cmd`, `android_app_pre_exec_cmd` and `android_app_read_cmd`.
package native_app_glue
  // A native activity on create for `sys.android.native_app_glue`. Usage: `native_app_glue.ANativeActivity_onCreate(activity, savedState, savedStateSize)`.
  ANativeActivity_onCreate :: proc(activity: ^android.ANativeActivity, savedState: rawptr, savedStateSize: c.size_t)

  // The glue's own handling of `cmd`, after `onAppCmd`.
  android_app_post_exec_cmd :: proc(app: ^android_app, cmd: i8)

  // The glue's own handling of `cmd`, before `onAppCmd`.
  android_app_pre_exec_cmd :: proc(app: ^android_app, cmd: i8)

  // Read the next command from the activity. Returns -1 if none is waiting.
  android_app_read_cmd :: proc(app: ^android_app) -> i8

  // The app of the process, which `main` runs with. Activities come and go under it.
  app :: proc() -> ^android_app

  // Replace the saved state with a copy of `data`.
  set_saved_state :: proc(app: ^android_app, data: []byte)
