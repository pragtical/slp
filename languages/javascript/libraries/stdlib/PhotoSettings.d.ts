/**
 * Options for photo. Pass to `ImageCapture.takePhoto()`. Supported fields include `fillLightMode`, `imageHeight`, `imageWidth` and `redEyeReduction`.
 */
declare class PhotoSettings {

  /**
   * The flash setting of the capture device, one of
   */
  fillLightMode: FillLightMode;

  /**
   * The desired image height as an integer. The user agent
   */
  imageHeight: number;

  /**
   * The desired image width as an integer. The user agent
   */
  imageWidth: number;

  /**
   * A boolean indicating whether the red-eye reduction
   */
  redEyeReduction: boolean;
}
