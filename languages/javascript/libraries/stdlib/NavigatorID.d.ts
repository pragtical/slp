/**
 * Navigator ID interface. Members include `appCodeName`, `appName`, `appVersion` and `platform`.
 */
declare class NavigatorID {

  /**
   * The `appCodeName` read-only property of the `Navigator` interface is always `"Mozilla"`, in any browser. This property is kept only for compatibility purposes.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Navigator/appCodeName)
   */
  appCodeName: string;

  /**
   * The `appName` read-only property of the `Navigator` interface is always `"Netscape"`, in any browser. This property is kept only for compatibility purposes.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Navigator/appName)
   */
  appName: string;

  /**
   * The `Navigator.appVersion` read-only property of the `Navigator` interface returns a string representing version information about the browser.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Navigator/appVersion)
   */
  appVersion: string;

  /**
   * The `platform` property read-only property of the `Navigator` interface returns a string identifying the platform on which the user's browser is running.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Navigator/platform)
   */
  platform: string;

  /**
   * The `product` read-only property of the `Navigator` interface is always `"Gecko"`, in any browser. This property is kept only for compatibility purposes.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Navigator/product)
   */
  product: string;

  /**
   * The `Navigator.productSub` read-only property that returns either the string "20030107", or the string "20100101".
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Navigator/productSub)
   */
  productSub: string;

  /**
   * The `Navigator.userAgent` read-only property of the `Navigator` interface returns the `User-Agent` (UA) string for the current browser.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Navigator/userAgent)
   */
  userAgent: string;

  /**
   * The `vendor` read-only property of the `Navigator` interface is always either `"Google Inc."`, `"Apple Computer, Inc."`, or (in Firefox) the empty string.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Navigator/vendor)
   */
  vendor: string;

  /**
   * The `vendorSub` read-only property of the `Navigator` interface is always the empty string, in any browser.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Navigator/vendorSub)
   */
  vendorSub: string;
}
