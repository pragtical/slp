/**
 * The **`AudioParamMap`** interface of the Web Audio API represents an iterable and read-only set of multiple audio parameters.
 */
declare class AudioParamMap extends ReadonlyMap {

  /**
   * Call the supplied function for each entry in iteration order. The callback's return value is ignored.
   */
  forEach(callbackfn: (value: AudioParam, key: string, parent: AudioParamMap) => void, thisArg?: any): void;

  /**
   * Prototype shared by instances of `AudioParamMap`. Use it to inspect the instance API.
   */
  static prototype: AudioParamMap;

  /**
   * Construct an instance with `new AudioParamMap()`.
   *
   * The **`AudioParamMap`** interface of the Web Audio API represents an iterable and read-only set of multiple audio parameters.
   */
  constructor();
}
