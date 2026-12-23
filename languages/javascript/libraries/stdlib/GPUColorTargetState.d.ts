/**
 * GPU color target state interface. Members include `blend`, `format` and `writeMask`.
 */
declare class GPUColorTargetState {

  /**
   * Blend reported in `GPUColorTargetState`. Check whether the value is available before using it.
   */
  blend: GPUBlendState;

  /**
   * The format that textures returned by `getCurrentTexture()` will have. This can be `bgra8unorm`, `rgba8unorm`, or `rgba16float`. The optimal canvas texture format for the current system can be returned by `GPU.getPreferredCanvasFormat()`.
   */
  format: GPUTextureFormat;

  /**
   * Write mask reported in `GPUColorTargetState`. Check whether the value is available before using it.
   */
  writeMask: GPUColorWriteFlags;
}
