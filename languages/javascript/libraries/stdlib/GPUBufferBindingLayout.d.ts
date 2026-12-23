/**
 * GPU buffer binding layout interface. Members include `hasDynamicOffset`, `minBindingSize` and `type`.
 */
declare class GPUBufferBindingLayout {

  /**
   * A boolean. If set to `true`, it indicates that this binding requires a dynamic offset, for example as set during a `GPURenderPassEncoder.setBindGroup()` call. If omitted, `hasDynamicOffset` defaults to `false`.
   */
  hasDynamicOffset: boolean;

  /**
   * A number indicating the minimum allowed size, in bytes, of bound buffers. If omitted, `minBindingSize` defaults to 0. If the value is 0, minimum buffer size is ignored during pipeline creation and is instead validated by issued draw/dispatch commands.
   */
  minBindingSize: GPUSize64;

  /**
   * Optional type for `GPUBufferBindingLayout`. Supply the field as `type: GPUBufferBindingType`.
   */
  type: GPUBufferBindingType;
}
