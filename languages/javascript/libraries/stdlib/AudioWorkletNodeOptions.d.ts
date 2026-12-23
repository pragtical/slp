/**
 * Options for audio worklet node. Supported fields include `numberOfInputs`, `numberOfOutputs`, `outputChannelCount` and `parameterData`.
 */
declare class AudioWorkletNodeOptions extends AudioNodeOptions {

  /**
   * The value to initialize the `numberOfInputs` property to. Defaults to 1.
   */
  numberOfInputs: number;

  /**
   * The value to initialize the `numberOfOutputs` property to. Defaults to 1.
   */
  numberOfOutputs: number;

  /**
   * An array defining the number of channels for each output. For example, _outputChannelCount: \[n, m]_ specifies the number of channels in the first output to be _n_ and the second output to be _m_. The array length must match `numberOfOutputs`.
   */
  outputChannelCount: number[];

  /**
   * An object containing the initial values of custom `AudioParam` objects on this node (in its `parameters` property), with `key` being the name of a custom parameter and `value` being its initial value.
   */
  parameterData: Record<string, number>;

  /**
   * Any additional data that can be used for custom initialization of the underlying `AudioWorkletProcessor`.
   */
  processorOptions: any;
}
