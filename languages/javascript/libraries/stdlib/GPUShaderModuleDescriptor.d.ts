/**
 * Options for GPU shader module. Pass to `GPUDevice.createShaderModule()`. Include `code`.
 */
declare class GPUShaderModuleDescriptor extends GPUObjectDescriptorBase {

  /**
   * A string representing the WGSL source code for the shader module.
   */
  code: string;
}
