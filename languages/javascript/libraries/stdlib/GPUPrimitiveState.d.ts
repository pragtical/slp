/**
 * GPU primitive state interface. Members include `cullMode`, `frontFace`, `stripIndexFormat` and `topology`.
 */
declare class GPUPrimitiveState {

  /**
   * Cull mode reported in `GPUPrimitiveState`. Check whether the value is available before using it.
   */
  cullMode: GPUCullMode;

  /**
   * Front face reported in `GPUPrimitiveState`. Check whether the value is available before using it.
   */
  frontFace: GPUFrontFace;

  /**
   * Strip index format reported in `GPUPrimitiveState`. Check whether the value is available before using it.
   */
  stripIndexFormat: GPUIndexFormat;

  /**
   * Topology reported in `GPUPrimitiveState`. Check whether the value is available before using it.
   */
  topology: GPUPrimitiveTopology;

  /**
   * A boolean. A value of `true` indicates that depth clipping is disabled. If omitted, `unclippedDepth` defaults to `false`. Note that to control depth clipping, the `depth-clip-control` `feature` must be enabled in the `GPUDevice`.
   */
  unclippedDepth: boolean;
}
