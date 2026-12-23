/**
 * The **`MediaStreamAudioSourceNode`** interface is a type of AudioNode which operates as an audio source whose media is received from a MediaStream obtained using the WebRTC or Media Capture and Streams APIs.
 */
declare class MediaStreamAudioSourceNode extends AudioNode {

  /**
   * The MediaStreamAudioSourceNode interface's read-only **`mediaStream`** property indicates the MediaStream that contains the audio track from which the node is receiving audio.
   */
  mediaStream: MediaStream;

  /**
   * Prototype shared by instances of `MediaStreamAudioSourceNode`. Use it to inspect the instance API.
   */
  static prototype: MediaStreamAudioSourceNode;

  /**
   * Construct an instance with `new MediaStreamAudioSourceNode(context, options)`.
   *
   * The **`MediaStreamAudioSourceNode`** interface is a type of AudioNode which operates as an audio source whose media is received from a MediaStream obtained using the WebRTC or Media Capture and Streams APIs.
   */
  constructor(context: AudioContext, options: MediaStreamAudioSourceOptions);
}
