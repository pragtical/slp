/**
 * The **`Screen`** interface represents a screen, usually the one on which the current window is being rendered, and is obtained using window.screen.
 */
declare class Screen {

  /**
   * The read-only Screen interface's **`availHeight`** property returns the height, in CSS pixels, of the space available for Web content on the screen. Since Screen is exposed on the Window interface's window.screen property, you access availHeight using window.screen.availHeight.
   */
  availHeight: number;

  /**
   * The **`Screen.availWidth`** property returns the amount of horizontal space (in CSS pixels) available to the window.
   */
  availWidth: number;

  /**
   * The **`Screen.colorDepth`** read-only property returns the color depth of the screen. Per the CSSOM, some implementations return 24 for compatibility reasons. See the browser compatibility section for those that don't.
   */
  colorDepth: number;

  /**
   * The **`Screen.height`** read-only property returns the height of the screen in CSS pixels.
   */
  height: number;

  /**
   * The **`orientation`** read-only property of the Screen interface returns the current orientation of the screen.
   */
  orientation: ScreenOrientation;

  /**
   * Returns the bit depth of the screen. Per the CSSOM, some implementations return 24 for compatibility reasons. See the browser compatibility section for those that don't.
   */
  pixelDepth: number;

  /**
   * The **`Screen.width`** read-only property returns the width of the screen in CSS pixels.
   */
  width: number;

  /**
   * Prototype shared by instances of `Screen`. Use it to inspect the instance API.
   */
  static prototype: Screen;

  /**
   * Construct an instance with `new Screen()`.
   *
   * The **`Screen`** interface represents a screen, usually the one on which the current window is being rendered, and is obtained using window.screen.
   */
  constructor();
}
