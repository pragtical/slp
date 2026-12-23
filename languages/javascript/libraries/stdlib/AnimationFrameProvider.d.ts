/**
 * Animation frame provider interface. Members include `cancelAnimationFrame` and `requestAnimationFrame`.
 */
declare class AnimationFrameProvider {

  /**
   * The `cancelAnimationFrame()` method of the `DedicatedWorkerGlobalScope` interface cancels an animation frame request previously scheduled through a call to `requestAnimationFrame()`.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/DedicatedWorkerGlobalScope/cancelAnimationFrame)
   */
  cancelAnimationFrame(handle: number): void;

  /**
   * The `requestAnimationFrame()` method of the `DedicatedWorkerGlobalScope` interface tells the browser you wish to perform an animation frame request and call a user-supplied callback function before the next repaint.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/DedicatedWorkerGlobalScope/requestAnimationFrame)
   */
  requestAnimationFrame(callback: FrameRequestCallback): number;
}
