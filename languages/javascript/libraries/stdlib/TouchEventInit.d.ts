/**
 * Pass an options object to `new TouchEvent()`. Supported fields include `changedTouches`, `targetTouches` and `touches`.
 */
declare class TouchEventInit extends EventModifierInit {

  /**
   * and defaulting to `[]`, of type `Touch[]`, that is a list of objects for every point of contact which contributed to the event.
   */
  changedTouches: Touch[];

  /**
   * A `TouchList`, defaulting to an empty one, that is a list of objects for every point of contact that is touching the surface
   */
  targetTouches: Touch[];

  /**
   * A `TouchList`, defaulting to an empty one, that is a list of objects for every point of contact currently touching the surface.
   */
  touches: Touch[];
}
