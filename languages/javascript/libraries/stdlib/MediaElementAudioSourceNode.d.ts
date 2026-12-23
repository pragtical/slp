/**
 * The **`MediaElementAudioSourceNode`** interface represents an audio source consisting of an HTML <audio> or <video> element. It is an AudioNode that acts as an audio source.
 */
declare class MediaElementAudioSourceNode extends AudioNode {

  /**
   * The MediaElementAudioSourceNode interface's read-only **`mediaElement`** property indicates the HTMLMediaElement that contains the audio track from which the node is receiving audio.
   */
  mediaElement: HTMLMediaElement;

  /**
   * Prototype shared by instances of `MediaElementAudioSourceNode`. Use it to inspect the instance API.
   */
  static prototype: MediaElementAudioSourceNode;

  /**
   * Construct an instance with `new MediaElementAudioSourceNode(context, options)`.
   *
   * The **`MediaElementAudioSourceNode`** interface represents an audio source consisting of an HTML <audio> or <video> element. It is an AudioNode that acts as an audio source.
   */
  constructor(context: AudioContext, options: MediaElementAudioSourceOptions);
}
