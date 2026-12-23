/**
 * The **`KHR_parallel_shader_compile`** extension is part of the WebGL API and enables a non-blocking poll operation, so that compile/link status availability (COMPLETION_STATUS_KHR) can be queried without potentially incurring stalls. In other words you can check the status of your shaders compiling without blocking the runtime.
 */
declare class KHR_parallel_shader_compile {

  /**
   * Named value for status khr on `KHR_parallel_shader_compile`. Compare against `KHR_parallel_shader_compile.COMPLETION_STATUS_KHR` to avoid depending on the numeric code.
   */
  COMPLETION_STATUS_KHR: 0x91B1;
}
