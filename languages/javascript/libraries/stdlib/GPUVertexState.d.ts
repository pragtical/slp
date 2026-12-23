/**
 * Extends `GPUProgrammableStage` with GPU vertex state behavior. Members include `buffers`.
 */
declare class GPUVertexState extends GPUProgrammableStage {

  /**
   * Buffers reported in `GPUVertexState`. Check whether the value is available before using it.
   */
  buffers: (GPUVertexBufferLayout | null)[];
}
