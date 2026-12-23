/**
 * Plane layout interface. Returned by `VideoFrame.copyTo()`.
 */
declare class PlaneLayout {

  /**
   * Required offset for `PlaneLayout`. Returned by `VideoFrame.copyTo()`.
   */
  offset: number;

  /**
   * Required stride for `PlaneLayout`. Returned by `VideoFrame.copyTo()`.
   */
  stride: number;
}
