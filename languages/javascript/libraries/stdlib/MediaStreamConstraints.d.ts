/**
 * Options for media stream. Pass to `MediaDevices.getUserMedia()`. Supported fields include `audio`, `peerIdentity`, `preferCurrentTab` and `video`.
 */
declare class MediaStreamConstraints {

  /**
   * A boolean or a `MediaTrackConstraints` instance; the default value is `false`.
   */
  audio: boolean | MediaTrackConstraints;

  /**
   * A string which specifies the target peer identity for the `RTCPeerConnection`. If this value is set (it defaults to `null`), the `RTCPeerConnection` will not connect to a remote peer unless it can successfully authenticate with the given name.
   */
  peerIdentity: string;

  /**
   * A boolean; a value of `true` instructs the browser to offer the current tab as the most prominent capture source, that is, as a separate "This Tab" option in the "Choose what to share" options presented to the user.
   */
  preferCurrentTab: boolean;

  /**
   * A boolean or a `MediaTrackConstraints` instance; the default value is `true`.
   */
  video: boolean | MediaTrackConstraints;
}
