/**
 * The **`Geolocation`** interface represents an object able to obtain the position of the device programmatically. It gives Web content access to the location of the device. This allows a website or app to offer customized results based on the user's location.
 */
declare class Geolocation {

  /**
   * The **`clearWatch()`** method of the Geolocation interface is used to unregister location/error monitoring handlers previously installed using Geolocation.watchPosition().
   */
  clearWatch(watchId: number): void;

  /**
   * The **`getCurrentPosition()`** method of the Geolocation interface is used to get the current position of the device.
   */
  getCurrentPosition(successCallback: PositionCallback, errorCallback?: PositionErrorCallback | null, options?: PositionOptions): void;

  /**
   * The **`watchPosition()`** method of the Geolocation interface is used to register a handler function that will be called automatically each time the position of the device changes. You can also, optionally, specify an error handling callback function.
   */
  watchPosition(successCallback: PositionCallback, errorCallback?: PositionErrorCallback | null, options?: PositionOptions): number;

  /**
   * Prototype shared by instances of `Geolocation`. Use it to inspect the instance API.
   */
  static prototype: Geolocation;

  /**
   * Construct an instance with `new Geolocation()`.
   *
   * The **`Geolocation`** interface represents an object able to obtain the position of the device programmatically. It gives Web content access to the location of the device. This allows a website or app to offer customized results based on the user's location.
   */
  constructor();
}
