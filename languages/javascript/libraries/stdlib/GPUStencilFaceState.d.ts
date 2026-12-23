/**
 * GPU stencil face state interface. Members include `compare`, `depthFailOp`, `failOp` and `passOp`.
 */
declare class GPUStencilFaceState {

  /**
   * Compare reported in `GPUStencilFaceState`. Check whether the value is available before using it.
   */
  compare: GPUCompareFunction;

  /**
   * Depth fail op reported in `GPUStencilFaceState`. Check whether the value is available before using it.
   */
  depthFailOp: GPUStencilOperation;

  /**
   * Fail op reported in `GPUStencilFaceState`. Check whether the value is available before using it.
   */
  failOp: GPUStencilOperation;

  /**
   * Pass op reported in `GPUStencilFaceState`. Check whether the value is available before using it.
   */
  passOp: GPUStencilOperation;
}
