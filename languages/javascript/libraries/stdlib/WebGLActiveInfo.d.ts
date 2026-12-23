/**
 * The **`WebGLActiveInfo`** interface is part of the WebGL API and represents the information returned by calling the WebGLRenderingContext.getActiveAttrib() and WebGLRenderingContext.getActiveUniform() methods.
 */
declare class WebGLActiveInfo {

  /**
   * The read-only **`WebGLActiveInfo.name`** property represents the name of the requested data returned by calling the getActiveAttrib() or getActiveUniform() methods.
   */
  name: string;

  /**
   * The read-only **`WebGLActiveInfo.size`** property is a Number representing the size of the requested data returned by calling the getActiveAttrib() or getActiveUniform() methods.
   */
  size: GLint;

  /**
   * The read-only **`WebGLActiveInfo.type`** property represents the type of the requested data returned by calling the getActiveAttrib() or getActiveUniform() methods.
   */
  type: GLenum;

  /**
   * Prototype shared by instances of `WebGLActiveInfo`. Use it to inspect the instance API.
   */
  static prototype: WebGLActiveInfo;

  /**
   * Construct an instance with `new WebGLActiveInfo()`.
   *
   * The **`WebGLActiveInfo`** interface is part of the WebGL API and represents the information returned by calling the WebGLRenderingContext.getActiveAttrib() and WebGLRenderingContext.getActiveUniform() methods.
   */
  constructor();
}
