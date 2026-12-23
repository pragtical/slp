/**
 * GPU device event map interface. Pass to `GPUDevice.addEventListener()` and `GPUDevice.removeEventListener()`.
 */
declare class GPUDeviceEventMap {

  /**
   * The `uncapturederror` event supplies a `GPUUncapturedErrorEvent` to a listener registered for this name.
   */
  uncapturederror: GPUUncapturedErrorEvent;
}
