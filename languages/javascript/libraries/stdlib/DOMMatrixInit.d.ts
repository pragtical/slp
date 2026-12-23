/**
 * Pass an options object to `new DOMMatrix()`. Pass to `DOMMatrix.multiplySelf()` and `DOMMatrix.preMultiplySelf()`. Supported fields include `is2D`, `m13`, `m14` and `m23`.
 */
declare class DOMMatrixInit extends DOMMatrix2DInit {

  /**
   * Optional is2 d for `DOMMatrixInit`. Pass to `DOMMatrix.multiplySelf()` and `DOMMatrix.preMultiplySelf()`.
   */
  is2D: boolean;

  /**
   * Initial matrix entry at column 1, row 3. The identity transform uses `0` here.
   */
  m13: number;

  /**
   * Initial matrix entry at column 1, row 4. The identity transform uses `0` here.
   */
  m14: number;

  /**
   * Initial matrix entry at column 2, row 3. The identity transform uses `0` here.
   */
  m23: number;

  /**
   * Initial matrix entry at column 2, row 4. The identity transform uses `0` here.
   */
  m24: number;

  /**
   * Initial matrix entry at column 3, row 1. The identity transform uses `0` here.
   */
  m31: number;

  /**
   * Initial matrix entry at column 3, row 2. The identity transform uses `0` here.
   */
  m32: number;

  /**
   * Initial matrix entry at column 3, row 3. The identity transform uses `1` here.
   */
  m33: number;

  /**
   * Initial matrix entry at column 3, row 4. The identity transform uses `0` here.
   */
  m34: number;

  /**
   * Initial matrix entry at column 4, row 3. The identity transform uses `0` here.
   */
  m43: number;

  /**
   * Initial matrix entry at column 4, row 4. The identity transform uses `1` here.
   */
  m44: number;
}
