/**
 * Options for GPU extent3 d. Include `width`.
 */
declare class GPUExtent3DDict {

  /**
   * Optional depth or array layers for `GPUExtent3DDict`. Supply the field as `depthOrArrayLayers: GPUIntegerCoordinate`.
   */
  depthOrArrayLayers: GPUIntegerCoordinate;

  /**
   * Optional height for `GPUExtent3DDict`. Supply the field as `height: GPUIntegerCoordinate`.
   */
  height: GPUIntegerCoordinate;

  /**
   * Required width for `GPUExtent3DDict`. Supply the field as `width: GPUIntegerCoordinate`.
   */
  width: GPUIntegerCoordinate;
}
