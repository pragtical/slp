/**
 * The **`AnalyserNode`** interface represents a node able to provide real-time frequency and time-domain analysis information. It is an AudioNode that passes the audio stream unchanged from the input to the output, but allows you to take the generated data, process it, and create audio visualizations.
 */
declare class AnalyserNode extends AudioNode {

  /**
   * The **`fftSize`** property of the AnalyserNode interface is an unsigned long value and represents the window size in samples that is used when performing a Fast Fourier Transform (FFT) to get frequency domain data.
   */
  fftSize: number;

  /**
   * The **`frequencyBinCount`** read-only property of the AnalyserNode interface contains the total number of data points available to AudioContext sampleRate. This is half of the value of the AnalyserNode.fftSize. The two methods' indices have a linear relationship with the frequencies they represent, between 0 and the Nyquist frequency.
   */
  frequencyBinCount: number;

  /**
   * The **`maxDecibels`** property of the AnalyserNode interface is a double value representing the maximum power value in the scaling range for the FFT analysis data, for conversion to unsigned byte values — basically, this specifies the maximum value for the range of results when using getByteFrequencyData().
   */
  maxDecibels: number;

  /**
   * The **`minDecibels`** property of the AnalyserNode interface is a double value representing the minimum power value in the scaling range for the FFT analysis data, for conversion to unsigned byte values — basically, this specifies the minimum value for the range of results when using getByteFrequencyData().
   */
  minDecibels: number;

  /**
   * The **`smoothingTimeConstant`** property of the AnalyserNode interface is a double value representing the averaging constant with the last analysis frame. It's basically an average between the current buffer and the last buffer the AnalyserNode processed, and results in a much smoother set of value changes over time.
   */
  smoothingTimeConstant: number;

  /**
   * The **`getByteFrequencyData()`** method of the AnalyserNode interface copies the current frequency data into a Uint8Array (unsigned byte array) passed into it.
   */
  getByteFrequencyData(array: Uint8Array<ArrayBuffer>): void;

  /**
   * The **`getByteTimeDomainData()`** method of the AnalyserNode Interface copies the current waveform, or time-domain, data into a Uint8Array (unsigned byte array) passed into it.
   */
  getByteTimeDomainData(array: Uint8Array<ArrayBuffer>): void;

  /**
   * The **`getFloatFrequencyData()`** method of the AnalyserNode Interface copies the current frequency data into a Float32Array array passed into it.
   */
  getFloatFrequencyData(array: Float32Array<ArrayBuffer>): void;

  /**
   * The **`getFloatTimeDomainData()`** method of the AnalyserNode Interface copies the current waveform, or time-domain, data into a Float32Array array passed into it. Each array value is a sample, the magnitude of the signal at a particular time.
   */
  getFloatTimeDomainData(array: Float32Array<ArrayBuffer>): void;

  /**
   * Prototype shared by instances of `AnalyserNode`. Use it to inspect the instance API.
   */
  static prototype: AnalyserNode;

  /**
   * Construct an instance with `new AnalyserNode(context, options)`.
   *
   * The **`AnalyserNode`** interface represents a node able to provide real-time frequency and time-domain analysis information. It is an AudioNode that passes the audio stream unchanged from the input to the output, but allows you to take the generated data, process it, and create audio visualizations.
   */
  constructor(context: BaseAudioContext, options?: AnalyserOptions);
}
