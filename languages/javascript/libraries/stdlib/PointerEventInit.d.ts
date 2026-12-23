/**
 * Pass an options object to `new PointerEvent()`. Supported fields include `altitudeAngle`, `azimuthAngle`, `coalescedEvents` and `height`.
 */
declare class PointerEventInit extends MouseEventInit {

  /**
   * A number that sets the value of the instance's `PointerEvent.altitudeAngle`.
   */
  altitudeAngle: number;

  /**
   * A number that sets the value of the instance's `PointerEvent.azimuthAngle`.
   */
  azimuthAngle: number;

  /**
   * Optional coalesced events for `PointerEventInit`. Supply the field as `coalescedEvents: PointerEvent[]`.
   */
  coalescedEvents: PointerEvent[];

  /**
   * A number, defaulting to `1`, that sets the value of the instance's `PointerEvent.height`.
   */
  height: number;

  /**
   * A boolean value, defaulting to `false` that sets the value of the instance's `PointerEvent.isPrimary`.
   */
  isPrimary: boolean;

  /**
   * A number, defaulting to `0`, that sets the value of the instance's `PointerEvent.pointerId`.
   */
  pointerId: number;

  /**
   * A string, defaulting to `""` that sets the value of the instance's `PointerEvent.pointerType`.
   */
  pointerType: string;

  /**
   * Optional predicted events for `PointerEventInit`. Supply the field as `predictedEvents: PointerEvent[]`.
   */
  predictedEvents: PointerEvent[];

  /**
   * A number, defaulting to `0`, that sets the value of the instance's `PointerEvent.pressure`.
   */
  pressure: number;

  /**
   * A number, defaulting to `0`, that sets the value of the instance's `PointerEvent.tangentialPressure`.
   */
  tangentialPressure: number;

  /**
   * A number that sets the value of the instance's `PointerEvent.tiltX`.
   */
  tiltX: number;

  /**
   * A number that sets the value of the instance's `PointerEvent.tiltY`.
   */
  tiltY: number;

  /**
   * A number, defaulting to `0`, that sets the value of the instance's `PointerEvent.twist`.
   */
  twist: number;

  /**
   * A number, defaulting to `1`, that sets the value of the instance's `PointerEvent.width`.
   */
  width: number;
}
