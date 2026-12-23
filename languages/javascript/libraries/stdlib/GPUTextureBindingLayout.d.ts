/**
 * GPU texture binding layout interface. Members include `multisampled`, `sampleType` and `viewDimension`.
 */
declare class GPUTextureBindingLayout {

  /**
   * A boolean. A value of `true` indicates that texture views bound to this binding must be multi-sampled. If omitted, `multisampled` defaults to `false`.
   */
  multisampled: boolean;

  /**
   * Optional sample type for `GPUTextureBindingLayout`. Supply the field as `sampleType: GPUTextureSampleType`.
   */
  sampleType: GPUTextureSampleType;

  /**
   * An enumerated value specifying the required dimension for texture views bound to this binding. Possible and default values are the same as for `storageTexture` resource layout objects — see above.
   */
  viewDimension: GPUTextureViewDimension;
}
