/**
 * Options for GPU external texture. Pass to `GPUDevice.importExternalTexture()`. Include `source`.
 */
declare class GPUExternalTextureDescriptor extends GPUObjectDescriptorBase {

  /**
   * An enumerated value specifying the color space to use for the video frame. Possible values are `"srgb"` and `"display-p3"`. If omitted, `colorSpace` defaults to `"srgb"`.
   */
  colorSpace: PredefinedColorSpace;

  /**
   * The `HTMLVideoElement` or `VideoFrame` source of the video snapshot.
   */
  source: HTMLVideoElement | VideoFrame;
}
