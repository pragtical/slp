/**
 * GPU vertex attribute interface. Members include `format`, `offset` and `shaderLocation`.
 */
declare class GPUVertexAttribute {

  /**
   * Required format for `GPUVertexAttribute`. Supply the field as `format: GPUVertexFormat`.
   */
  format: GPUVertexFormat;

  /**
   * Required offset for `GPUVertexAttribute`. Supply the field as `offset: GPUSize64`.
   */
  offset: GPUSize64;

  /**
   * The numeric location associated with this attribute, which will correspond with a `@location` attribute declared in the WGSL code of the associated `GPUShaderModule` referenced in the `vertex` object's `module` property.
   */
  shaderLocation: GPUIndex32;
}
