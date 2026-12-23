/**
 * The **`GPUSupportedLimits`** interface of the WebGPU API describes the limits supported by a GPUAdapter. Available only in secure contexts.
 */
declare class GPUSupportedLimits {

  /**
   * Maximum bind groups supported by the adapter or device. The default limit is `4`. Check `adapter.limits` before requesting a device with custom limits.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/GPUSupportedLimits#instance_properties)
   */
  maxBindGroups: number;

  /**
   * Maximum bind groups plus vertex buffers supported by the adapter or device. Check `adapter.limits` before requesting a device with custom limits.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/GPUSupportedLimits#instance_properties)
   */
  maxBindGroupsPlusVertexBuffers: number;

  /**
   * Maximum bindings per bind group supported by the adapter or device. The default limit is `640`. Check `adapter.limits` before requesting a device with custom limits.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/GPUSupportedLimits#instance_properties)
   */
  maxBindingsPerBindGroup: number;

  /**
   * Maximum buffer size supported by the adapter or device. Check `adapter.limits` before requesting a device with custom limits.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/GPUSupportedLimits#instance_properties)
   */
  maxBufferSize: number;

  /**
   * Maximum color attachment bytes per sample supported by the adapter or device. The default limit is `32`. Check `adapter.limits` before requesting a device with custom limits.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/GPUSupportedLimits#instance_properties)
   */
  maxColorAttachmentBytesPerSample: number;

  /**
   * Maximum color attachments supported by the adapter or device. The default limit is `8`. Check `adapter.limits` before requesting a device with custom limits.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/GPUSupportedLimits#instance_properties)
   */
  maxColorAttachments: number;

  /**
   * Maximum compute invocations per workgroup supported by the adapter or device. The default limit is `256`. Check `adapter.limits` before requesting a device with custom limits.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/GPUSupportedLimits#instance_properties)
   */
  maxComputeInvocationsPerWorkgroup: number;

  /**
   * Maximum compute workgroup size x supported by the adapter or device. The default limit is `256`. Check `adapter.limits` before requesting a device with custom limits.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/GPUSupportedLimits#instance_properties)
   */
  maxComputeWorkgroupSizeX: number;

  /**
   * Maximum compute workgroup size y supported by the adapter or device. The default limit is `256`. Check `adapter.limits` before requesting a device with custom limits.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/GPUSupportedLimits#instance_properties)
   */
  maxComputeWorkgroupSizeY: number;

  /**
   * Maximum compute workgroup size z supported by the adapter or device. The default limit is `64`. Check `adapter.limits` before requesting a device with custom limits.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/GPUSupportedLimits#instance_properties)
   */
  maxComputeWorkgroupSizeZ: number;

  /**
   * Maximum compute workgroup storage size supported by the adapter or device. Check `adapter.limits` before requesting a device with custom limits.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/GPUSupportedLimits#instance_properties)
   */
  maxComputeWorkgroupStorageSize: number;

  /**
   * Maximum compute workgroups per dimension supported by the adapter or device. The default limit is `65535`. Check `adapter.limits` before requesting a device with custom limits.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/GPUSupportedLimits#instance_properties)
   */
  maxComputeWorkgroupsPerDimension: number;

  /**
   * Maximum dynamic storage buffers per pipeline layout supported by the adapter or device. The default limit is `4`. Check `adapter.limits` before requesting a device with custom limits.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/GPUSupportedLimits#instance_properties)
   */
  maxDynamicStorageBuffersPerPipelineLayout: number;

  /**
   * Maximum dynamic uniform buffers per pipeline layout supported by the adapter or device. The default limit is `8`. Check `adapter.limits` before requesting a device with custom limits.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/GPUSupportedLimits#instance_properties)
   */
  maxDynamicUniformBuffersPerPipelineLayout: number;

  /**
   * Maximum inter stage shader variables supported by the adapter or device. The default limit is `16`. Check `adapter.limits` before requesting a device with custom limits.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/GPUSupportedLimits#instance_properties)
   */
  maxInterStageShaderVariables: number;

  /**
   * Maximum sampled textures per shader stage supported by the adapter or device. The default limit is `16`. Check `adapter.limits` before requesting a device with custom limits.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/GPUSupportedLimits#instance_properties)
   */
  maxSampledTexturesPerShaderStage: number;

