/**
 * Options for audio data copy to. Pass to `AudioData.allocationSize()` and `AudioData.copyTo()`. Include `planeIndex`.
 */
declare class AudioDataCopyToOptions {

  /**
   * A string indicating the audio format that the source samples should be converted to when copied to the destination.
   */
  format: AudioSampleFormat;

  /**
   * An integer giving the number of frames to return the size of. If omitted then all frames in the plane will be used, beginning with the frame specified in `frameOffset`.
   */
  frameCount: number;

  /**
   * An integer giving an offset into the plane data indicating which plane to begin from. Defaults to `0`.
   */
  frameOffset: number;

  /**
   * The index of the plane to return the size of.
   */
  planeIndex: number;
}
