/**
 * GPU blend state interface. Members include `alpha` and `color`.
 */
declare class GPUBlendState {

  /**
   * Alpha reported in `GPUBlendState`. Read it as `GPUBlendComponent`.
   */
  alpha: GPUBlendComponent;

  /**
   * Color reported in `GPUBlendState`. Read it as `GPUBlendComponent`.
   */
  color: GPUBlendComponent;
}
