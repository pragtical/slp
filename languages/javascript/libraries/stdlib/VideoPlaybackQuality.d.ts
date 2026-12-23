/**
 * A **`VideoPlaybackQuality`** object is returned by the HTMLVideoElement.getVideoPlaybackQuality() method and contains metrics that can be used to determine the playback quality of a video.
 */
declare class VideoPlaybackQuality {

  /**
   * The VideoPlaybackQuality interface's read-only **`corruptedVideoFrames`** property the number of corrupted video frames that have been received since the <video> element was last loaded or reloaded.
   */
  corruptedVideoFrames: number;

  /**
   * The read-only **`creationTime`** property on the VideoPlaybackQuality interface reports the number of milliseconds since the browsing context was created this quality sample was recorded.
   */
  creationTime: DOMHighResTimeStamp;

  /**
   * The read-only **`droppedVideoFrames`** property of the VideoPlaybackQuality interface returns the number of video frames which have been dropped rather than being displayed since the last time the media was loaded into the HTMLVideoElement.
   */
  droppedVideoFrames: number;

  /**
   * The VideoPlaybackQuality interface's **`totalVideoFrames`** read-only property returns the total number of video frames that have been displayed or dropped since the media was loaded.
   */
  totalVideoFrames: number;

  /**
   * Prototype shared by instances of `VideoPlaybackQuality`. Use it to inspect the instance API.
   */
  static prototype: VideoPlaybackQuality;

  /**
   * Construct an instance with `new VideoPlaybackQuality()`.
   *
   * A **`VideoPlaybackQuality`** object is returned by the HTMLVideoElement.getVideoPlaybackQuality() method and contains metrics that can be used to determine the playback quality of a video.
   */
  constructor();
}
