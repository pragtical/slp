/**
 * Options for GPU sampler. Pass to `GPUDevice.createSampler()`. Supported fields include `addressModeU`, `addressModeV`, `addressModeW` and `compare`.
 */
declare class GPUSamplerDescriptor extends GPUObjectDescriptorBase {

  /**
   * Optional address mode u for `GPUSamplerDescriptor`. Pass to `GPUDevice.createSampler()`.
   */
  addressModeU: GPUAddressMode;

  /**
   * An enumerated value specifying the behavior of the sampler when the sample footprint height extends beyond the height of the texture. Possible and default values are the same as for `addressModeU`.
   */
  addressModeV: GPUAddressMode;

  /**
   * An enumerated value specifying the behavior of the sampler when the sample footprint depth extends beyond the depth of the texture. Possible and default values are the same as for `addressModeU`.
   */
  addressModeW: GPUAddressMode;

  /**
   * Optional compare for `GPUSamplerDescriptor`. Pass to `GPUDevice.createSampler()`.
   */
  compare: GPUCompareFunction;

  /**
   * A number specifying the maximum level of detail used internally when sampling a texture. If omitted, `lodMaxClamp` defaults to 32.
   */
  lodMaxClamp: number;

  /**
   * A number specifying the minimum level of detail used internally when sampling a texture. If omitted, `lodMinClamp` defaults to 0.
   */
  lodMinClamp: number;

  /**
   * Optional mag filter for `GPUSamplerDescriptor`. Pass to `GPUDevice.createSampler()`.
   */
  magFilter: GPUFilterMode;

  /**
   * Specifies the maximum anisotropy value clamp used by the sampler. If omitted, `maxAnisotropy` defaults to 1.
   */
  maxAnisotropy: number;

  /**
   * An enumerated value specifying the sampling behavior when the sample footprint is larger than one texel. Possible and default values are the same as for `magFilter`.
   */
  minFilter: GPUFilterMode;

  /**
   * An enumerated value specifying the behavior when sampling between mipmap levels. Possible and default values are the same as for `magFilter`.
   */
  mipmapFilter: GPUMipmapFilterMode;
}
