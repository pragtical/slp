/**
 * The **`IIRFilterNode`** interface of the Web Audio API is an AudioNode processor which implements a general infinite impulse response (IIR) filter; this type of filter can be used to implement tone control devices and graphic equalizers as well. It lets the parameters of the filter response be specified, so that it can be tuned as needed.
 */
declare class IIRFilterNode extends AudioNode {

  /**
   * The **`getFrequencyResponse()`** method of the IIRFilterNode interface takes the current filtering algorithm's settings and calculates the frequency response for frequencies specified in a specified array of frequencies.
   */
  getFrequencyResponse(frequencyHz: Float32Array<ArrayBuffer>, magResponse: Float32Array<ArrayBuffer>, phaseResponse: Float32Array<ArrayBuffer>): void;

  /**
   * Prototype shared by instances of `IIRFilterNode`. Use it to inspect the instance API.
   */
  static prototype: IIRFilterNode;

  /**
   * Construct an instance with `new IIRFilterNode(context, options)`.
   *
   * The **`IIRFilterNode`** interface of the Web Audio API is an AudioNode processor which implements a general infinite impulse response (IIR) filter; this type of filter can be used to implement tone control devices and graphic equalizers as well. It lets the parameters of the filter response be specified, so that it can be tuned as needed.
   */
  constructor(context: BaseAudioContext, options: IIRFilterOptions);
}
