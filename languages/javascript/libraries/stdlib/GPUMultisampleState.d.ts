/**
 * GPU multisample state interface. Members include `alphaToCoverageEnabled`, `count` and `mask`.
 */
declare class GPUMultisampleState {

  /**
   * A boolean. A value of `true` indicates that a fragment's alpha channel should be used to generate a sample coverage mask. If omitted, `alphaToCoverageEnabled` defaults to `false`.
   */
  alphaToCoverageEnabled: boolean;

  /**
   * Count reported in `GPUMultisampleState`. Check whether the value is available before using it.
   */
  count: GPUSize32;

  /**
   * Mask reported in `GPUMultisampleState`. Check whether the value is available before using it.
   */
  mask: GPUSampleMask;
}
