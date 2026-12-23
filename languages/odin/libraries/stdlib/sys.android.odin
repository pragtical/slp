import "core:sys/android"

// Use `import "core:sys/android"` for android support. The module provides `AChoreographer_frameCallback`, `AChoreographer_frameCallback64`, `AChoreographer_refreshRateCallback` and `AChoreographer_vsyncCallback`.
package android
  // Callback invoked by `android` for a choreographer frame. Keep the context pointer valid until the callback is unregistered.
  AChoreographer_frameCallback :: proc(frameTimeNanos: c.long, data: rawptr)
  // A choreographer frame callback64 for `sys.android`. Usage: `android.AChoreographer_frameCallback64(frameTimeNanos, data)`.
  AChoreographer_frameCallback64 :: proc(frameTimeNanos: i64, data: rawptr)
  // Callback invoked by `android` for a choreographer refresh rate. Keep the context pointer valid until the callback is unregistered.
  AChoreographer_refreshRateCallback :: proc(vsyncPeriodNanos: i64, data: rawptr)
  // Callback invoked by `android` for a choreographer vsync. Keep the context pointer valid until the callback is unregistered.
  AChoreographer_vsyncCallback :: proc(callbackData: ^AChoreographerFrameCallbackData, data: rawptr)
  // A input receiver on key event for `sys.android`. Usage: `android.AInputReceiver_onKeyEvent(context_, keyEvent)`.
  AInputReceiver_onKeyEvent :: proc(context_: rawptr, keyEvent: ^AInputEvent) -> bool
  // A input receiver on motion event for `sys.android`. Usage: `android.AInputReceiver_onMotionEvent(context_, motionEvent)`.
  AInputReceiver_onMotionEvent :: proc(context_: rawptr, motionEvent: ^AInputEvent) -> bool
  // A looper callback func for `sys.android`. Usage: `android.ALooper_callbackFunc(fd, events, data)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/android/looper.odin#L31)
  ALooper_callbackFunc :: proc(fd: c.int, events: ALooperEvents, data: rawptr) -> c.int
  // A native activity create func for `sys.android`. Usage: `android.ANativeActivity_createFunc(activity, savedState, savedStateSize)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/android/native_activity.odin#L42)
  ANativeActivity_createFunc :: proc(activity: ^ANativeActivity, savedState: rawptr, savedStateSize: c.size_t)

  // API level 31.
  ANativeWindow_clearFrameRate :: proc(window: ^ANativeWindow) -> i32
  // Callback invoked by `android` for a npu manager alloc. Keep the context pointer valid until the callback is unregistered.
  ANpuManager_AllocCallback :: proc(cookie: rawptr, errorNum: c.int, buf: ^ANpuBuffer)
  // A npu manager cookie deleter for `sys.android`. Usage: `android.ANpuManager_CookieDeleter(cookie)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/android/npumanager.odin#L30)
  ANpuManager_CookieDeleter :: proc(cookie: rawptr)
  // Callback invoked by `android` for a npu manager load. Keep the context pointer valid until the callback is unregistered.
  ANpuManager_LoadCallback :: proc(cookie: rawptr, errorNum: c.int, buf: ^ANpuBuffer)
  // Callback invoked by `android` for a npu manager preempt. Keep the context pointer valid until the callback is unregistered.
  ANpuManager_PreemptCallback :: proc(cookie: rawptr)
  // A storage manager obb callback func for `sys.android`. Usage: `android.AStorageManager_obbCallbackFunc(filename, state, data)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/android/storage_manager.odin#L27)
  AStorageManager_obbCallbackFunc :: proc(filename: cstring, state: AObbState, data: rawptr)
  // A surface transaction on buffer release for `sys.android`. Usage: `android.ASurfaceTransaction_OnBufferRelease(context_, release_fence_fd)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/android/surface_control.odin#L14)
  ASurfaceTransaction_OnBufferRelease :: proc(context_: rawptr, release_fence_fd: c.int)
  // A surface transaction on commit for `sys.android`. Usage: `android.ASurfaceTransaction_OnCommit(context_, stats)`.
  ASurfaceTransaction_OnCommit :: proc(context_: rawptr, stats: ^ASurfaceTransactionStats)
  // A surface transaction on complete for `sys.android`. Usage: `android.ASurfaceTransaction_OnComplete(context_, stats)`.
  ASurfaceTransaction_OnComplete :: proc(context_: rawptr, stats: ^ASurfaceTransactionStats)
  // Callback invoked by `android` for a thermal headroom. Keep the context pointer valid until the callback is unregistered.
  AThermal_HeadroomCallback :: proc(data: rawptr, headroom: f32, forecastHeadroom: f32, forecastSeconds: c.int, thresholds: ^AThermalHeadroomThreshold, thresholdsCount: c.size_t)
  // Callback invoked by `android` for a thermal status. Keep the context pointer valid until the callback is unregistered.
  AThermal_StatusCallback :: proc(data: rawptr, status: AThermalStatus)

  // The names of the files and directories directly in the asset directory `path`, relative to the APK's `assets` directory, in no particular order. `""` is the top, which also holds a few directories of the system's own, like `images` and `webkit`. Free them with `asset_list_delete`.
  asset_list :: proc(path: string, allocator := context.allocator) -> (names: []string, ok: bool)

  // Free the names `asset_list` returned.
  asset_list_delete :: proc(names: []string, allocator := context.allocator)

  // The app's `AAssetManager`, or nil before `asset_set_manager`.
  asset_manager :: proc() -> ^AAssetManager

  // Open the asset at `path`, relative to the APK's `assets` directory.
  asset_open :: proc(path: string, mode := AAssetMode.UNKNOWN) -> ^AAsset

  // Read the asset at `path`, relative to the APK's `assets` directory.
  asset_read_entire_file :: proc(path: string, allocator := context.allocator, loc := #caller_location) -> (data: []byte, ok: bool)

  // Keep the app's `android.content.res.AssetManager` for the `asset_*` procedures and `core:os`'s `/android_asset` paths.
  asset_set_manager :: proc(env: ^JNIEnv, java_manager: jobject) -> bool

  // An `io.Stream` over `asset`, which the stream then owns: `.Close` and `.Destroy` close the asset.
  asset_to_stream :: proc(asset: ^AAsset) -> io.Stream

  // This thread's JNIEnv.
  jni_env :: proc() -> ^JNIEnv

  // Set the process's JavaVM, which `jni_env` and the `vendor:android/java` wrappers use.
  jni_set_vm :: proc(vm: ^JavaVM)

  // Clear the exception pending on `env`, if any, and return it as a local reference.
  jni_take_exception :: proc(env: ^JNIEnv) -> jthrowable

  // The process's JavaVM, or nil before `jni_set_vm`.
  jni_vm :: proc() -> ^JavaVM

  // Send the process's stdout and stderr to logcat, one entry per line, tagged with `tag` (up to 63 bytes). stdout is logged at `.INFO` and stderr at `.WARN`, each read by a thread of its own. Lines from one keep their order, but a line of stdout and a line of stderr can reach logcat in either order.
  redirect_stdio_to_logcat :: proc(tag: string = "Odin") -> bool
