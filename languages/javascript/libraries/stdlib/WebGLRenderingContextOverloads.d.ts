/**
 * Web GL rendering context overloads interface. Members include `bufferData`, `bufferSubData`, `compressedTexImage2D` and `compressedTexSubImage2D`.
 */
declare class WebGLRenderingContextOverloads {

  /**
   * The `WebGLRenderingContext.bufferData()` method of the WebGL API initializes and creates the buffer object's data store.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/bufferData)
   */
  bufferData(target: GLenum, size: GLsizeiptr, usage: GLenum): void;

  /**
   * The `WebGLRenderingContext.bufferData()` method of the WebGL API initializes and creates the buffer object's data store. [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/bufferData)
   */
  bufferData(target: GLenum, data: AllowSharedBufferSource | null, usage: GLenum): void;

  /**
   * The `WebGLRenderingContext.bufferSubData()` method of the WebGL API updates a subset of a buffer object's data store.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/bufferSubData)
   */
  bufferSubData(target: GLenum, offset: GLintptr, data: AllowSharedBufferSource): void;

  /**
   * The `compressedTexImage2D()` method of the `WebGLRenderingContext` interface of the WebGL API specifies a two-dimensional texture image in a compressed format.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/compressedTexImage2D)
   */
  compressedTexImage2D(target: GLenum, level: GLint, internalformat: GLenum, width: GLsizei, height: GLsizei, border: GLint, data: ArrayBufferView<ArrayBufferLike>): void;

  /**
   * The `compressedTexSubImage2D()` method of the `WebGLRenderingContext` interface of the WebGL API specifies a two-dimensional sub-rectangle for a texture image in a compressed format.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/compressedTexSubImage2D)
   */
  compressedTexSubImage2D(target: GLenum, level: GLint, xoffset: GLint, yoffset: GLint, width: GLsizei, height: GLsizei, format: GLenum, data: ArrayBufferView<ArrayBufferLike>): void;

  /**
   * The `WebGLRenderingContext.readPixels()` method of the WebGL API reads a block of pixels from a specified rectangle of the current color framebuffer into a `TypedArray` or a `DataView` object.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/readPixels)
   */
  readPixels(x: GLint, y: GLint, width: GLsizei, height: GLsizei, format: GLenum, type: GLenum, pixels: ArrayBufferView<ArrayBufferLike> | null): void;

  /**
   * The `texImage2D()` method of the `WebGLRenderingContext` interface of the WebGL API specifies a two-dimensional texture image.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/texImage2D)
   */
  texImage2D(target: GLenum, level: GLint, internalformat: GLint, width: GLsizei, height: GLsizei, border: GLint, format: GLenum, type: GLenum, pixels: ArrayBufferView<ArrayBufferLike> | null): void;

  /**
   * The `texImage2D()` method of the `WebGLRenderingContext` interface of the WebGL API specifies a two-dimensional texture image. [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/texImage2D)
   */
  texImage2D(target: GLenum, level: GLint, internalformat: GLint, format: GLenum, type: GLenum, source: TexImageSource): void;

  /**
   * The `texSubImage2D()` method of the `WebGLRenderingContext` interface of the WebGL API specifies a two-dimensional sub-rectangle for a texture image.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/texSubImage2D)
   */
  texSubImage2D(target: GLenum, level: GLint, xoffset: GLint, yoffset: GLint, width: GLsizei, height: GLsizei, format: GLenum, type: GLenum, pixels: ArrayBufferView<ArrayBufferLike> | null): void;

  /**
   * The `texSubImage2D()` method of the `WebGLRenderingContext` interface of the WebGL API specifies a two-dimensional sub-rectangle for a texture image. [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/texSubImage2D)
   */
  texSubImage2D(target: GLenum, level: GLint, xoffset: GLint, yoffset: GLint, format: GLenum, type: GLenum, source: TexImageSource): void;

  /**
   * The `WebGLRenderingContext.uniform[1234][fi][v]()` methods of the WebGL API specify values of uniform variables. All active uniform variables defined in a program object are initialized to 0 when the program object is linked successfully. They retain the values assigned to them by a call to this method until the next successful link operation occurs on the program object, when they are once again initialized to 0.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/uniform)
   */
  uniform1fv(location: WebGLUniformLocation | null, v: Float32List): void;

