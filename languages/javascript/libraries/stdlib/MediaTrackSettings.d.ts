/**
 * Options for media track. Returned by `MediaStreamTrack.getSettings()`. Supported fields include `aspectRatio`, `autoGainControl`, `backgroundBlur` and `channelCount`.
 */
declare class MediaTrackSettings {

  /**
   * A floating point number specifying the width of the image in pixels divided by its height in pixels, accurate to at least 10 decimal places.
   */
  aspectRatio: number;

  /**
   * A boolean specifying whether automatic gain control (AGC) is enabled. Automatic gain control allows a sound source to manage source media volume changes automatically to maintain a steady overall volume level. This feature is typically used on microphones, although other input sources can also provide it.
   */
  autoGainControl: boolean;

  /**
   * Current background blur reported by `track.getSettings()` after the browser has applied constraints.
   */
  backgroundBlur: boolean;

  /**
   * An integer specifying the number of audio channels present on the track (therefore indicating how many audio samples exist in each audio frame). This is 1 for mono, 2 for stereo, and so forth.
   */
  channelCount: number;

  /**
   * A string uniquely identifying the source of the corresponding `MediaStreamTrack` for the origin corresponding to the browsing session. This ID is valid across multiple browsing sessions for the same origin and is guaranteed to be different for all other origins, so you can safely use it to request that the same source be used for multiple sessions, for example.
   */
  deviceId: string;

  /**
   * Current display surface reported by `track.getSettings()` after the browser has applied constraints.
   */
  displaySurface: string;

  /**
   * A boolean specifying whether echo cancellation is enabled. Echo cancellation attempts to prevent echo effects on a two-way audio connection by reducing or eliminating crosstalk between the user's input and output devices. For example, it might apply a filter that negates the sound produced by the speakers from being included in the microphone's generated input track.
   */
  echoCancellation: boolean | string;

  /**
   * Current facing mode reported by `track.getSettings()` after the browser has applied constraints.
   */
  facingMode: string;

  /**
   * A floating point number specifying how many frames of video per second the track includes. If the value can't be determined for any reason, the value will match the vertical sync rate of the device the user agent is running on.
   */
  frameRate: number;

  /**
   * A string uniquely identifying the group of devices that includes the source for the `MediaStreamTrack`. Two devices (as identified by the `deviceId`) are considered part of the same group if they are from the same physical device. For instance, the audio input and output devices for the speaker and microphone built into a phone would share the same group ID, since they're part of the same physical device.
   */
  groupId: string;

  /**
   * An integer specifying the height of the track's video data in pixels.
   */
  height: number;

  /**
   * A boolean specifying whether noise suppression is enabled. Noise suppression automatically filters the audio to remove background noise, equipment hum, etc., from the sound before delivering it to your code. This feature is typically used on microphones, although other input sources can also provide it.
   */
  noiseSuppression: boolean;

  /**
   * An integer specifying the sample rate in samples per second of the audio data. Common values include 44,100 (standard CD audio), 48,000 (standard digital audio), 96,000 (commonly used in audio mastering and post-production), and 192,000 (used for high-resolution audio in professional recording and mastering sessions).
   */
  sampleRate: number;

  /**
   * An integer specifying the linear size, in bits, of each audio sample. The most commonly used sample size is 16 bits per sample, which is used for CD audio, etc. Other common sample sizes are 8 (for reduced bandwidth requirements) and 24 (for high-resolution professional audio).
   */
  sampleSize: number;

  /**
   * Current torch reported by `track.getSettings()` after the browser has applied constraints.
   */
  torch: boolean;

  /**
   * Current white balance mode reported by `track.getSettings()` after the browser has applied constraints.
   */
  whiteBalanceMode: string;

  /**
   * An integer value specifying the width of the track's video data in pixels.
   */
  width: number;

  /**
   * Current zoom reported by `track.getSettings()` after the browser has applied constraints.
   */
  zoom: number;
}
