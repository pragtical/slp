## The OpenXR Future extension allows for asynchronous APIs to be used.
class OpenXRFutureExtension extends OpenXRExtensionWrapper:

  ## Cancels an in-progress future. `future` must be an `XrFutureEXT` value previously returned by an API that started an asynchronous function.
  func cancel_future(future: int) -> void: pass

  ## Returns `true` if futures are available in the OpenXR runtime used. This function will only return a usable result after OpenXR has been initialized.
  func is_active() -> bool: pass

  ## Register an OpenXR Future object so we monitor for completion. `future` must be an `XrFutureEXT` value previously returned by an API that started an asynchronous function.
  func register_future(future: int, on_success: Callable = Callable()) -> OpenXRFutureResult: pass