  /**
   * The `WebGLRenderingContext.uniform[1234][fi][v]()` methods of the WebGL API specify values of uniform variables. All active uniform variables defined in a program object are initialized to 0 when the program object is linked successfully. They retain the values assigned to them by a call to this method until the next successful link operation occurs on the program object, when they are once again initialized to 0.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/uniform)
   */
  uniform1iv(location: WebGLUniformLocation | null, v: Int32List): void;

  /**
   * The `WebGLRenderingContext.uniform[1234][fi][v]()` methods of the WebGL API specify values of uniform variables. All active uniform variables defined in a program object are initialized to 0 when the program object is linked successfully. They retain the values assigned to them by a call to this method until the next successful link operation occurs on the program object, when they are once again initialized to 0.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/uniform)
   */
  uniform2fv(location: WebGLUniformLocation | null, v: Float32List): void;

  /**
   * The `WebGLRenderingContext.uniform[1234][fi][v]()` methods of the WebGL API specify values of uniform variables. All active uniform variables defined in a program object are initialized to 0 when the program object is linked successfully. They retain the values assigned to them by a call to this method until the next successful link operation occurs on the program object, when they are once again initialized to 0.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/uniform)
   */
  uniform2iv(location: WebGLUniformLocation | null, v: Int32List): void;

  /**
   * The `WebGLRenderingContext.uniform[1234][fi][v]()` methods of the WebGL API specify values of uniform variables. All active uniform variables defined in a program object are initialized to 0 when the program object is linked successfully. They retain the values assigned to them by a call to this method until the next successful link operation occurs on the program object, when they are once again initialized to 0.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/uniform)
   */
  uniform3fv(location: WebGLUniformLocation | null, v: Float32List): void;

  /**
   * The `WebGLRenderingContext.uniform[1234][fi][v]()` methods of the WebGL API specify values of uniform variables. All active uniform variables defined in a program object are initialized to 0 when the program object is linked successfully. They retain the values assigned to them by a call to this method until the next successful link operation occurs on the program object, when they are once again initialized to 0.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/uniform)
   */
  uniform3iv(location: WebGLUniformLocation | null, v: Int32List): void;

  /**
   * The `WebGLRenderingContext.uniform[1234][fi][v]()` methods of the WebGL API specify values of uniform variables. All active uniform variables defined in a program object are initialized to 0 when the program object is linked successfully. They retain the values assigned to them by a call to this method until the next successful link operation occurs on the program object, when they are once again initialized to 0.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/uniform)
   */
  uniform4fv(location: WebGLUniformLocation | null, v: Float32List): void;

  /**
   * The `WebGLRenderingContext.uniform[1234][fi][v]()` methods of the WebGL API specify values of uniform variables. All active uniform variables defined in a program object are initialized to 0 when the program object is linked successfully. They retain the values assigned to them by a call to this method until the next successful link operation occurs on the program object, when they are once again initialized to 0.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/uniform)
   */
  uniform4iv(location: WebGLUniformLocation | null, v: Int32List): void;

  /**
   * The `WebGLRenderingContext.uniformMatrix[234]fv()` methods of the WebGL API specify matrix values for uniform variables.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/uniformMatrix)
   */
  uniformMatrix2fv(location: WebGLUniformLocation | null, transpose: GLboolean, value: Float32List): void;

  /**
   * The `WebGLRenderingContext.uniformMatrix[234]fv()` methods of the WebGL API specify matrix values for uniform variables.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/uniformMatrix)
   */
  uniformMatrix3fv(location: WebGLUniformLocation | null, transpose: GLboolean, value: Float32List): void;

  /**
   * The `WebGLRenderingContext.uniformMatrix[234]fv()` methods of the WebGL API specify matrix values for uniform variables.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/uniformMatrix)
   */
  uniformMatrix4fv(location: WebGLUniformLocation | null, transpose: GLboolean, value: Float32List): void;

  /**
   * The `WebGLRenderingContext.uniform[1234][fi][v]()` methods of the WebGL API specify values of uniform variables. All active uniform variables defined in a program object are initialized to 0 when the program object is linked successfully. They retain the values assigned to them by a call to this method until the next successful link operation occurs on the program object, when they are once again initialized to 0.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/uniform)
   */
  uniform1fv(location: WebGLUniformLocation | null, v: Iterable<GLfloat>): void;

