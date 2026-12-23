/**
 * The **`GPURenderPassEncoder`** interface of the WebGPU API encodes commands related to controlling the vertex and fragment shader stages, as issued by a GPURenderPipeline. It forms part of the overall encoding activity of a GPUCommandEncoder. Available only in secure contexts.
 */
declare class GPURenderPassEncoder extends GPUBindingCommandsMixin,GPUDebugCommandsMixin,GPUObjectBase,GPURenderCommandsMixin {

  /**
   * The **`beginOcclusionQuery()`** method of the GPURenderPassEncoder interface begins an occlusion query at the specified index of the relevant GPUQuerySet (provided as the value of the occlusionQuerySet descriptor property when invoking GPUCommandEncoder.beginRenderPass() to run the render pass).
   */
  beginOcclusionQuery(queryIndex: GPUSize32): void;

  /**
   * The **`end()`** method of the GPURenderPassEncoder interface completes recording of the current render pass command sequence.
   */
  end(): void;

  /**
   * The **`endOcclusionQuery()`** method of the GPURenderPassEncoder interface ends an active occlusion query previously started with beginOcclusionQuery().
   */
  endOcclusionQuery(): void;

  /**
   * The **`executeBundles()`** method of the GPURenderPassEncoder interface executes commands previously recorded into the referenced GPURenderBundles, as part of this render pass.
   */
  executeBundles(bundles: GPURenderBundle[]): void;

  /**
   * The **`setBlendConstant()`** method of the GPURenderPassEncoder interface sets the constant blend color and alpha values used with "constant" and "one-minus-constant" blend factors (as set in the descriptor of the GPUDevice.createRenderPipeline() method, in the blend property).
   */
  setBlendConstant(color: GPUColor): void;

  /**
   * The **`setScissorRect()`** method of the GPURenderPassEncoder interface sets the scissor rectangle used during the rasterization stage. After transformation into viewport coordinates any fragments that fall outside the scissor rectangle will be discarded.
   */
  setScissorRect(x: GPUIntegerCoordinate, y: GPUIntegerCoordinate, width: GPUIntegerCoordinate, height: GPUIntegerCoordinate): void;

  /**
   * The **`setStencilReference()`** method of the GPURenderPassEncoder interface sets the stencil reference value using during stencil tests with the "replace" stencil operation (as set in the descriptor of the GPUDevice.createRenderPipeline() method, in the properties defining the various stencil operations).
   */
  setStencilReference(reference: GPUStencilValue): void;

  /**
   * The **`setViewport()`** method of the GPURenderPassEncoder interface sets the viewport used during the rasterization stage to linearly map from normalized device coordinates to viewport coordinates.
   */
  setViewport(x: number, y: number, width: number, height: number, minDepth: number, maxDepth: number): void;

  /**
   * The **`executeBundles()`** method of the GPURenderPassEncoder interface executes commands previously recorded into the referenced GPURenderBundles, as part of this render pass.
   */
  executeBundles(bundles: Iterable<GPURenderBundle>): void;

  /**
   * The **`setBlendConstant()`** method of the GPURenderPassEncoder interface sets the constant blend color and alpha values used with "constant" and "one-minus-constant" blend factors (as set in the descriptor of the GPUDevice.createRenderPipeline() method, in the blend property).
   */
  setBlendConstant(color: Iterable<number>): void;

  /**
   * Prototype shared by instances of `GPURenderPassEncoder`. Use it to inspect the instance API.
   */
  static prototype: GPURenderPassEncoder;

  /**
   * Construct an instance with `new GPURenderPassEncoder()`.
   *
   * The **`GPURenderPassEncoder`** interface of the WebGPU API encodes commands related to controlling the vertex and fragment shader stages, as issued by a GPURenderPipeline. It forms part of the overall encoding activity of a GPUCommandEncoder. Available only in secure contexts.
   */
  constructor();
}
