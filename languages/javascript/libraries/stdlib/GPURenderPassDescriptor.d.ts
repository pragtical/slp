/**
 * Options for GPU render pass. Pass to `GPUCommandEncoder.beginRenderPass()`. Include `colorAttachments`.
 */
declare class GPURenderPassDescriptor extends GPUObjectDescriptorBase {

  /**
   * An array of objects (see Color attachment object structure) defining the color attachments that will be output to when executing this render pass.
   */
  colorAttachments: (GPURenderPassColorAttachment | null)[];

  /**
   * An object (see Depth/stencil attachment object structure) defining the depth/stencil attachment that will be output to and tested against when executing this render pass.
   */
  depthStencilAttachment: GPURenderPassDepthStencilAttachment;

  /**
   * A number indicating the maximum number of draw calls that will be done in the render pass. This is used by some implementations to size work injected before the render pass. You should keep the default value — 50000000 — unless you know that more draw calls will be done.
   */
  maxDrawCount: GPUSize64;

  /**
   * The `GPUQuerySet` that will store the occlusion query results for this pass.
   */
  occlusionQuerySet: GPUQuerySet;

  /**
   * Optional timestamp writes for `GPURenderPassDescriptor`. Pass to `GPUCommandEncoder.beginRenderPass()`.
   */
  timestampWrites: GPURenderPassTimestampWrites;
}
