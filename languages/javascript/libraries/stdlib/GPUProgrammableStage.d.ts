/**
 * GPU programmable stage interface. Members include `constants`, `entryPoint` and `module`.
 */
declare class GPUProgrammableStage {

  /**
   * Optional constants for `GPUProgrammableStage`. Supply the field as `constants: Record<string, GPUPipelineConstantValue>`.
   */
  constants: Record<string, GPUPipelineConstantValue>;

  /**
   * The name of the function in the `module` that this stage will use to perform its work. The corresponding shader function must have the `@vertex` attribute to be identified as this entry point. See Entry Point Declaration for more information.
   */
  entryPoint: string;

  /**
   * Required module for `GPUProgrammableStage`. Supply the field as `module: GPUShaderModule`.
   */
  module: GPUShaderModule;
}
