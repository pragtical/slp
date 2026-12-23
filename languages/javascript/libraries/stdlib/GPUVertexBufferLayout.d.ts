/**
 * GPU vertex buffer layout interface. Members include `arrayStride`, `attributes` and `stepMode`.
 */
declare class GPUVertexBufferLayout {

  /**
   * A number representing the stride, in bytes, between the different structures (e.g., vertices) inside the buffer.
   */
  arrayStride: GPUSize64;

  /**
   * Required attributes for `GPUVertexBufferLayout`. Supply the field as `attributes: GPUVertexAttribute[]`.
   */
  attributes: GPUVertexAttribute[];

  /**
   * Optional step mode for `GPUVertexBufferLayout`. Supply the field as `stepMode: GPUVertexStepMode`.
   */
  stepMode: GPUVertexStepMode;
}
