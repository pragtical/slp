/**
 * Options for DOM matrix2 d. Pass to `CanvasPattern.setTransform()` and `SVGTransform.setMatrix()`. Supported fields include `a`, `b`, `c` and `d`.
 */
declare class DOMMatrix2DInit {

  /**
   * Initial 2D transform coefficient, equivalent to `m11`. The identity transform uses `1` here.
   */
  a: number;

  /**
   * Initial 2D transform coefficient, equivalent to `m12`. The identity transform uses `0` here.
   */
  b: number;

  /**
   * Initial 2D transform coefficient, equivalent to `m21`. The identity transform uses `0` here.
   */
  c: number;

  /**
   * Initial 2D transform coefficient, equivalent to `m22`. The identity transform uses `1` here.
   */
  d: number;

  /**
   * Initial 2D transform coefficient, equivalent to `m41`. The identity transform uses `0` here.
   */
  e: number;

  /**
   * Initial 2D transform coefficient, equivalent to `m42`. The identity transform uses `0` here.
   */
  f: number;

  /**
   * Initial matrix entry at column 1, row 1. The identity transform uses `1` here.
   */
  m11: number;

  /**
   * Initial matrix entry at column 1, row 2. The identity transform uses `0` here.
   */
  m12: number;

  /**
   * Initial matrix entry at column 2, row 1. The identity transform uses `0` here.
   */
  m21: number;

  /**
   * Initial matrix entry at column 2, row 2. The identity transform uses `1` here.
   */
  m22: number;

  /**
   * Initial matrix entry at column 4, row 1. The identity transform uses `0` here.
   */
  m41: number;

  /**
   * Initial matrix entry at column 4, row 2. The identity transform uses `0` here.
   */
  m42: number;
}