  /**
   * The `WebGLRenderingContext.uniform[1234][fi][v]()` methods of the WebGL API specify values of uniform variables. All active uniform variables defined in a program object are initialized to 0 when the program object is linked successfully. They retain the values assigned to them by a call to this method until the next successful link operation occurs on the program object, when they are once again initialized to 0.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/uniform)
   */
  uniform1iv(location: WebGLUniformLocation | null, v: Iterable<GLint>): void;

  /**
   * The `WebGLRenderingContext.uniform[1234][fi][v]()` methods of the WebGL API specify values of uniform variables. All active uniform variables defined in a program object are initialized to 0 when the program object is linked successfully. They retain the values assigned to them by a call to this method until the next successful link operation occurs on the program object, when they are once again initialized to 0.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/uniform)
   */
  uniform2fv(location: WebGLUniformLocation | null, v: Iterable<GLfloat>): void;

  /**
   * The `WebGLRenderingContext.uniform[1234][fi][v]()` methods of the WebGL API specify values of uniform variables. All active uniform variables defined in a program object are initialized to 0 when the program object is linked successfully. They retain the values assigned to them by a call to this method until the next successful link operation occurs on the program object, when they are once again initialized to 0.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/uniform)
   */
  uniform2iv(location: WebGLUniformLocation | null, v: Iterable<GLint>): void;

  /**
   * The `WebGLRenderingContext.uniform[1234][fi][v]()` methods of the WebGL API specify values of uniform variables. All active uniform variables defined in a program object are initialized to 0 when the program object is linked successfully. They retain the values assigned to them by a call to this method until the next successful link operation occurs on the program object, when they are once again initialized to 0.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/uniform)
   */
  uniform3fv(location: WebGLUniformLocation | null, v: Iterable<GLfloat>): void;

  /**
   * The `WebGLRenderingContext.uniform[1234][fi][v]()` methods of the WebGL API specify values of uniform variables. All active uniform variables defined in a program object are initialized to 0 when the program object is linked successfully. They retain the values assigned to them by a call to this method until the next successful link operation occurs on the program object, when they are once again initialized to 0.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/uniform)
   */
  uniform3iv(location: WebGLUniformLocation | null, v: Iterable<GLint>): void;

  /**
   * The `WebGLRenderingContext.uniform[1234][fi][v]()` methods of the WebGL API specify values of uniform variables. All active uniform variables defined in a program object are initialized to 0 when the program object is linked successfully. They retain the values assigned to them by a call to this method until the next successful link operation occurs on the program object, when they are once again initialized to 0.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/uniform)
   */
  uniform4fv(location: WebGLUniformLocation | null, v: Iterable<GLfloat>): void;

  /**
   * The `WebGLRenderingContext.uniform[1234][fi][v]()` methods of the WebGL API specify values of uniform variables. All active uniform variables defined in a program object are initialized to 0 when the program object is linked successfully. They retain the values assigned to them by a call to this method until the next successful link operation occurs on the program object, when they are once again initialized to 0.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/uniform)
   */
  uniform4iv(location: WebGLUniformLocation | null, v: Iterable<GLint>): void;

  /**
   * The `WebGLRenderingContext.uniformMatrix[234]fv()` methods of the WebGL API specify matrix values for uniform variables.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/uniformMatrix)
   */
  uniformMatrix2fv(location: WebGLUniformLocation | null, transpose: GLboolean, value: Iterable<GLfloat>): void;

  /**
   * The `WebGLRenderingContext.uniformMatrix[234]fv()` methods of the WebGL API specify matrix values for uniform variables.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/uniformMatrix)
   */
  uniformMatrix3fv(location: WebGLUniformLocation | null, transpose: GLboolean, value: Iterable<GLfloat>): void;

  /**
   * The `WebGLRenderingContext.uniformMatrix[234]fv()` methods of the WebGL API specify matrix values for uniform variables.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/uniformMatrix)
   */
  uniformMatrix4fv(location: WebGLUniformLocation | null, transpose: GLboolean, value: Iterable<GLfloat>): void;
}
