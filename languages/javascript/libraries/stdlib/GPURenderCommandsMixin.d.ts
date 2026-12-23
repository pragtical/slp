/**
 * GPU render commands mixin interface. Members include `draw`, `drawIndexed`, `drawIndexedIndirect` and `drawIndirect`.
 */
declare class GPURenderCommandsMixin {

  /**
   * The `draw()` method of the `GPURenderBundleEncoder` interface draws primitives based on the vertex buffers provided by `setVertexBuffer()`.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/GPURenderBundleEncoder/draw)
   */
  draw(vertexCount: GPUSize32, instanceCount?: GPUSize32, firstVertex?: GPUSize32, firstInstance?: GPUSize32): void;

  /**
   * The `drawIndexed()` method of the `GPURenderBundleEncoder` interface draws indexed primitives based on the vertex and index buffers provided by `setVertexBuffer()` and `setIndexBuffer()`.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/GPURenderBundleEncoder/drawIndexed)
   */
  drawIndexed(indexCount: GPUSize32, instanceCount?: GPUSize32, firstIndex?: GPUSize32, baseVertex?: GPUSignedOffset32, firstInstance?: GPUSize32): void;

  /**
   * The `drawIndexedIndirect()` method of the `GPURenderBundleEncoder` interface draws indexed primitives using parameters read from a `GPUBuffer`.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/GPURenderBundleEncoder/drawIndexedIndirect)
   */
  drawIndexedIndirect(indirectBuffer: GPUBuffer, indirectOffset: GPUSize64): void;

  /**
   * The `drawIndirect()` method of the `GPURenderBundleEncoder` interface draws primitives using parameters read from a `GPUBuffer`.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/GPURenderBundleEncoder/drawIndirect)
   */
  drawIndirect(indirectBuffer: GPUBuffer, indirectOffset: GPUSize64): void;

  /**
   * The `setIndexBuffer()` method of the `GPURenderBundleEncoder` interface sets the current `GPUBuffer` that will provide index data for subsequent drawing commands.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/GPURenderBundleEncoder/setIndexBuffer)
   */
  setIndexBuffer(buffer: GPUBuffer, indexFormat: GPUIndexFormat, offset?: GPUSize64, size?: GPUSize64): void;

  /**
   * The `setPipeline()` method of the `GPURenderBundleEncoder` interface sets the `GPURenderPipeline` to use for subsequent render bundle commands.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/GPURenderBundleEncoder/setPipeline)
   */
  setPipeline(pipeline: GPURenderPipeline): void;

  /**
   * The `setVertexBuffer()` method of the `GPURenderBundleEncoder` interface sets or unsets the current `GPUBuffer` for the given slot that will provide vertex data for subsequent drawing commands.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/GPURenderBundleEncoder/setVertexBuffer)
   */
  setVertexBuffer(slot: GPUIndex32, buffer: GPUBuffer | null, offset?: GPUSize64, size?: GPUSize64): void;
}
