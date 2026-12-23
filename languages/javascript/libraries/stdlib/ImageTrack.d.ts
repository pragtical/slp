/**
 * The **`ImageTrack`** interface of the WebCodecs API represents an individual image track. Available only in secure contexts.
 */
declare class ImageTrack {

  /**
   * The **`animated`** property of the ImageTrack interface returns true if the track is animated and therefore has multiple frames.
   */
  animated: boolean;

  /**
   * The **`frameCount`** property of the ImageTrack interface returns the number of frames in the track.
   */
  frameCount: number;

  /**
   * The **`repetitionCount`** property of the ImageTrack interface returns the number of repetitions of this track.
   */
  repetitionCount: number;

  /**
   * The **`selected`** property of the ImageTrack interface returns true if the track is selected for decoding.
   */
  selected: boolean;

  /**
   * Prototype shared by instances of `ImageTrack`. Use it to inspect the instance API.
   */
  static prototype: ImageTrack;

  /**
   * Construct an instance with `new ImageTrack()`.
   *
   * The **`ImageTrack`** interface of the WebCodecs API represents an individual image track. Available only in secure contexts.
   */
  constructor();
}
