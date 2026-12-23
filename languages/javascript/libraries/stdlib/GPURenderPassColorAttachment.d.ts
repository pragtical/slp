/**
 * GPU render pass color attachment interface. Members include `clearValue`, `depthSlice`, `loadOp` and `resolveTarget`.
 */
declare class GPURenderPassColorAttachment {

  /**
   * A color value to clear the `view` texture to, prior to executing the render pass. This value is ignored if `loadOp` is not set to `"clear"`. `clearValue` takes an array or object representing the four color components `r`, `g`, `b`, and `a` as decimals.
   */
  clearValue: GPUColor;

  /**
   * A number representing the index of the 3D depth slice that will be output to for this color attachment, in the case of a 3D `GPUTextureView` `view`. When specified, this allows WebGPU to render directly to slices of 3D textures within render passes.
   */
  depthSlice: GPUIntegerCoordinate;

  /**
   * Required load op for `GPURenderPassColorAttachment`. Supply the field as `loadOp: GPULoadOp`.
   */
  loadOp: GPULoadOp;

  /**
   * Optional resolve target for `GPURenderPassColorAttachment`. Supply the field as `resolveTarget: GPUTexture | GPUTextureView`.
   */
  resolveTarget: GPUTexture | GPUTextureView;

  /**
   * Required store op for `GPURenderPassColorAttachment`. Supply the field as `storeOp: GPUStoreOp`.
   */
  storeOp: GPUStoreOp;

  /**
   * Required view for `GPURenderPassColorAttachment`. Supply the field as `view: GPUTexture | GPUTextureView`.
   */
  view: GPUTexture | GPUTextureView;
}
