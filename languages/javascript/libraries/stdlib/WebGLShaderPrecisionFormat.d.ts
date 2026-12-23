/**
 * The **`WebGLShaderPrecisionFormat`** interface is part of the WebGL API and represents the information returned by calling the WebGLRenderingContext.getShaderPrecisionFormat() method.
 */
declare class WebGLShaderPrecisionFormat {

  /**
   * The read-only **`WebGLShaderPrecisionFormat.precision`** property returns the number of bits of precision that can be represented.
   */
  precision: GLint;

  /**
   * The read-only **`WebGLShaderPrecisionFormat.rangeMax`** property returns the base 2 log of the absolute value of the maximum value that can be represented.
   */
  rangeMax: GLint;

  /**
   * The read-only **`WebGLShaderPrecisionFormat.rangeMin`** property returns the base 2 log of the absolute value of the minimum value that can be represented.
   */
  rangeMin: GLint;

  /**
   * Prototype shared by instances of `WebGLShaderPrecisionFormat`. Use it to inspect the instance API.
   */
  static prototype: WebGLShaderPrecisionFormat;

  /**
   * Construct an instance with `new WebGLShaderPrecisionFormat()`.
   *
   * The **`WebGLShaderPrecisionFormat`** interface is part of the WebGL API and represents the information returned by calling the WebGLRenderingContext.getShaderPrecisionFormat() method.
   */
  constructor();
}
