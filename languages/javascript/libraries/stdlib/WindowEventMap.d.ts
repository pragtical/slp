/**
 * Extends `GlobalEventHandlersEventMap,WindowEventHandlersEventMap` with window event map behavior. Pass to `addEventListener()` and `removeEventListener()`.
 */
declare class WindowEventMap extends GlobalEventHandlersEventMap,WindowEventHandlersEventMap {

  /**
   * The `DOMContentLoaded` event supplies a `Event` to a listener registered for this name.
   */
  DOMContentLoaded: Event;

  /**
   * The `devicemotion` event supplies a `DeviceMotionEvent` to a listener registered for this name.
   */
  devicemotion: DeviceMotionEvent;

  /**
   * The `deviceorientation` event supplies a `DeviceOrientationEvent` to a listener registered for this name.
   */
  deviceorientation: DeviceOrientationEvent;

  /**
   * The `deviceorientationabsolute` event supplies a `DeviceOrientationEvent` to a listener registered for this name.
   */
  deviceorientationabsolute: DeviceOrientationEvent;

  /**
   * The `gamepadconnected` event supplies a `GamepadEvent` to a listener registered for this name.
   */
  gamepadconnected: GamepadEvent;

  /**
   * The `gamepaddisconnected` event supplies a `GamepadEvent` to a listener registered for this name.
   */
  gamepaddisconnected: GamepadEvent;

  /**
   * The `orientationchange` event supplies a `Event` to a listener registered for this name.
   */
  orientationchange: Event;
}
