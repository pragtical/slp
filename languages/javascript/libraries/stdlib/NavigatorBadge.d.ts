/**
 * Available only in secure contexts.
 */
declare class NavigatorBadge {

  /**
   * The `clearAppBadge()` method of the `Navigator` interface clears a badge on the current app's icon by setting it to `nothing`. The value `nothing` indicates that no badge is currently set, and the status of the badge is _cleared_.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Navigator/clearAppBadge)
   */
  clearAppBadge(): Promise<void>;

  /**
   * The `setAppBadge()` method of the `Navigator` interface sets a badge on the icon associated with this app. If a value is passed to the method, this will be set as the value of the badge. Otherwise the badge will display as a dot, or other indicator as defined by the platform.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Navigator/setAppBadge)
   */
  setAppBadge(contents?: number): Promise<void>;
}
