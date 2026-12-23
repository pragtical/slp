/**
 * GPU bind group entry interface. Members include `binding` and `resource`.
 */
declare class GPUBindGroupEntry {

  /**
   * Required binding for `GPUBindGroupEntry`. Supply the field as `binding: GPUIndex32`.
   */
  binding: GPUIndex32;

  /**
   * Required resource for `GPUBindGroupEntry`. Supply the field as `resource: GPUBindingResource`.
   */
  resource: GPUBindingResource;
}
