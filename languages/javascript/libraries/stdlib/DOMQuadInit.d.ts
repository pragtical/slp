/**
 * Pass an options object to `new DOMQuad()`. Supported fields include `p1`, `p2`, `p3` and `p4`.
 */
declare class DOMQuadInit {

  /**
   * The `DOMQuad` interface's `p1` property holds the `DOMPoint` object that represents one of the four corners of the `DOMQuad`. When created from `DOMQuad.fromRect()`, it is the point (x, y).
   */
  p1: DOMPointInit;

  /**
   * The `DOMQuad` interface's `p2` property holds the `DOMPoint` object that represents one of the four corners of the `DOMQuad`. When created from `DOMQuad.fromRect()`, it is the point (x + width, y).
   */
  p2: DOMPointInit;

  /**
   * The `DOMQuad` interface's `p3` property holds the `DOMPoint` object that represents one of the four corners of the `DOMQuad`. When created from `DOMQuad.fromRect()`, it is the point (x + width, y + height).
   */
  p3: DOMPointInit;

  /**
   * The `DOMQuad` interface's `p4` property holds the `DOMPoint` object that represents one of the four corners of the `DOMQuad`. When created from `DOMQuad.fromRect()`, it is the point (x, y + height).
   */
  p4: DOMPointInit;
}
