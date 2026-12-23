/**
 * GPU depth stencil state interface. Members include `depthBias`, `depthBiasClamp`, `depthBiasSlopeScale` and `depthCompare`.
 */
declare class GPUDepthStencilState {

  /**
   * A number representing a constant depth bias that is added to each fragment. If omitted, `depthBias` defaults to 0.
   */
  depthBias: GPUDepthBias;

  /**
   * A number representing the maximum depth bias of a fragment. If omitted, `depthBiasClamp` defaults to 0.
   */
  depthBiasClamp: number;

  /**
   * A number representing a depth bias that scales with the fragment's slope. If omitted, `depthBiasSlopeScale` defaults to 0.
   */
  depthBiasSlopeScale: number;

  /**
   * Depth compare reported in `GPUDepthStencilState`. Check whether the value is available before using it.
   */
  depthCompare: GPUCompareFunction;

  /**
   * A boolean. A value of `true` specifies that the `GPURenderPipeline` can modify `depthStencilAttachment` depth values after creation. Setting it to `false` means it cannot.
   */
  depthWriteEnabled: boolean;

  /**
   * An enumerated value specifying the format of the texture. See the Texture formats section of the specification for all the possible values.
   */
  format: GPUTextureFormat;

  /**
   * Stencil back reported in `GPUDepthStencilState`. Check whether the value is available before using it.
   */
  stencilBack: GPUStencilFaceState;

  /**
   * An object that defines how stencil comparisons and operations are performed for front-facing primitives. Its properties are the same as for `stencilBack`.
   */
  stencilFront: GPUStencilFaceState;

  /**
   * A bitmask controlling which `depthStencilAttachment` stencil value bits are read when performing stencil comparison tests. If omitted, `stencilReadMask` defaults to `0xFFFFFFFF`.
   */
  stencilReadMask: GPUStencilValue;

  /**
   * A bitmask controlling which `depthStencilAttachment` stencil value bits are written to when performing stencil operations. If omitted, `stencilWriteMask` defaults to `0xFFFFFFFF`.
   */
  stencilWriteMask: GPUStencilValue;
}
