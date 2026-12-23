/**
 * Photo capabilities interface. Returned by `ImageCapture.getPhotoCapabilities()`.
 */
declare class PhotoCapabilities {

  /**
   * Fill light mode reported in `PhotoCapabilities`. Check whether the value is available before using it.
   */
  fillLightMode: FillLightMode[];

  /**
   * Image height reported in `PhotoCapabilities`. Check whether the value is available before using it.
   */
  imageHeight: MediaSettingsRange;

  /**
   * Image width reported in `PhotoCapabilities`. Check whether the value is available before using it.
   */
  imageWidth: MediaSettingsRange;

  /**
   * Red eye reduction reported in `PhotoCapabilities`. Check whether the value is available before using it.
   */
  redEyeReduction: RedEyeReduction;
}
