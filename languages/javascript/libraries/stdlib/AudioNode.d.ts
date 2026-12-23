/**
 * The **`AudioNode`** interface is a generic interface for representing an audio processing module.
 */
declare class AudioNode extends EventTarget {

  /**
   * The **`channelCount`** property of the AudioNode interface represents an integer used to determine how many channels are used when up-mixing and down-mixing connections to any inputs to the node.
   */
  channelCount: number;

  /**
   * The **`channelCountMode`** property of the AudioNode interface represents an enumerated value describing the way channels must be matched between the node's inputs and outputs.
   */
  channelCountMode: ChannelCountMode;

  /**
   * The **`channelInterpretation`** property of the AudioNode interface represents an enumerated value describing how input channels are mapped to output channels when the number of inputs/outputs is different. For example, this setting defines how a mono input will be up-mixed to a stereo or 5.1 channel output, or how a quad channel input will be down-mixed to a stereo or mono output.
   */
  channelInterpretation: ChannelInterpretation;

  /**
   * The read-only **`context`** property of the AudioNode interface returns the associated BaseAudioContext, that is the object representing the processing graph the node is participating in.
   */
  context: BaseAudioContext;

  /**
   * The **`numberOfInputs`** property of the AudioNode interface returns the number of inputs feeding the node. Source nodes are defined as nodes having a numberOfInputs property with a value of 0.
   */
  numberOfInputs: number;

  /**
   * The **`numberOfOutputs`** property of the AudioNode interface returns the number of outputs coming out of the node. Destination nodes — like AudioDestinationNode — have a value of 0 for this attribute.
   */
  numberOfOutputs: number;

  /**
   * The **`connect()`** method of the AudioNode interface lets you connect one of the node's outputs to a target, which may be either another AudioNode (thereby directing the sound data to the specified node) or an AudioParam, so that the node's output data is automatically used to change the value of that parameter over time.
   */
  connect(destinationNode: AudioNode, output?: number, input?: number): AudioNode;

  /**
   * The **`connect()`** method of the AudioNode interface lets you connect one of the node's outputs to a target, which may be either another AudioNode (thereby directing the sound data to the specified node) or an AudioParam, so that the node's output data is automatically used to change the value of that parameter over time.
   */
  connect(destinationParam: AudioParam, output?: number): void;

  /**
   * The **`disconnect()`** method of the AudioNode interface lets you disconnect one or more nodes from the node on which the method is called.
   */
  disconnect(): void;

  /**
   * The **`disconnect()`** method of the AudioNode interface lets you disconnect one or more nodes from the node on which the method is called.
   */
  disconnect(output: number): void;

  /**
   * The **`disconnect()`** method of the AudioNode interface lets you disconnect one or more nodes from the node on which the method is called.
   */
  disconnect(destinationNode: AudioNode): void;

  /**
   * The **`disconnect()`** method of the AudioNode interface lets you disconnect one or more nodes from the node on which the method is called.
   */
  disconnect(destinationNode: AudioNode, output: number): void;

  /**
   * The **`disconnect()`** method of the AudioNode interface lets you disconnect one or more nodes from the node on which the method is called.
   */
  disconnect(destinationNode: AudioNode, output: number, input: number): void;

  /**
   * The **`disconnect()`** method of the AudioNode interface lets you disconnect one or more nodes from the node on which the method is called.
   */
  disconnect(destinationParam: AudioParam): void;

  /**
   * The **`disconnect()`** method of the AudioNode interface lets you disconnect one or more nodes from the node on which the method is called.
   */
  disconnect(destinationParam: AudioParam, output: number): void;

  /**
   * Prototype shared by instances of `AudioNode`. Use it to inspect the instance API.
   */
  static prototype: AudioNode;

  /**
   * Construct an instance with `new AudioNode()`.
   *
   * The **`AudioNode`** interface is a generic interface for representing an audio processing module.
   */
  constructor();
}
