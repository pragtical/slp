/**
 * The **`GeolocationPosition`** interface represents the position of the concerned device at a given time. The position, represented by a GeolocationCoordinates object, comprehends the 2D position of the device, on a spheroid representing the Earth, but also its altitude and its speed. Available only in secure contexts.
 */
declare class GeolocationPosition {

  /**
   * The **`coords`** read-only property of the GeolocationPosition interface returns a GeolocationCoordinates object representing a geographic position. It contains the location, that is longitude and latitude on the Earth, the altitude, and the speed of the object concerned, regrouped inside the returned value. It also contains accuracy information about these values.
   */
  coords: GeolocationCoordinates;

  /**
   * The **`timestamp`** read-only property of the GeolocationPosition interface represents the date and time that the position was acquired by the device.
   */
  timestamp: EpochTimeStamp;

  /**
   * The **`toJSON()`** method of the GeolocationPosition interface is a serializer; it returns a JSON representation of the GeolocationPosition object.
   */
  toJSON(): any;

  /**
   * Prototype shared by instances of `GeolocationPosition`. Use it to inspect the instance API.
   */
  static prototype: GeolocationPosition;

  /**
   * Construct an instance with `new GeolocationPosition()`.
   *
   * The **`GeolocationPosition`** interface represents the position of the concerned device at a given time. The position, represented by a GeolocationCoordinates object, comprehends the 2D position of the device, on a spheroid representing the Earth, but also its altitude and its speed. Available only in secure contexts.
   */
  constructor();
}
