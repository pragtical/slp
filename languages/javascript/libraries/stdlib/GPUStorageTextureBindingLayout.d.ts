/**
 * GPU storage texture binding layout interface. Members include `access`, `format` and `viewDimension`.
 */
declare class GPUStorageTextureBindingLayout {

  /**
   * Optional access for `GPUStorageTextureBindingLayout`. Supply the field as `access: GPUStorageTextureAccess`.
   */
  access: GPUStorageTextureAccess;

  /**
   * Required format for `GPUStorageTextureBindingLayout`. Supply the field as `format: GPUTextureFormat`.
   */
  format: GPUTextureFormat;

  /**
   * An enumerated value specifying the required dimension for texture views bound to this binding. Possible and default values are the same as for `storageTexture` resource layout objects — see above.
   */
  viewDimension: GPUTextureViewDimension;
}
