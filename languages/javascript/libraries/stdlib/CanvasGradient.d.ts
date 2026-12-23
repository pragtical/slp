/**
 * The **`CanvasGradient`** interface represents an opaque object describing a gradient. It is returned by the methods CanvasRenderingContext2D.createLinearGradient(), CanvasRenderingContext2D.createConicGradient() or CanvasRenderingContext2D.createRadialGradient().
 */
declare class CanvasGradient {

  /**
   * The **`CanvasGradient.addColorStop()`** method adds a new color stop, defined by an offset and a color, to a given canvas gradient.
   */
  addColorStop(offset: number, color: string): void;

  /**
   * Prototype shared by instances of `CanvasGradient`. Use it to inspect the instance API.
   */
  static prototype: CanvasGradient;

  /**
   * Construct an instance with `new CanvasGradient()`.
   *
   * The **`CanvasGradient`** interface represents an opaque object describing a gradient. It is returned by the methods CanvasRenderingContext2D.createLinearGradient(), CanvasRenderingContext2D.createConicGradient() or CanvasRenderingContext2D.createRadialGradient().
   */
  constructor();
}
