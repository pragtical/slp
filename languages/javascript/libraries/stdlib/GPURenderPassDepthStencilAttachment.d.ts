/**
 * GPU render pass depth stencil attachment interface. Members include `depthClearValue`, `depthLoadOp`, `depthReadOnly` and `depthStoreOp`.
 */
declare class GPURenderPassDepthStencilAttachment {

  /**
   * A number indicating the value to clear `view`'s depth component prior to executing the render pass. This is ignored if `depthLoadOp` is not set to `"clear"`.
   */
  depthClearValue: number;

  /**
   * Optional depth load op for `GPURenderPassDepthStencilAttachment`. Supply the field as `depthLoadOp: GPULoadOp`.
   */
  depthLoadOp: GPULoadOp;

  /**
   * A boolean. If `true`, specifies that executing any `GPURenderBundle` created by the `GPURenderBundleEncoder` will not modify the depth component of the `depthStencilFormat` when executed. If omitted, `depthReadOnly` will default to `false`.
   */
  depthReadOnly: boolean;

  /**
   * Optional depth store op for `GPURenderPassDepthStencilAttachment`. Supply the field as `depthStoreOp: GPUStoreOp`.
   */
  depthStoreOp: GPUStoreOp;

  /**
   * A number indicating the value to clear `view`'s stencil component to prior to executing the render pass. This is ignored if `stencilLoadOp` is not set to `"clear"`.
   */
  stencilClearValue: GPUStencilValue;

  /**
   * Optional stencil load op for `GPURenderPassDepthStencilAttachment`. Supply the field as `stencilLoadOp: GPULoadOp`.
   */
  stencilLoadOp: GPULoadOp;

  /**
   * A boolean. If `true`, specifies that executing any `GPURenderBundle` created by the `GPURenderBundleEncoder` will not modify the stencil component of the `depthStencilFormat` when executed. If omitted, `stencilReadOnly` will default to `false`.
   */
  stencilReadOnly: boolean;

  /**
   * Optional stencil store op for `GPURenderPassDepthStencilAttachment`. Supply the field as `stencilStoreOp: GPUStoreOp`.
   */
  stencilStoreOp: GPUStoreOp;

  /**
   * Required view for `GPURenderPassDepthStencilAttachment`. Supply the field as `view: GPUTexture | GPUTextureView`.
   */
  view: GPUTexture | GPUTextureView;
}
