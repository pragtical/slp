/**
 * GPU debug commands mixin interface. Members include `insertDebugMarker`, `popDebugGroup` and `pushDebugGroup`.
 */
declare class GPUDebugCommandsMixin {

  /**
   * The `insertDebugMarker()` method of the `GPUCommandEncoder` interface marks a specific point in a series of encoded commands with a label.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/GPUCommandEncoder/insertDebugMarker)
   */
  insertDebugMarker(markerLabel: string): void;

  /**
   * The `popDebugGroup()` method of the `GPUCommandEncoder` interface ends a debug group, which is begun with a `pushDebugGroup()` call.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/GPUCommandEncoder/popDebugGroup)
   */
  popDebugGroup(): void;

  /**
   * The `pushDebugGroup()` method of the `GPUCommandEncoder` interface begins a debug group, which is marked with a specified label, and will contain all subsequent encoded commands up until a `popDebugGroup()` method is invoked.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/GPUCommandEncoder/pushDebugGroup)
   */
  pushDebugGroup(groupLabel: string): void;
}
