/**
 * Navigator on line interface. Members include `onLine`.
 */
declare class NavigatorOnLine {

  /**
   * The `onLine` read-only property of the `Navigator` interface returns whether the device is connected to the network, with `true` meaning online and `false` meaning offline. The property's value changes after the browser checks its network connection, usually when the user follows links or when a script requests a remote page. For example, the property should return `false` when users click links soon after they lose internet connection. When its value changes, an `online` or `offline` event is fired on the `window`.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Navigator/onLine)
   */
  onLine: boolean;
}
