/**
 * The Web Audio API's **`AudioParam`** interface represents an audio-related parameter, usually a parameter of an AudioNode (such as GainNode.gain).
 */
declare class AudioParam {

  /**
   * Either `"a-rate"`, or `"k-rate"` string which represents an automation rate of this `AudioParam`. Defaults to `"a-rate"`.
   */
  automationRate: AutomationRate;

  /**
   * The **`defaultValue`** read-only property of the AudioParam interface represents the initial value of the attributes as defined by the specific AudioNode creating the AudioParam.
   */
  defaultValue: number;

  /**
   * The **`maxValue`** read-only property of the AudioParam interface represents the maximum possible value for the parameter's nominal (effective) range.
   */
  maxValue: number;

  /**
   * The **`minValue`** read-only property of the AudioParam interface represents the minimum possible value for the parameter's nominal (effective) range.
   */
  minValue: number;

  /**
   * The **`value`** property of the AudioParam interface gets or sets the value of this AudioParam at the current time. Initially, the value is set to AudioParam.defaultValue.
   */
  value: number;

  /**
   * The **`cancelAndHoldAtTime()`** method of the AudioParam interface cancels all scheduled future changes to the AudioParam but holds its value at a given time until further changes are made using other methods.
   */
  cancelAndHoldAtTime(cancelTime: number): AudioParam;

  /**
   * The **`cancelScheduledValues()`** method of the AudioParam Interface cancels all scheduled future changes to the AudioParam.
   */
  cancelScheduledValues(cancelTime: number): AudioParam;

  /**
   * The **`exponentialRampToValueAtTime()`** method of the AudioParam Interface schedules a gradual exponential change in the value of the AudioParam. The change starts at the time specified for the previous event, follows an exponential ramp to the new value given in the value parameter, and reaches the new value at the time given in the endTime parameter.
   */
  exponentialRampToValueAtTime(value: number, endTime: number): AudioParam;

  /**
   * The **`linearRampToValueAtTime()`** method of the AudioParam Interface schedules a gradual linear change in the value of the AudioParam. The change starts at the time specified for the previous event, follows a linear ramp to the new value given in the value parameter, and reaches the new value at the time given in the endTime parameter.
   */
  linearRampToValueAtTime(value: number, endTime: number): AudioParam;

  /**
   * The **`setTargetAtTime()`** method of the AudioParam interface schedules the start of a gradual change to the AudioParam value. This is useful for decay or release portions of ADSR envelopes.
   */
  setTargetAtTime(target: number, startTime: number, timeConstant: number): AudioParam;

  /**
   * The **`setValueAtTime()`** method of the AudioParam interface schedules an instant change to the AudioParam value at a precise time, as measured against AudioContext.currentTime. The new value is given in the value parameter.
   */
  setValueAtTime(value: number, startTime: number): AudioParam;

  /**
   * The **`setValueCurveAtTime()`** method of the AudioParam interface schedules the parameter's value to change following a curve defined by a list of values.
   */
  setValueCurveAtTime(values: number[] | Float32Array, startTime: number, duration: number): AudioParam;

  /**
   * The **`setValueCurveAtTime()`** method of the AudioParam interface schedules the parameter's value to change following a curve defined by a list of values.
   */
  setValueCurveAtTime(values: Iterable<number>, startTime: number, duration: number): AudioParam;

  /**
   * Prototype shared by instances of `AudioParam`. Use it to inspect the instance API.
   */
  static prototype: AudioParam;

  /**
   * Construct an instance with `new AudioParam()`.
   *
   * The Web Audio API's **`AudioParam`** interface represents an audio-related parameter, usually a parameter of an AudioNode (such as GainNode.gain).
   */
  constructor();
}
