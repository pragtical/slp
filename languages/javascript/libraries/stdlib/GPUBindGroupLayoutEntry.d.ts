/**
 * GPU bind group layout entry interface. Members include `binding`, `buffer`, `externalTexture` and `sampler`.
 */
declare class GPUBindGroupLayoutEntry {

  /**
   * Required binding for `GPUBindGroupLayoutEntry`. Supply the field as `binding: GPUIndex32`.
   */
  binding: GPUIndex32;

  /**
   * Optional buffer for `GPUBindGroupLayoutEntry`. Supply the field as `buffer: GPUBufferBindingLayout`.
   */
  buffer: GPUBufferBindingLayout;

  /**
   * Optional external texture for `GPUBindGroupLayoutEntry`. Supply the field as `externalTexture: GPUExternalTextureBindingLayout`.
   */
  externalTexture: GPUExternalTextureBindingLayout;

  /**
   * Optional sampler for `GPUBindGroupLayoutEntry`. Supply the field as `sampler: GPUSamplerBindingLayout`.
   */
  sampler: GPUSamplerBindingLayout;

  /**
   * Optional storage texture for `GPUBindGroupLayoutEntry`. Supply the field as `storageTexture: GPUStorageTextureBindingLayout`.
   */
  storageTexture: GPUStorageTextureBindingLayout;

  /**
   * Optional texture for `GPUBindGroupLayoutEntry`. Supply the field as `texture: GPUTextureBindingLayout`.
   */
  texture: GPUTextureBindingLayout;

  /**
   * Required visibility for `GPUBindGroupLayoutEntry`. Supply the field as `visibility: GPUShaderStageFlags`.
   */
  visibility: GPUShaderStageFlags;
}
