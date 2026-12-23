/**
 * GPU binding commands mixin interface. Members include `setBindGroup`.
 */
declare class GPUBindingCommandsMixin {

  /**
   * The `setBindGroup()` method of the `GPUComputePassEncoder` interface sets the `GPUBindGroup` to use for subsequent compute commands, for a given index.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/GPUComputePassEncoder/setBindGroup)
   */
  setBindGroup(index: GPUIndex32, bindGroup: GPUBindGroup | null, dynamicOffsets?: GPUBufferDynamicOffset[]): void;

  /**
   * The `setBindGroup()` method of the `GPUComputePassEncoder` interface sets the `GPUBindGroup` to use for subsequent compute commands, for a given index. [MDN Reference](https://developer.mozilla.org/docs/Web/API/GPUComputePassEncoder/setBindGroup)
   */
  setBindGroup(index: GPUIndex32, bindGroup: GPUBindGroup | null, dynamicOffsetsData: Uint32Array<ArrayBufferLike>, dynamicOffsetsDataStart: GPUSize64, dynamicOffsetsDataLength: GPUSize32): void;

  /**
   * The `setBindGroup()` method of the `GPUComputePassEncoder` interface sets the `GPUBindGroup` to use for subsequent compute commands, for a given index.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/GPUComputePassEncoder/setBindGroup)
   */
  setBindGroup(index: GPUIndex32, bindGroup: GPUBindGroup | null, dynamicOffsets?: Iterable<GPUBufferDynamicOffset>): void;
}
