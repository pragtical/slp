/**
 * Options for GPU render pipeline. Pass to `GPUDevice.createRenderPipeline()` and `GPUDevice.createRenderPipelineAsync()`. Include `vertex`.
 */
declare class GPURenderPipelineDescriptor extends GPUPipelineDescriptorBase {

  /**
   * An object (see `depthStencil` object structure) describing depth-stencil properties including testing, operations, and bias.
   */
  depthStencil: GPUDepthStencilState;

  /**
   * An object (see `fragment` object structure) describing the fragment shader entry point of the pipeline and its output colors. If no fragment shader entry point is defined, the pipeline will not produce any color attachment outputs, but it still performs rasterization and produces depth values based on the vertex position output. Depth testing and stencil operations can still be used.
   */
  fragment: GPUFragmentState;

  /**
   * An object (see `multisample` object structure) describing how the pipeline interacts with a render pass's multisampled attachments.
   */
  multisample: GPUMultisampleState;

  /**
   * An object (see `primitive` object structure) describing how a pipeline constructs and rasterizes primitives from its vertex inputs.
   */
  primitive: GPUPrimitiveState;

  /**
   * An object (see `vertex` object structure) describing the vertex shader entry point of the pipeline and its input buffer layouts.
   */
  vertex: GPUVertexState;
}
