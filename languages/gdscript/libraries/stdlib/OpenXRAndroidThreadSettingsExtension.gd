## Wraps the [url=https://registry.khronos.org/OpenXR/specs/1.1/html/xrspec.html#XR_KHR_android_thread_settings]XR_KHR_android_thread_settings[/url] extension.
class OpenXRAndroidThreadSettingsExtension extends OpenXRExtensionWrapper:

  ## Sets the thread type of the given thread, so that the XR runtime can adjust its scheduling priority accordingly.
  func set_application_thread_type(thread_type: int, thread_id: int = 0) -> bool: pass

  ## Hints to the XR runtime that the thread is doing time critical CPU tasks.
  const THREAD_TYPE_APPLICATION_MAIN = 0

  ## Hints to the XR runtime that the thread is doing background CPU tasks.
  const THREAD_TYPE_APPLICATION_WORKER = 1

  ## Hints to the XR runtime that the thread is doing time critical graphics device tasks.
  const THREAD_TYPE_RENDERER_MAIN = 2

  ## Hints to the XR runtime that the thread is doing background graphics device tasks.
  const THREAD_TYPE_RENDERER_WORKER = 3
