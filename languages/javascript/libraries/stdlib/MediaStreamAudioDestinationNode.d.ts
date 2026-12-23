/**
 * The **`MediaStreamAudioDestinationNode`** interface represents an audio destination consisting of a WebRTC MediaStream with a single AudioMediaStreamTrack, which can be used in a similar way to a MediaStream obtained from navigator.mediaDevices.getUserMedia().
 */
declare class MediaStreamAudioDestinationNode extends AudioNode {

  /**
   * The **`stream`** property of the AudioContext interface represents a MediaStream containing a single audio MediaStreamTrack with the same number of channels as the node itself.
   */
  stream: MediaStream;

  /**
   * Prototype shared by instances of `MediaStreamAudioDestinationNode`. Use it to inspect the instance API.
   */
  static prototype: MediaStreamAudioDestinationNode;

  /**
   * Construct an instance with `new MediaStreamAudioDestinationNode(context, options)`.
   *
   * The **`MediaStreamAudioDestinationNode`** interface represents an audio destination consisting of a WebRTC MediaStream with a single AudioMediaStreamTrack, which can be used in a similar way to a MediaStream obtained from navigator.mediaDevices.getUserMedia().
   */
  constructor(context: AudioContext, options?: AudioNodeOptions);
}
