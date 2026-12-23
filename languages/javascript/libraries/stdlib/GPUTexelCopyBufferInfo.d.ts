/**
 * Extends `GPUTexelCopyBufferLayout` with GPU texel copy buffer info behavior. Pass to `GPUCommandEncoder.copyBufferToTexture()` and `GPUCommandEncoder.copyTextureToBuffer()`.
 */
declare class GPUTexelCopyBufferInfo extends GPUTexelCopyBufferLayout {

  /**
   * The `GPUBuffer` to copy from.
   */
  buffer: GPUBuffer;
}
