/**
 * The legacy **`PerformanceNavigation`** interface represents information about how the navigation to the current document was done.
 */
declare class PerformanceNavigation {

  /**
   * The legacy **`PerformanceNavigation.redirectCount`** read-only property returns an unsigned short representing the number of REDIRECTs done before reaching the page.
   */
  redirectCount: number;

  /**
   * The legacy **`PerformanceNavigation.type`** read-only property returns an unsigned short containing a constant describing how the navigation to this page was done.
   */
  type: number;

  /**
   * The **`toJSON()`** method of the PerformanceNavigation interface is a serializer; it returns a JSON representation of the PerformanceNavigation object.
   */
  toJSON(): any;

  /**
   * Named value for navigate on `PerformanceNavigation`. Compare against `PerformanceNavigation.TYPE_NAVIGATE` to avoid depending on the numeric code.
   */
  TYPE_NAVIGATE: 0;

  /**
   * Named value for reload on `PerformanceNavigation`. Compare against `PerformanceNavigation.TYPE_RELOAD` to avoid depending on the numeric code.
   */
  TYPE_RELOAD: 1;

  /**
   * Named value for back forward on `PerformanceNavigation`. Compare against `PerformanceNavigation.TYPE_BACK_FORWARD` to avoid depending on the numeric code.
   */
  TYPE_BACK_FORWARD: 2;

  /**
   * Named value for reserved on `PerformanceNavigation`. Compare against `PerformanceNavigation.TYPE_RESERVED` to avoid depending on the numeric code.
   */
  TYPE_RESERVED: 255;

  /**
   * Prototype shared by instances of `PerformanceNavigation`. Use it to inspect the instance API.
   */
  static prototype: PerformanceNavigation;

  /**
   * Construct an instance with `new PerformanceNavigation()`.
   *
   * The legacy **`PerformanceNavigation`** interface represents information about how the navigation to the current document was done.
   */
  constructor();

  /**
   * Named value for navigate on `PerformanceNavigation`. Compare against `PerformanceNavigation.TYPE_NAVIGATE` to avoid depending on the numeric code.
   */
  static TYPE_NAVIGATE: 0;

  /**
   * Named value for reload on `PerformanceNavigation`. Compare against `PerformanceNavigation.TYPE_RELOAD` to avoid depending on the numeric code.
   */
  static TYPE_RELOAD: 1;

  /**
   * Named value for back forward on `PerformanceNavigation`. Compare against `PerformanceNavigation.TYPE_BACK_FORWARD` to avoid depending on the numeric code.
   */
  static TYPE_BACK_FORWARD: 2;

  /**
   * Named value for reserved on `PerformanceNavigation`. Compare against `PerformanceNavigation.TYPE_RESERVED` to avoid depending on the numeric code.
   */
  static TYPE_RESERVED: 255;
}
