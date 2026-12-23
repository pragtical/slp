/**
 * Options for CSS matrix component. Supported fields include `is2D`.
 */
declare class CSSMatrixComponentOptions {

  /**
   * A boolean indicating whether the constructed `CSSMatrixComponent` should be treated as a 2D matrix. If omitted, this defaults to the value of `matrix`'s own `is2D` property.
   */
  is2D: boolean;
}