  /**
   * Maximum samplers per shader stage supported by the adapter or device. The default limit is `16`. Check `adapter.limits` before requesting a device with custom limits.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/GPUSupportedLimits#instance_properties)
   */
  maxSamplersPerShaderStage: number;

  /**
   * Maximum storage buffer binding size supported by the adapter or device. Check `adapter.limits` before requesting a device with custom limits.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/GPUSupportedLimits#instance_properties)
   */
  maxStorageBufferBindingSize: number;

  /**
   * Maximum storage buffers per shader stage supported by the adapter or device. The default limit is `8`. Check `adapter.limits` before requesting a device with custom limits.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/GPUSupportedLimits#instance_properties)
   */
  maxStorageBuffersPerShaderStage: number;

  /**
   * Maximum storage textures per shader stage supported by the adapter or device. The default limit is `4`. Check `adapter.limits` before requesting a device with custom limits.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/GPUSupportedLimits#instance_properties)
   */
  maxStorageTexturesPerShaderStage: number;

  /**
   * Maximum texture array layers supported by the adapter or device. The default limit is `256`. Check `adapter.limits` before requesting a device with custom limits.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/GPUSupportedLimits#instance_properties)
   */
  maxTextureArrayLayers: number;

  /**
   * Maximum texture dimension1 d supported by the adapter or device. The default limit is `8192`. Check `adapter.limits` before requesting a device with custom limits.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/GPUSupportedLimits#instance_properties)
   */
  maxTextureDimension1D: number;

  /**
   * Maximum texture dimension2 d supported by the adapter or device. The default limit is `8192`. Check `adapter.limits` before requesting a device with custom limits.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/GPUSupportedLimits#instance_properties)
   */
  maxTextureDimension2D: number;

  /**
   * Maximum texture dimension3 d supported by the adapter or device. The default limit is `2048`. Check `adapter.limits` before requesting a device with custom limits.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/GPUSupportedLimits#instance_properties)
   */
  maxTextureDimension3D: number;

  /**
   * Maximum uniform buffer binding size supported by the adapter or device. Check `adapter.limits` before requesting a device with custom limits.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/GPUSupportedLimits#instance_properties)
   */
  maxUniformBufferBindingSize: number;

  /**
   * Maximum uniform buffers per shader stage supported by the adapter or device. The default limit is `12`. Check `adapter.limits` before requesting a device with custom limits.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/GPUSupportedLimits#instance_properties)
   */
  maxUniformBuffersPerShaderStage: number;

  /**
   * Maximum vertex attributes supported by the adapter or device. The default limit is `16`. Check `adapter.limits` before requesting a device with custom limits.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/GPUSupportedLimits#instance_properties)
   */
  maxVertexAttributes: number;

  /**
   * Maximum vertex buffer array stride supported by the adapter or device. Check `adapter.limits` before requesting a device with custom limits.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/GPUSupportedLimits#instance_properties)
   */
  maxVertexBufferArrayStride: number;

  /**
   * Maximum vertex buffers supported by the adapter or device. The default limit is `8`. Check `adapter.limits` before requesting a device with custom limits.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/GPUSupportedLimits#instance_properties)
   */
  maxVertexBuffers: number;

  /**
   * Minimum storage buffer offset alignment supported by the adapter or device. Check `adapter.limits` before requesting a device with custom limits.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/GPUSupportedLimits#instance_properties)
   */
  minStorageBufferOffsetAlignment: number;

  /**
   * Minimum uniform buffer offset alignment supported by the adapter or device. Check `adapter.limits` before requesting a device with custom limits.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/GPUSupportedLimits#instance_properties)
   */
  minUniformBufferOffsetAlignment: number;

  /**
   * Prototype shared by instances of `GPUSupportedLimits`. Use it to inspect the instance API.
   */
  static prototype: GPUSupportedLimits;

  /**
   * Construct an instance with `new GPUSupportedLimits()`.
   *
   * The **`GPUSupportedLimits`** interface of the WebGPU API describes the limits supported by a GPUAdapter. Available only in secure contexts.
   */
  constructor();
}
