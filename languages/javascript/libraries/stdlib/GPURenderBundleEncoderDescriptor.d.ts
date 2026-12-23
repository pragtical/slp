/**
 * Options for GPU render bundle encoder. Pass to `GPUDevice.createRenderBundleEncoder()`. Supported fields include `depthReadOnly` and `stencilReadOnly`.
 */
declare class GPURenderBundleEncoderDescriptor extends GPURenderPassLayout {

  /**
   * A boolean. If `true`, specifies that executing any `GPURenderBundle` created by the `GPURenderBundleEncoder` will not modify the depth component of the `depthStencilFormat` when executed. If omitted, `depthReadOnly` will default to `false`.
   */
  depthReadOnly: boolean;

  /**
   * A boolean. If `true`, specifies that executing any `GPURenderBundle` created by the `GPURenderBundleEncoder` will not modify the stencil component of the `depthStencilFormat` when executed. If omitted, `stencilReadOnly` will default to `false`.
   */
  stencilReadOnly: boolean;
}
