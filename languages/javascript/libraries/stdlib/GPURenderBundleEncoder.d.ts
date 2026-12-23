/**
 * The **`GPURenderBundleEncoder`** interface of the WebGPU API is used to pre-record bundles of commands. Available only in secure contexts.
 */
declare class GPURenderBundleEncoder extends GPUBindingCommandsMixin,GPUDebugCommandsMixin,GPUObjectBase,GPURenderCommandsMixin {

  /**
   * The **`finish()`** method of the GPURenderBundleEncoder interface completes recording of the current render bundle command sequence, returning a GPURenderBundle object that can be passed into a GPURenderPassEncoder.executeBundles() call to execute those commands in a specific render pass.
   */
  finish(descriptor?: GPURenderBundleDescriptor): GPURenderBundle;

  /**
   * Prototype shared by instances of `GPURenderBundleEncoder`. Use it to inspect the instance API.
   */
  static prototype: GPURenderBundleEncoder;

  /**
   * Construct an instance with `new GPURenderBundleEncoder()`.
   *
   * The **`GPURenderBundleEncoder`** interface of the WebGPU API is used to pre-record bundles of commands. Available only in secure contexts.
   */
  constructor();
}
