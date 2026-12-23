/**
 * Web gl2 rendering context base interface. Members include `beginQuery`, `beginTransformFeedback`, `bindBufferBase` and `bindBufferRange`.
 */
declare class WebGL2RenderingContextBase {

  /**
   * The `WebGL2RenderingContext.beginQuery()` method of the WebGL 2 API starts an asynchronous query. The `target` parameter indicates which kind of query to begin.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/beginQuery)
   */
  beginQuery(target: GLenum, query: WebGLQuery): void;

  /**
   * The `WebGL2RenderingContext.beginTransformFeedback()` method of the WebGL 2 API starts a transform feedback operation.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/beginTransformFeedback)
   */
  beginTransformFeedback(primitiveMode: GLenum): void;

  /**
   * The `WebGL2RenderingContext.bindBufferBase()` method of the WebGL 2 API binds a given `WebGLBuffer` to a given binding point (`target`) at a given `index`.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/bindBufferBase)
   */
  bindBufferBase(target: GLenum, index: GLuint, buffer: WebGLBuffer | null): void;

  /**
   * The `WebGL2RenderingContext.bindBufferRange()` method of the WebGL 2 API binds a range of a given `WebGLBuffer` to a given binding point (`target`) at a given `index`.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/bindBufferRange)
   */
  bindBufferRange(target: GLenum, index: GLuint, buffer: WebGLBuffer | null, offset: GLintptr, size: GLsizeiptr): void;

  /**
   * The `WebGL2RenderingContext.bindSampler()` method of the WebGL 2 API binds a passed `WebGLSampler` object to the texture unit at the passed index.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/bindSampler)
   */
  bindSampler(unit: GLuint, sampler: WebGLSampler | null): void;

  /**
   * The `WebGL2RenderingContext.bindTransformFeedback()` method of the WebGL 2 API binds a passed `WebGLTransformFeedback` object to the current GL state.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/bindTransformFeedback)
   */
  bindTransformFeedback(target: GLenum, tf: WebGLTransformFeedback | null): void;

  /**
   * The `WebGL2RenderingContext.bindVertexArray()` method of the WebGL 2 API binds a passed `WebGLVertexArrayObject` object to the buffer.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/bindVertexArray)
   */
  bindVertexArray(array: WebGLVertexArrayObject | null): void;

  /**
   * The `WebGL2RenderingContext.blitFramebuffer()` method of the WebGL 2 API transfers a block of pixels from the read framebuffer to the draw framebuffer. Read and draw framebuffers are bound using `WebGLRenderingContext.bindFramebuffer()`.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/blitFramebuffer)
   */
  blitFramebuffer(srcX0: GLint, srcY0: GLint, srcX1: GLint, srcY1: GLint, dstX0: GLint, dstY0: GLint, dstX1: GLint, dstY1: GLint, mask: GLbitfield, filter: GLenum): void;

  /**
   * The `WebGL2RenderingContext.clearBuffer[fiuv]()` methods of the WebGL 2 API clear buffers from the currently bound framebuffer.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/clearBuffer)
   */
  clearBufferfi(buffer: GLenum, drawbuffer: GLint, depth: GLfloat, stencil: GLint): void;

  /**
   * The `WebGL2RenderingContext.clearBuffer[fiuv]()` methods of the WebGL 2 API clear buffers from the currently bound framebuffer.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/clearBuffer)
   */
  clearBufferfv(buffer: GLenum, drawbuffer: GLint, values: Float32List, srcOffset?: number): void;

  /**
   * The `WebGL2RenderingContext.clearBuffer[fiuv]()` methods of the WebGL 2 API clear buffers from the currently bound framebuffer.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/clearBuffer)
   */
  clearBufferiv(buffer: GLenum, drawbuffer: GLint, values: Int32List, srcOffset?: number): void;

  /**
   * The `WebGL2RenderingContext.clearBuffer[fiuv]()` methods of the WebGL 2 API clear buffers from the currently bound framebuffer.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/clearBuffer)
   */
  clearBufferuiv(buffer: GLenum, drawbuffer: GLint, values: Uint32List, srcOffset?: number): void;

  /**
   * The `WebGL2RenderingContext.clientWaitSync()` method of the WebGL 2 API blocks and waits for a `WebGLSync` object to become signaled or a given timeout to be passed.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/clientWaitSync)
   */
  clientWaitSync(sync: WebGLSync, flags: GLbitfield, timeout: GLuint64): GLenum;

  /**
   * The `compressedTexImage3D()` method of the `WebGL2RenderingContext` interface of the WebGL API specifies a three-dimensional texture image in a compressed format.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/compressedTexImage3D)
   */
  compressedTexImage3D(target: GLenum, level: GLint, internalformat: GLenum, width: GLsizei, height: GLsizei, depth: GLsizei, border: GLint, imageSize: GLsizei, offset: GLintptr): void;

  /**
   * The `compressedTexImage3D()` method of the `WebGL2RenderingContext` interface of the WebGL API specifies a three-dimensional texture image in a compressed format. [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/compressedTexImage3D)
   */
  compressedTexImage3D(target: GLenum, level: GLint, internalformat: GLenum, width: GLsizei, height: GLsizei, depth: GLsizei, border: GLint, srcData: ArrayBufferView<ArrayBufferLike>, srcOffset?: number, srcLengthOverride?: GLuint): void;

  /**
   * The `compressedTexSubImage3D()` method of the `WebGL2RenderingContext` interface of the WebGL API specifies a three-dimensional sub-rectangle for a texture image in a compressed format.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/compressedTexSubImage3D)
   */
  compressedTexSubImage3D(target: GLenum, level: GLint, xoffset: GLint, yoffset: GLint, zoffset: GLint, width: GLsizei, height: GLsizei, depth: GLsizei, format: GLenum, imageSize: GLsizei, offset: GLintptr): void;

  /**
   * The `compressedTexSubImage3D()` method of the `WebGL2RenderingContext` interface of the WebGL API specifies a three-dimensional sub-rectangle for a texture image in a compressed format. [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/compressedTexSubImage3D)
   */
  compressedTexSubImage3D(target: GLenum, level: GLint, xoffset: GLint, yoffset: GLint, zoffset: GLint, width: GLsizei, height: GLsizei, depth: GLsizei, format: GLenum, srcData: ArrayBufferView<ArrayBufferLike>, srcOffset?: number, srcLengthOverride?: GLuint): void;

  /**
   * The `WebGL2RenderingContext.copyBufferSubData()` method of the WebGL 2 API copies part of the data of a buffer to another buffer.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/copyBufferSubData)
   */
  copyBufferSubData(readTarget: GLenum, writeTarget: GLenum, readOffset: GLintptr, writeOffset: GLintptr, size: GLsizeiptr): void;

  /**
   * The `copyTexSubImage3D()` method of the `WebGL2RenderingContext` interface of the WebGL API copies pixels from the current `WebGLFramebuffer` into a 3D texture sub-image.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/copyTexSubImage3D)
   */
  copyTexSubImage3D(target: GLenum, level: GLint, xoffset: GLint, yoffset: GLint, zoffset: GLint, x: GLint, y: GLint, width: GLsizei, height: GLsizei): void;

  /**
   * The `WebGL2RenderingContext.createQuery()` method of the WebGL 2 API creates and initializes `WebGLQuery` objects, which provide ways to asynchronously query for information.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/createQuery)
   */
  createQuery(): WebGLQuery;

  /**
   * The `WebGL2RenderingContext.createSampler()` method of the WebGL 2 API creates and initializes `WebGLSampler` objects.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/createSampler)
   */
  createSampler(): WebGLSampler;

  /**
   * The `WebGL2RenderingContext.createTransformFeedback()` method of the WebGL 2 API creates and initializes `WebGLTransformFeedback` objects.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/createTransformFeedback)
   */
  createTransformFeedback(): WebGLTransformFeedback;

  /**
   * The `WebGL2RenderingContext.createVertexArray()` method of the WebGL 2 API creates and initializes a `WebGLVertexArrayObject` object that represents a vertex array object (VAO) pointing to vertex array data and which provides names for different sets of vertex data.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/createVertexArray)
   */
  createVertexArray(): WebGLVertexArrayObject;

  /**
   * The `WebGL2RenderingContext.deleteQuery()` method of the WebGL 2 API deletes a given `WebGLQuery` object.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/deleteQuery)
   */
  deleteQuery(query: WebGLQuery | null): void;

  /**
   * The `WebGL2RenderingContext.deleteSampler()` method of the WebGL 2 API deletes a given `WebGLSampler` object.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/deleteSampler)
   */
  deleteSampler(sampler: WebGLSampler | null): void;

  /**
   * The `WebGL2RenderingContext.deleteSync()` method of the WebGL 2 API deletes a given `WebGLSync` object.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/deleteSync)
   */
  deleteSync(sync: WebGLSync | null): void;

  /**
   * The `WebGL2RenderingContext.deleteTransformFeedback()` method of the WebGL 2 API deletes a given `WebGLTransformFeedback` object.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/deleteTransformFeedback)
   */
  deleteTransformFeedback(tf: WebGLTransformFeedback | null): void;

  /**
   * The `WebGL2RenderingContext.deleteVertexArray()` method of the WebGL 2 API deletes a given `WebGLVertexArrayObject` object.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/deleteVertexArray)
   */
  deleteVertexArray(vertexArray: WebGLVertexArrayObject | null): void;

  /**
   * The `WebGL2RenderingContext.drawArraysInstanced()` method of the WebGL 2 API renders primitives from array data like the `gl.drawArrays()` method. In addition, it can execute multiple instances of the range of elements.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/drawArraysInstanced)
   */
  drawArraysInstanced(mode: GLenum, first: GLint, count: GLsizei, instanceCount: GLsizei): void;

  /**
   * The `WebGL2RenderingContext.drawBuffers()` method of the WebGL 2 API defines draw buffers to which fragment colors are written into. The draw buffer settings are part of the state of the currently bound framebuffer or the drawing buffer if no framebuffer is bound.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/drawBuffers)
   */
  drawBuffers(buffers: GLenum[]): void;

  /**
   * The `WebGL2RenderingContext.drawElementsInstanced()` method of the WebGL 2 API renders primitives from array data like the `gl.drawElements()` method. In addition, it can execute multiple instances of a set of elements.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/drawElementsInstanced)
   */
  drawElementsInstanced(mode: GLenum, count: GLsizei, type: GLenum, offset: GLintptr, instanceCount: GLsizei): void;

  /**
   * The `WebGL2RenderingContext.drawRangeElements()` method of the WebGL API renders primitives from array data in a given range.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/drawRangeElements)
   */
  drawRangeElements(mode: GLenum, start: GLuint, end: GLuint, count: GLsizei, type: GLenum, offset: GLintptr): void;

  /**
   * The `WebGL2RenderingContext.endQuery()` method of the WebGL 2 API marks the end of a given query target.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/endQuery)
   */
  endQuery(target: GLenum): void;

  /**
   * The `WebGL2RenderingContext.endTransformFeedback()` method of the WebGL 2 API ends a transform feedback operation.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/endTransformFeedback)
   */
  endTransformFeedback(): void;

  /**
   * The `WebGL2RenderingContext.fenceSync()` method of the WebGL 2 API creates a new `WebGLSync` object and inserts it into the GL command stream.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/fenceSync)
   */
  fenceSync(condition: GLenum, flags: GLbitfield): WebGLSync | null;

  /**
   * The `WebGL2RenderingContext.framebufferTextureLayer()` method of the WebGL 2 API attaches a single layer of a texture to a framebuffer.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/framebufferTextureLayer)
   */
  framebufferTextureLayer(target: GLenum, attachment: GLenum, texture: WebGLTexture | null, level: GLint, layer: GLint): void;

  /**
   * The `WebGL2RenderingContext.getActiveUniformBlockName()` method of the WebGL 2 API retrieves the name of the active uniform block at a given index within a `WebGLProgram`.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/getActiveUniformBlockName)
   */
  getActiveUniformBlockName(program: WebGLProgram, uniformBlockIndex: GLuint): string | null;

  /**
   * The `WebGL2RenderingContext.getActiveUniformBlockParameter()` method of the WebGL 2 API retrieves information about an active uniform block within a `WebGLProgram`.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/getActiveUniformBlockParameter)
   */
  getActiveUniformBlockParameter(program: WebGLProgram, uniformBlockIndex: GLuint, pname: GLenum): any;

  /**
   * The `WebGL2RenderingContext.getActiveUniforms()` method of the WebGL 2 API retrieves information about active uniforms within a `WebGLProgram`.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/getActiveUniforms)
   */
  getActiveUniforms(program: WebGLProgram, uniformIndices: GLuint[], pname: GLenum): any;

  /**
   * The `WebGL2RenderingContext.getBufferSubData()` method of the WebGL 2 API reads data from a buffer binding point and writes them to an `ArrayBuffer` or `SharedArrayBuffer`.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/getBufferSubData)
   */
  getBufferSubData(target: GLenum, srcByteOffset: GLintptr, dstBuffer: ArrayBufferView<ArrayBufferLike>, dstOffset?: number, length?: GLuint): void;

  /**
   * The `WebGL2RenderingContext.getFragDataLocation()` method of the WebGL 2 API returns the binding of color numbers to user-defined varying out variables.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/getFragDataLocation)
   */
  getFragDataLocation(program: WebGLProgram, name: string): GLint;

  /**
   * The `WebGL2RenderingContext.getIndexedParameter()` method of the WebGL 2 API returns indexed information about a given `target`.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/getIndexedParameter)
   */
  getIndexedParameter(target: GLenum, index: GLuint): any;

  /**
   * The `WebGL2RenderingContext.getInternalformatParameter()` method of the WebGL 2 API returns information about implementation-dependent support for internal formats.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/getInternalformatParameter)
   */
  getInternalformatParameter(target: GLenum, internalformat: GLenum, pname: GLenum): any;

  /**
   * The `WebGL2RenderingContext.getQuery()` method of the WebGL 2 API returns the currently active `WebGLQuery` for the `target`, or `null`.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/getQuery)
   */
  getQuery(target: GLenum, pname: GLenum): WebGLQuery | null;

  /**
   * The `WebGL2RenderingContext.getQueryParameter()` method of the WebGL 2 API returns parameter information of a `WebGLQuery` object.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/getQueryParameter)
   */
  getQueryParameter(query: WebGLQuery, pname: GLenum): any;

  /**
   * The `WebGL2RenderingContext.getSamplerParameter()` method of the WebGL 2 API returns parameter information of a `WebGLSampler` object.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/getSamplerParameter)
   */
  getSamplerParameter(sampler: WebGLSampler, pname: GLenum): any;

  /**
   * The `WebGL2RenderingContext.getSyncParameter()` method of the WebGL 2 API returns parameter information of a `WebGLSync` object.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/getSyncParameter)
   */
  getSyncParameter(sync: WebGLSync, pname: GLenum): any;

  /**
   * The `WebGL2RenderingContext.getTransformFeedbackVarying()` method of the WebGL 2 API returns information about varying variables from `WebGLTransformFeedback` buffers.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/getTransformFeedbackVarying)
   */
  getTransformFeedbackVarying(program: WebGLProgram, index: GLuint): WebGLActiveInfo | null;

  /**
   * The `WebGL2RenderingContext.getUniformBlockIndex()` method of the WebGL 2 API retrieves the index of a uniform block within a `WebGLProgram`.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/getUniformBlockIndex)
   */
  getUniformBlockIndex(program: WebGLProgram, uniformBlockName: string): GLuint;

  /**
   * The `WebGL2RenderingContext.getUniformIndices()` method of the WebGL 2 API retrieves the indices of a number of uniforms within a `WebGLProgram`.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/getUniformIndices)
   */
  getUniformIndices(program: WebGLProgram, uniformNames: string[]): GLuint[] | null;

  /**
   * The `WebGL2RenderingContext.invalidateFramebuffer()` method of the WebGL 2 API invalidates the contents of attachments in a framebuffer.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/invalidateFramebuffer)
   */
  invalidateFramebuffer(target: GLenum, attachments: GLenum[]): void;

  /**
   * The `WebGL2RenderingContext.invalidateSubFramebuffer()` method of the WebGL 2 API invalidates portions of the contents of attachments in a framebuffer.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/invalidateSubFramebuffer)
   */
  invalidateSubFramebuffer(target: GLenum, attachments: GLenum[], x: GLint, y: GLint, width: GLsizei, height: GLsizei): void;

  /**
   * The `WebGL2RenderingContext.isQuery()` method of the WebGL 2 API returns `true` if the passed object is a valid `WebGLQuery` object.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/isQuery)
   */
  isQuery(query: WebGLQuery | null): GLboolean;

  /**
   * The `WebGL2RenderingContext.isSampler()` method of the WebGL 2 API returns `true` if the passed object is a valid `WebGLSampler` object.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/isSampler)
   */
  isSampler(sampler: WebGLSampler | null): GLboolean;

  /**
   * The `WebGL2RenderingContext.isSync()` method of the WebGL 2 API returns `true` if the passed object is a valid `WebGLSync` object.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/isSync)
   */
  isSync(sync: WebGLSync | null): GLboolean;

  /**
   * The `WebGL2RenderingContext.isTransformFeedback()` method of the WebGL 2 API returns `true` if the passed object is a valid `WebGLTransformFeedback` object.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/isTransformFeedback)
   */
  isTransformFeedback(tf: WebGLTransformFeedback | null): GLboolean;

  /**
   * The `WebGL2RenderingContext.isVertexArray()` method of the WebGL API returns `true` if the passed object is a valid `WebGLVertexArrayObject` object.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/isVertexArray)
   */
  isVertexArray(vertexArray: WebGLVertexArrayObject | null): GLboolean;

  /**
   * The `WebGL2RenderingContext.pauseTransformFeedback()` method of the WebGL 2 API pauses a transform feedback operation.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/pauseTransformFeedback)
   */
  pauseTransformFeedback(): void;

  /**
   * The `WebGL2RenderingContext.readBuffer()` method of the WebGL 2 API selects a color buffer as the source for pixels for subsequent calls to `copyTexImage2D`, `copyTexSubImage2D`, `copyTexSubImage3D` or `readPixels`.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/readBuffer)
   */
  readBuffer(src: GLenum): void;

  /**
   * The `WebGL2RenderingContext.renderbufferStorageMultisample()` method of the WebGL 2 API returns creates and initializes a renderbuffer object's data store and allows specifying a number of samples to be used.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/renderbufferStorageMultisample)
   */
  renderbufferStorageMultisample(target: GLenum, samples: GLsizei, internalformat: GLenum, width: GLsizei, height: GLsizei): void;

  /**
   * The `WebGL2RenderingContext.resumeTransformFeedback()` method of the WebGL 2 API resumes a transform feedback operation.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/resumeTransformFeedback)
   */
  resumeTransformFeedback(): void;

  /**
   * The `WebGL2RenderingContext.samplerParameter[if]()` methods of the WebGL 2 API set `WebGLSampler` parameters.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/samplerParameter)
   */
  samplerParameterf(sampler: WebGLSampler, pname: GLenum, param: GLfloat): void;

  /**
   * The `WebGL2RenderingContext.samplerParameter[if]()` methods of the WebGL 2 API set `WebGLSampler` parameters.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/samplerParameter)
   */
  samplerParameteri(sampler: WebGLSampler, pname: GLenum, param: GLint): void;

  /**
   * The `texImage3D()` method of the `WebGL2RenderingContext` interface of the WebGL API specifies a three-dimensional texture image.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/texImage3D)
   */
  texImage3D(target: GLenum, level: GLint, internalformat: GLint, width: GLsizei, height: GLsizei, depth: GLsizei, border: GLint, format: GLenum, type: GLenum, pboOffset: GLintptr): void;

  /**
   * The `texImage3D()` method of the `WebGL2RenderingContext` interface of the WebGL API specifies a three-dimensional texture image. [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/texImage3D)
   */
  texImage3D(target: GLenum, level: GLint, internalformat: GLint, width: GLsizei, height: GLsizei, depth: GLsizei, border: GLint, format: GLenum, type: GLenum, source: TexImageSource): void;

  /**
   * The `texImage3D()` method of the `WebGL2RenderingContext` interface of the WebGL API specifies a three-dimensional texture image. [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/texImage3D)
   */
  texImage3D(target: GLenum, level: GLint, internalformat: GLint, width: GLsizei, height: GLsizei, depth: GLsizei, border: GLint, format: GLenum, type: GLenum, srcData: ArrayBufferView<ArrayBufferLike> | null): void;

  /**
   * The `texImage3D()` method of the `WebGL2RenderingContext` interface of the WebGL API specifies a three-dimensional texture image. [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/texImage3D)
   */
  texImage3D(target: GLenum, level: GLint, internalformat: GLint, width: GLsizei, height: GLsizei, depth: GLsizei, border: GLint, format: GLenum, type: GLenum, srcData: ArrayBufferView<ArrayBufferLike>, srcOffset: number): void;

  /**
   * The `texStorage2D()` method of the `WebGL2RenderingContext` of the WebGL API specifies all levels of two-dimensional texture storage.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/texStorage2D)
   */
  texStorage2D(target: GLenum, levels: GLsizei, internalformat: GLenum, width: GLsizei, height: GLsizei): void;

  /**
   * The `texStorage3D()` method of the `WebGL2RenderingContext` of the WebGL API specifies all levels of three-dimensional texture storage.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/texStorage3D)
   */
  texStorage3D(target: GLenum, levels: GLsizei, internalformat: GLenum, width: GLsizei, height: GLsizei, depth: GLsizei): void;

  /**
   * The `texSubImage3D()` method of the `WebGL2RenderingContext` interface of the WebGL API specifies a three-dimensional sub-rectangle for a texture image.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/texSubImage3D)
   */
  texSubImage3D(target: GLenum, level: GLint, xoffset: GLint, yoffset: GLint, zoffset: GLint, width: GLsizei, height: GLsizei, depth: GLsizei, format: GLenum, type: GLenum, pboOffset: GLintptr): void;

  /**
   * The `texSubImage3D()` method of the `WebGL2RenderingContext` interface of the WebGL API specifies a three-dimensional sub-rectangle for a texture image. [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/texSubImage3D)
   */
  texSubImage3D(target: GLenum, level: GLint, xoffset: GLint, yoffset: GLint, zoffset: GLint, width: GLsizei, height: GLsizei, depth: GLsizei, format: GLenum, type: GLenum, source: TexImageSource): void;

  /**
   * The `texSubImage3D()` method of the `WebGL2RenderingContext` interface of the WebGL API specifies a three-dimensional sub-rectangle for a texture image. [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/texSubImage3D)
   */
  texSubImage3D(target: GLenum, level: GLint, xoffset: GLint, yoffset: GLint, zoffset: GLint, width: GLsizei, height: GLsizei, depth: GLsizei, format: GLenum, type: GLenum, srcData: ArrayBufferView<ArrayBufferLike> | null, srcOffset?: number): void;

  /**
   * The `WebGL2RenderingContext.transformFeedbackVaryings()` method of the WebGL 2 API specifies values to record in `WebGLTransformFeedback` buffers.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/transformFeedbackVaryings)
   */
  transformFeedbackVaryings(program: WebGLProgram, varyings: string[], bufferMode: GLenum): void;

  /**
   * The `WebGL2RenderingContext.uniform[1234][uif][v]()` methods of the WebGL API specify values of uniform variables.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/uniform)
   */
  uniform1ui(location: WebGLUniformLocation | null, v0: GLuint): void;

  /**
   * The `WebGL2RenderingContext.uniform[1234][uif][v]()` methods of the WebGL API specify values of uniform variables.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/uniform)
   */
  uniform1uiv(location: WebGLUniformLocation | null, data: Uint32List, srcOffset?: number, srcLength?: GLuint): void;

  /**
   * The `WebGL2RenderingContext.uniform[1234][uif][v]()` methods of the WebGL API specify values of uniform variables.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/uniform)
   */
  uniform2ui(location: WebGLUniformLocation | null, v0: GLuint, v1: GLuint): void;

  /**
   * The `WebGL2RenderingContext.uniform[1234][uif][v]()` methods of the WebGL API specify values of uniform variables.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/uniform)
   */
  uniform2uiv(location: WebGLUniformLocation | null, data: Uint32List, srcOffset?: number, srcLength?: GLuint): void;

  /**
   * The `WebGL2RenderingContext.uniform[1234][uif][v]()` methods of the WebGL API specify values of uniform variables.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/uniform)
   */
  uniform3ui(location: WebGLUniformLocation | null, v0: GLuint, v1: GLuint, v2: GLuint): void;

  /**
   * The `WebGL2RenderingContext.uniform[1234][uif][v]()` methods of the WebGL API specify values of uniform variables.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/uniform)
   */
  uniform3uiv(location: WebGLUniformLocation | null, data: Uint32List, srcOffset?: number, srcLength?: GLuint): void;

  /**
   * The `WebGL2RenderingContext.uniform[1234][uif][v]()` methods of the WebGL API specify values of uniform variables.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/uniform)
   */
  uniform4ui(location: WebGLUniformLocation | null, v0: GLuint, v1: GLuint, v2: GLuint, v3: GLuint): void;

  /**
   * The `WebGL2RenderingContext.uniform[1234][uif][v]()` methods of the WebGL API specify values of uniform variables.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/uniform)
   */
  uniform4uiv(location: WebGLUniformLocation | null, data: Uint32List, srcOffset?: number, srcLength?: GLuint): void;

  /**
   * The `WebGL2RenderingContext.uniformBlockBinding()` method of the WebGL 2 API assigns binding points for active uniform blocks.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/uniformBlockBinding)
   */
  uniformBlockBinding(program: WebGLProgram, uniformBlockIndex: GLuint, uniformBlockBinding: GLuint): void;

  /**
   * The `WebGL2RenderingContext.uniformMatrix[234]x[234]fv()` methods of the WebGL 2 API specify matrix values for uniform variables.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/uniformMatrix)
   */
  uniformMatrix2x3fv(location: WebGLUniformLocation | null, transpose: GLboolean, data: Float32List, srcOffset?: number, srcLength?: GLuint): void;

  /**
   * The `WebGL2RenderingContext.uniformMatrix[234]x[234]fv()` methods of the WebGL 2 API specify matrix values for uniform variables.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/uniformMatrix)
   */
  uniformMatrix2x4fv(location: WebGLUniformLocation | null, transpose: GLboolean, data: Float32List, srcOffset?: number, srcLength?: GLuint): void;

  /**
   * The `WebGL2RenderingContext.uniformMatrix[234]x[234]fv()` methods of the WebGL 2 API specify matrix values for uniform variables.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/uniformMatrix)
   */
  uniformMatrix3x2fv(location: WebGLUniformLocation | null, transpose: GLboolean, data: Float32List, srcOffset?: number, srcLength?: GLuint): void;

  /**
   * The `WebGL2RenderingContext.uniformMatrix[234]x[234]fv()` methods of the WebGL 2 API specify matrix values for uniform variables.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/uniformMatrix)
   */
  uniformMatrix3x4fv(location: WebGLUniformLocation | null, transpose: GLboolean, data: Float32List, srcOffset?: number, srcLength?: GLuint): void;

  /**
   * The `WebGL2RenderingContext.uniformMatrix[234]x[234]fv()` methods of the WebGL 2 API specify matrix values for uniform variables.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/uniformMatrix)
   */
  uniformMatrix4x2fv(location: WebGLUniformLocation | null, transpose: GLboolean, data: Float32List, srcOffset?: number, srcLength?: GLuint): void;

  /**
   * The `WebGL2RenderingContext.uniformMatrix[234]x[234]fv()` methods of the WebGL 2 API specify matrix values for uniform variables.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/uniformMatrix)
   */
  uniformMatrix4x3fv(location: WebGLUniformLocation | null, transpose: GLboolean, data: Float32List, srcOffset?: number, srcLength?: GLuint): void;

  /**
   * The `WebGL2RenderingContext.vertexAttribDivisor()` method of the WebGL 2 API modifies the rate at which generic vertex attributes advance when rendering multiple instances of primitives with `gl.drawArraysInstanced()` and `gl.drawElementsInstanced()`.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/vertexAttribDivisor)
   */
  vertexAttribDivisor(index: GLuint, divisor: GLuint): void;

  /**
   * The `WebGL2RenderingContext.vertexAttribI4[u]i[v]()` methods of the WebGL 2 API specify integer values for generic vertex attributes.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/vertexAttribI)
   */
  vertexAttribI4i(index: GLuint, x: GLint, y: GLint, z: GLint, w: GLint): void;

  /**
   * The `WebGL2RenderingContext.vertexAttribI4[u]i[v]()` methods of the WebGL 2 API specify integer values for generic vertex attributes.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/vertexAttribI)
   */
  vertexAttribI4iv(index: GLuint, values: Int32List): void;

  /**
   * The `WebGL2RenderingContext.vertexAttribI4[u]i[v]()` methods of the WebGL 2 API specify integer values for generic vertex attributes.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/vertexAttribI)
   */
  vertexAttribI4ui(index: GLuint, x: GLuint, y: GLuint, z: GLuint, w: GLuint): void;

  /**
   * The `WebGL2RenderingContext.vertexAttribI4[u]i[v]()` methods of the WebGL 2 API specify integer values for generic vertex attributes.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/vertexAttribI)
   */
  vertexAttribI4uiv(index: GLuint, values: Uint32List): void;

  /**
   * The `WebGL2RenderingContext.vertexAttribIPointer()` method of the WebGL 2 API specifies integer data formats and locations of vertex attributes in a vertex attributes array.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/vertexAttribIPointer)
   */
  vertexAttribIPointer(index: GLuint, size: GLint, type: GLenum, stride: GLsizei, offset: GLintptr): void;

  /**
   * The `WebGL2RenderingContext.waitSync()` method of the WebGL 2 API returns immediately, but waits on the GL server until the given `WebGLSync` object is signaled.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/waitSync)
   */
  waitSync(sync: WebGLSync, flags: GLbitfield, timeout: GLint64): void;

  /**
   * Query with `gl.getParameter(gl.READ_BUFFER)`.
   */
  READ_BUFFER: 0x0C02;

  /**
   * Query with `gl.getParameter(gl.UNPACK_ROW_LENGTH)`.
   */
  UNPACK_ROW_LENGTH: 0x0CF2;

  /**
   * Query with `gl.getParameter(gl.UNPACK_SKIP_ROWS)`.
   */
  UNPACK_SKIP_ROWS: 0x0CF3;

  /**
   * Query with `gl.getParameter(gl.UNPACK_SKIP_PIXELS)`.
   */
  UNPACK_SKIP_PIXELS: 0x0CF4;

  /**
   * Query with `gl.getParameter(gl.PACK_ROW_LENGTH)`.
   */
  PACK_ROW_LENGTH: 0x0D02;

  /**
   * Query with `gl.getParameter(gl.PACK_SKIP_ROWS)`.
   */
  PACK_SKIP_ROWS: 0x0D03;

  /**
   * Query with `gl.getParameter(gl.PACK_SKIP_PIXELS)`.
   */
  PACK_SKIP_PIXELS: 0x0D04;

  /**
   * Select color in WebGL operations for miscellaneous constants.
   */
  COLOR: 0x1800;

  /**
   * WebGL enumeration for depth. Refer to this value on the rendering context as `gl.DEPTH`.
   */
  DEPTH: 0x1801;

  /**
   * Select stencil in WebGL operations for miscellaneous constants.
   */
  STENCIL: 0x1802;

  /**
   * Constants passed to `WebGLRenderingContext.texParameteri()`, `WebGLRenderingContext.texParameterf()`, `WebGLRenderingContext.bindTexture()`, `WebGLRenderingContext.texImage2D()`, and others.
   */
  RED: 0x1903;

  /**
   * Constants passed to `WebGLRenderingContext.texParameteri()`, `WebGLRenderingContext.texParameterf()`, `WebGLRenderingContext.bindTexture()`, `WebGLRenderingContext.texImage2D()`, and others.
   */
  RGB8: 0x8051;

  /**
   * Constants passed to `WebGLRenderingContext.texParameteri()`, `WebGLRenderingContext.texParameterf()`, `WebGLRenderingContext.bindTexture()`, `WebGLRenderingContext.texImage2D()`, and others.
   */
  RGB10_A2: 0x8059;

  /**
   * Query with `gl.getParameter(gl.TEXTURE_BINDING_3D)`.
   */
  TEXTURE_BINDING_3D: 0x806A;

  /**
   * Query with `gl.getParameter(gl.UNPACK_SKIP_IMAGES)`.
   */
  UNPACK_SKIP_IMAGES: 0x806D;

  /**
   * Query with `gl.getParameter(gl.UNPACK_IMAGE_HEIGHT)`.
   */
  UNPACK_IMAGE_HEIGHT: 0x806E;

  /**
   * Constants passed to `WebGLRenderingContext.texParameteri()`, `WebGLRenderingContext.texParameterf()`, `WebGLRenderingContext.bindTexture()`, `WebGLRenderingContext.texImage2D()`, and others.
   */
  TEXTURE_3D: 0x806F;

  /**
   * Constants passed to `WebGLRenderingContext.texParameteri()`, `WebGLRenderingContext.texParameterf()`, `WebGLRenderingContext.bindTexture()`, `WebGLRenderingContext.texImage2D()`, and others.
   */
  TEXTURE_WRAP_R: 0x8072;

  /**
   * Query with `gl.getParameter(gl.MAX_3D_TEXTURE_SIZE)`.
   */
  MAX_3D_TEXTURE_SIZE: 0x8073;

  /**
   * Select unsigned int 2 10 10 10 rev in WebGL operations for pixel types.
   */
  UNSIGNED_INT_2_10_10_10_REV: 0x8368;

  /**
   * Query with `gl.getParameter(gl.MAX_ELEMENTS_VERTICES)`.
   */
  MAX_ELEMENTS_VERTICES: 0x80E8;

  /**
   * Query with `gl.getParameter(gl.MAX_ELEMENTS_INDICES)`.
   */
  MAX_ELEMENTS_INDICES: 0x80E9;

  /**
   * Constants passed to `WebGLRenderingContext.texParameteri()`, `WebGLRenderingContext.texParameterf()`, `WebGLRenderingContext.bindTexture()`, `WebGLRenderingContext.texImage2D()`, and others.
   */
  TEXTURE_MIN_LOD: 0x813A;

  /**
   * Constants passed to `WebGLRenderingContext.texParameteri()`, `WebGLRenderingContext.texParameterf()`, `WebGLRenderingContext.bindTexture()`, `WebGLRenderingContext.texImage2D()`, and others.
   */
  TEXTURE_MAX_LOD: 0x813B;

  /**
   * Constants passed to `WebGLRenderingContext.texParameteri()`, `WebGLRenderingContext.texParameterf()`, `WebGLRenderingContext.bindTexture()`, `WebGLRenderingContext.texImage2D()`, and others.
   */
  TEXTURE_BASE_LEVEL: 0x813C;

  /**
   * Constants passed to `WebGLRenderingContext.texParameteri()`, `WebGLRenderingContext.texParameterf()`, `WebGLRenderingContext.bindTexture()`, `WebGLRenderingContext.texImage2D()`, and others.
   */
  TEXTURE_MAX_LEVEL: 0x813D;

  /**
   * Select min in WebGL operations for miscellaneous constants.
   */
  MIN: 0x8007;

  /**
   * WebGL enumeration for maximum. Refer to this value on the rendering context as `gl.MAX`.
   */
  MAX: 0x8008;

  /**
   * Select depth component24 in WebGL operations for miscellaneous constants.
   */
  DEPTH_COMPONENT24: 0x81A6;

  /**
   * Query with `gl.getParameter(gl.MAX_TEXTURE_LOD_BIAS)`.
   */
  MAX_TEXTURE_LOD_BIAS: 0x84FD;

  /**
   * Constants passed to `WebGLRenderingContext.texParameteri()`, `WebGLRenderingContext.texParameterf()`, `WebGLRenderingContext.bindTexture()`, `WebGLRenderingContext.texImage2D()`, and others.
   */
  TEXTURE_COMPARE_MODE: 0x884C;

  /**
   * Constants passed to `WebGLRenderingContext.texParameteri()`, `WebGLRenderingContext.texParameterf()`, `WebGLRenderingContext.bindTexture()`, `WebGLRenderingContext.texImage2D()`, and others.
   */
  TEXTURE_COMPARE_FUNC: 0x884D;

  /**
   * Select current query in WebGL operations for queries.
   */
  CURRENT_QUERY: 0x8865;

  /**
   * Select query result in WebGL operations for queries.
   */
  QUERY_RESULT: 0x8866;

  /**
   * Select query result available in WebGL operations for queries.
   */
  QUERY_RESULT_AVAILABLE: 0x8867;

  /**
   * Select stream read in WebGL operations for miscellaneous constants.
   */
  STREAM_READ: 0x88E1;

  /**
   * Select stream copy in WebGL operations for miscellaneous constants.
   */
  STREAM_COPY: 0x88E2;

  /**
   * Select static read in WebGL operations for miscellaneous constants.
   */
  STATIC_READ: 0x88E5;

  /**
   * Select static copy in WebGL operations for miscellaneous constants.
   */
  STATIC_COPY: 0x88E6;

  /**
   * Select dynamic read in WebGL operations for miscellaneous constants.
   */
  DYNAMIC_READ: 0x88E9;

  /**
   * Select dynamic copy in WebGL operations for miscellaneous constants.
   */
  DYNAMIC_COPY: 0x88EA;

  /**
   * Select max draw buffers in WebGL operations for draw buffers.
   */
  MAX_DRAW_BUFFERS: 0x8824;

  /**
   * Select draw buffer0 in WebGL operations for draw buffers.
   */
  DRAW_BUFFER0: 0x8825;

  /**
   * Select draw buffer1 in WebGL operations for draw buffers.
   */
  DRAW_BUFFER1: 0x8826;

  /**
   * Select draw buffer2 in WebGL operations for draw buffers.
   */
  DRAW_BUFFER2: 0x8827;

  /**
   * Select draw buffer3 in WebGL operations for draw buffers.
   */
  DRAW_BUFFER3: 0x8828;

  /**
   * Select draw buffer4 in WebGL operations for draw buffers.
   */
  DRAW_BUFFER4: 0x8829;

  /**
   * Select draw buffer5 in WebGL operations for draw buffers.
   */
  DRAW_BUFFER5: 0x882A;

  /**
   * Select draw buffer6 in WebGL operations for draw buffers.
   */
  DRAW_BUFFER6: 0x882B;

  /**
   * Select draw buffer7 in WebGL operations for draw buffers.
   */
  DRAW_BUFFER7: 0x882C;

  /**
   * Select draw buffer8 in WebGL operations for draw buffers.
   */
  DRAW_BUFFER8: 0x882D;

  /**
   * Select draw buffer9 in WebGL operations for draw buffers.
   */
  DRAW_BUFFER9: 0x882E;

  /**
   * Select draw buffer10 in WebGL operations for draw buffers.
   */
  DRAW_BUFFER10: 0x882F;

  /**
   * Select draw buffer11 in WebGL operations for draw buffers.
   */
  DRAW_BUFFER11: 0x8830;

  /**
   * Select draw buffer12 in WebGL operations for draw buffers.
   */
  DRAW_BUFFER12: 0x8831;

  /**
   * Select draw buffer13 in WebGL operations for draw buffers.
   */
  DRAW_BUFFER13: 0x8832;

  /**
   * Select draw buffer14 in WebGL operations for draw buffers.
   */
  DRAW_BUFFER14: 0x8833;

  /**
   * Select draw buffer15 in WebGL operations for draw buffers.
   */
  DRAW_BUFFER15: 0x8834;

  /**
   * Query with `gl.getParameter(gl.MAX_FRAGMENT_UNIFORM_COMPONENTS)`.
   */
  MAX_FRAGMENT_UNIFORM_COMPONENTS: 0x8B49;

  /**
   * Query with `gl.getParameter(gl.MAX_VERTEX_UNIFORM_COMPONENTS)`.
   */
  MAX_VERTEX_UNIFORM_COMPONENTS: 0x8B4A;

  /**
   * Select sampler 3 d in WebGL operations for samplers.
   */
  SAMPLER_3D: 0x8B5F;

  /**
   * Select sampler 2 d shadow in WebGL operations for samplers.
   */
  SAMPLER_2D_SHADOW: 0x8B62;

  /**
   * Query with `gl.getParameter(gl.FRAGMENT_SHADER_DERIVATIVE_HINT)`.
   */
  FRAGMENT_SHADER_DERIVATIVE_HINT: 0x8B8B;

  /**
   * Select pixel pack buffer in WebGL operations for buffers.
   */
  PIXEL_PACK_BUFFER: 0x88EB;

  /**
   * Select pixel unpack buffer in WebGL operations for buffers.
   */
  PIXEL_UNPACK_BUFFER: 0x88EC;

  /**
   * Select pixel pack buffer binding in WebGL operations for buffers.
   */
  PIXEL_PACK_BUFFER_BINDING: 0x88ED;

  /**
   * Select pixel unpack buffer binding in WebGL operations for buffers.
   */
  PIXEL_UNPACK_BUFFER_BINDING: 0x88EF;

  /**
   * Select float mat2x3 in WebGL operations for data types.
   */
  FLOAT_MAT2x3: 0x8B65;

  /**
   * Select float mat2x4 in WebGL operations for data types.
   */
  FLOAT_MAT2x4: 0x8B66;

  /**
   * Select float mat3x2 in WebGL operations for data types.
   */
  FLOAT_MAT3x2: 0x8B67;

  /**
   * Select float mat3x4 in WebGL operations for data types.
   */
  FLOAT_MAT3x4: 0x8B68;

  /**
   * Select float mat4x2 in WebGL operations for data types.
   */
  FLOAT_MAT4x2: 0x8B69;

  /**
   * Select float mat4x3 in WebGL operations for data types.
   */
  FLOAT_MAT4x3: 0x8B6A;

  /**
   * Constants passed to `WebGLRenderingContext.texParameteri()`, `WebGLRenderingContext.texParameterf()`, `WebGLRenderingContext.bindTexture()`, `WebGLRenderingContext.texImage2D()`, and others.
   */
  SRGB: 0x8C40;

  /**
   * Constants passed to `WebGLRenderingContext.texParameteri()`, `WebGLRenderingContext.texParameterf()`, `WebGLRenderingContext.bindTexture()`, `WebGLRenderingContext.texImage2D()`, and others.
   */
  SRGB8: 0x8C41;

  /**
   * Constants passed to `WebGLRenderingContext.texParameteri()`, `WebGLRenderingContext.texParameterf()`, `WebGLRenderingContext.bindTexture()`, `WebGLRenderingContext.texImage2D()`, and others.
   */
  SRGB8_ALPHA8: 0x8C43;

  /**
   * Constants passed to `WebGLRenderingContext.texParameteri()`, `WebGLRenderingContext.texParameterf()`, `WebGLRenderingContext.bindTexture()`, `WebGLRenderingContext.texImage2D()`, and others.
   */
  COMPARE_REF_TO_TEXTURE: 0x884E;

  /**
   * Constants passed to `WebGLRenderingContext.texParameteri()`, `WebGLRenderingContext.texParameterf()`, `WebGLRenderingContext.bindTexture()`, `WebGLRenderingContext.texImage2D()`, and others.
   */
  RGBA32F: 0x8814;

  /**
   * Constants passed to `WebGLRenderingContext.texParameteri()`, `WebGLRenderingContext.texParameterf()`, `WebGLRenderingContext.bindTexture()`, `WebGLRenderingContext.texImage2D()`, and others.
   */
  RGB32F: 0x8815;

  /**
   * Constants passed to `WebGLRenderingContext.texParameteri()`, `WebGLRenderingContext.texParameterf()`, `WebGLRenderingContext.bindTexture()`, `WebGLRenderingContext.texImage2D()`, and others.
   */
  RGBA16F: 0x881A;

  /**
   * Constants passed to `WebGLRenderingContext.texParameteri()`, `WebGLRenderingContext.texParameterf()`, `WebGLRenderingContext.bindTexture()`, `WebGLRenderingContext.texImage2D()`, and others.
   */
  RGB16F: 0x881B;

  /**
   * Select vertex attrib array integer in WebGL operations for vertex attributes.
   */
  VERTEX_ATTRIB_ARRAY_INTEGER: 0x88FD;

  /**
   * Query with `gl.getParameter(gl.MAX_ARRAY_TEXTURE_LAYERS)`.
   */
  MAX_ARRAY_TEXTURE_LAYERS: 0x88FF;

  /**
   * Query with `gl.getParameter(gl.MIN_PROGRAM_TEXEL_OFFSET)`.
   */
  MIN_PROGRAM_TEXEL_OFFSET: 0x8904;

  /**
   * Query with `gl.getParameter(gl.MAX_PROGRAM_TEXEL_OFFSET)`.
   */
  MAX_PROGRAM_TEXEL_OFFSET: 0x8905;

  /**
   * Query with `gl.getParameter(gl.MAX_VARYING_COMPONENTS)`.
   */
  MAX_VARYING_COMPONENTS: 0x8B4B;

  /**
   * Constants passed to `WebGLRenderingContext.texParameteri()`, `WebGLRenderingContext.texParameterf()`, `WebGLRenderingContext.bindTexture()`, `WebGLRenderingContext.texImage2D()`, and others.
   */
  TEXTURE_2D_ARRAY: 0x8C1A;

  /**
   * Constants passed to `WebGLRenderingContext.texParameteri()`, `WebGLRenderingContext.texParameterf()`, `WebGLRenderingContext.bindTexture()`, `WebGLRenderingContext.texImage2D()`, and others.
   */
  TEXTURE_BINDING_2D_ARRAY: 0x8C1D;

  /**
   * Constants passed to `WebGLRenderingContext.texParameteri()`, `WebGLRenderingContext.texParameterf()`, `WebGLRenderingContext.bindTexture()`, `WebGLRenderingContext.texImage2D()`, and others.
   */
  R11F_G11F_B10F: 0x8C3A;

  /**
   * Select unsigned int 10 f 11 f 11 f rev in WebGL operations for pixel types.
   */
  UNSIGNED_INT_10F_11F_11F_REV: 0x8C3B;

  /**
   * Constants passed to `WebGLRenderingContext.texParameteri()`, `WebGLRenderingContext.texParameterf()`, `WebGLRenderingContext.bindTexture()`, `WebGLRenderingContext.texImage2D()`, and others.
   */
  RGB9_E5: 0x8C3D;

  /**
   * Select unsigned int 5 9 9 9 rev in WebGL operations for pixel types.
   */
  UNSIGNED_INT_5_9_9_9_REV: 0x8C3E;

  /**
   * Select transform feedback buffer mode in WebGL operations for transform feedback.
   */
  TRANSFORM_FEEDBACK_BUFFER_MODE: 0x8C7F;

  /**
   * Select max transform feedback separate components in WebGL operations for transform feedback.
   */
  MAX_TRANSFORM_FEEDBACK_SEPARATE_COMPONENTS: 0x8C80;

  /**
   * Select transform feedback varyings in WebGL operations for transform feedback.
   */
  TRANSFORM_FEEDBACK_VARYINGS: 0x8C83;

  /**
   * Select transform feedback buffer start in WebGL operations for transform feedback.
   */
  TRANSFORM_FEEDBACK_BUFFER_START: 0x8C84;

  /**
   * Select transform feedback buffer size in WebGL operations for transform feedback.
   */
  TRANSFORM_FEEDBACK_BUFFER_SIZE: 0x8C85;

  /**
   * Select transform feedback primitives written in WebGL operations for transform feedback.
   */
  TRANSFORM_FEEDBACK_PRIMITIVES_WRITTEN: 0x8C88;

  /**
   * Query with `gl.getParameter(gl.RASTERIZER_DISCARD)`.
   */
  RASTERIZER_DISCARD: 0x8C89;

  /**
   * Select max transform feedback interleaved components in WebGL operations for transform feedback.
   */
  MAX_TRANSFORM_FEEDBACK_INTERLEAVED_COMPONENTS: 0x8C8A;

  /**
   * Select max transform feedback separate attribs in WebGL operations for transform feedback.
   */
  MAX_TRANSFORM_FEEDBACK_SEPARATE_ATTRIBS: 0x8C8B;

  /**
   * Select interleaved attribs in WebGL operations for transform feedback.
   */
  INTERLEAVED_ATTRIBS: 0x8C8C;

  /**
   * Select separate attribs in WebGL operations for transform feedback.
   */
  SEPARATE_ATTRIBS: 0x8C8D;

  /**
   * Select transform feedback buffer in WebGL operations for transform feedback.
   */
  TRANSFORM_FEEDBACK_BUFFER: 0x8C8E;

  /**
   * Select transform feedback buffer binding in WebGL operations for transform feedback.
   */
  TRANSFORM_FEEDBACK_BUFFER_BINDING: 0x8C8F;

  /**
   * Constants passed to `WebGLRenderingContext.texParameteri()`, `WebGLRenderingContext.texParameterf()`, `WebGLRenderingContext.bindTexture()`, `WebGLRenderingContext.texImage2D()`, and others.
   */
  RGBA32UI: 0x8D70;

  /**
   * Constants passed to `WebGLRenderingContext.texParameteri()`, `WebGLRenderingContext.texParameterf()`, `WebGLRenderingContext.bindTexture()`, `WebGLRenderingContext.texImage2D()`, and others.
   */
  RGB32UI: 0x8D71;

  /**
   * Constants passed to `WebGLRenderingContext.texParameteri()`, `WebGLRenderingContext.texParameterf()`, `WebGLRenderingContext.bindTexture()`, `WebGLRenderingContext.texImage2D()`, and others.
   */
  RGBA16UI: 0x8D76;

  /**
   * Constants passed to `WebGLRenderingContext.texParameteri()`, `WebGLRenderingContext.texParameterf()`, `WebGLRenderingContext.bindTexture()`, `WebGLRenderingContext.texImage2D()`, and others.
   */
  RGB16UI: 0x8D77;

  /**
   * Constants passed to `WebGLRenderingContext.texParameteri()`, `WebGLRenderingContext.texParameterf()`, `WebGLRenderingContext.bindTexture()`, `WebGLRenderingContext.texImage2D()`, and others.
   */
  RGBA8UI: 0x8D7C;

  /**
   * Constants passed to `WebGLRenderingContext.texParameteri()`, `WebGLRenderingContext.texParameterf()`, `WebGLRenderingContext.bindTexture()`, `WebGLRenderingContext.texImage2D()`, and others.
   */
  RGB8UI: 0x8D7D;

  /**
   * Constants passed to `WebGLRenderingContext.texParameteri()`, `WebGLRenderingContext.texParameterf()`, `WebGLRenderingContext.bindTexture()`, `WebGLRenderingContext.texImage2D()`, and others.
   */
  RGBA32I: 0x8D82;

  /**
   * Constants passed to `WebGLRenderingContext.texParameteri()`, `WebGLRenderingContext.texParameterf()`, `WebGLRenderingContext.bindTexture()`, `WebGLRenderingContext.texImage2D()`, and others.
   */
  RGB32I: 0x8D83;

  /**
   * Constants passed to `WebGLRenderingContext.texParameteri()`, `WebGLRenderingContext.texParameterf()`, `WebGLRenderingContext.bindTexture()`, `WebGLRenderingContext.texImage2D()`, and others.
   */
  RGBA16I: 0x8D88;

  /**
   * Constants passed to `WebGLRenderingContext.texParameteri()`, `WebGLRenderingContext.texParameterf()`, `WebGLRenderingContext.bindTexture()`, `WebGLRenderingContext.texImage2D()`, and others.
   */
  RGB16I: 0x8D89;

  /**
   * Constants passed to `WebGLRenderingContext.texParameteri()`, `WebGLRenderingContext.texParameterf()`, `WebGLRenderingContext.bindTexture()`, `WebGLRenderingContext.texImage2D()`, and others.
   */
  RGBA8I: 0x8D8E;

  /**
   * Constants passed to `WebGLRenderingContext.texParameteri()`, `WebGLRenderingContext.texParameterf()`, `WebGLRenderingContext.bindTexture()`, `WebGLRenderingContext.texImage2D()`, and others.
   */
  RGB8I: 0x8D8F;

  /**
   * Constants passed to `WebGLRenderingContext.texParameteri()`, `WebGLRenderingContext.texParameterf()`, `WebGLRenderingContext.bindTexture()`, `WebGLRenderingContext.texImage2D()`, and others.
   */
  RED_INTEGER: 0x8D94;

  /**
   * Constants passed to `WebGLRenderingContext.texParameteri()`, `WebGLRenderingContext.texParameterf()`, `WebGLRenderingContext.bindTexture()`, `WebGLRenderingContext.texImage2D()`, and others.
   */
  RGB_INTEGER: 0x8D98;

  /**
   * Constants passed to `WebGLRenderingContext.texParameteri()`, `WebGLRenderingContext.texParameterf()`, `WebGLRenderingContext.bindTexture()`, `WebGLRenderingContext.texImage2D()`, and others.
   */
  RGBA_INTEGER: 0x8D99;

  /**
   * Select sampler 2 d array in WebGL operations for samplers.
   */
  SAMPLER_2D_ARRAY: 0x8DC1;

  /**
   * Select sampler 2 d array shadow in WebGL operations for samplers.
   */
  SAMPLER_2D_ARRAY_SHADOW: 0x8DC4;

  /**
   * Select sampler cube shadow in WebGL operations for samplers.
   */
  SAMPLER_CUBE_SHADOW: 0x8DC5;

  /**
   * Select unsigned int vec2 in WebGL operations for data types.
   */
  UNSIGNED_INT_VEC2: 0x8DC6;

  /**
   * Select unsigned int vec3 in WebGL operations for data types.
   */
  UNSIGNED_INT_VEC3: 0x8DC7;

  /**
   * Select unsigned int vec4 in WebGL operations for data types.
   */
  UNSIGNED_INT_VEC4: 0x8DC8;

  /**
   * Select int sampler 2 d in WebGL operations for samplers.
   */
  INT_SAMPLER_2D: 0x8DCA;

  /**
   * Select int sampler 3 d in WebGL operations for samplers.
   */
  INT_SAMPLER_3D: 0x8DCB;

  /**
   * Select int sampler cube in WebGL operations for samplers.
   */
  INT_SAMPLER_CUBE: 0x8DCC;

  /**
   * Select int sampler 2 d array in WebGL operations for samplers.
   */
  INT_SAMPLER_2D_ARRAY: 0x8DCF;

  /**
   * Select unsigned int sampler 2 d in WebGL operations for samplers.
   */
  UNSIGNED_INT_SAMPLER_2D: 0x8DD2;

  /**
   * Select unsigned int sampler 3 d in WebGL operations for samplers.
   */
  UNSIGNED_INT_SAMPLER_3D: 0x8DD3;

  /**
   * Select unsigned int sampler cube in WebGL operations for samplers.
   */
  UNSIGNED_INT_SAMPLER_CUBE: 0x8DD4;

  /**
   * Select unsigned int sampler 2 d array in WebGL operations for samplers.
   */
  UNSIGNED_INT_SAMPLER_2D_ARRAY: 0x8DD7;

  /**
   * Select depth component32 f in WebGL operations for miscellaneous constants.
   */
  DEPTH_COMPONENT32F: 0x8CAC;

  /**
   * Select depth32 f stencil8 in WebGL operations for miscellaneous constants.
   */
  DEPTH32F_STENCIL8: 0x8CAD;

  /**
   * Select float 32 unsigned int 24 8 rev in WebGL operations for pixel types.
   */
  FLOAT_32_UNSIGNED_INT_24_8_REV: 0x8DAD;

  /**
   * Select framebuffer attachment color encoding in WebGL operations for framebuffers and renderbuffers.
   */
  FRAMEBUFFER_ATTACHMENT_COLOR_ENCODING: 0x8210;

  /**
   * Select framebuffer attachment component type in WebGL operations for framebuffers and renderbuffers.
   */
  FRAMEBUFFER_ATTACHMENT_COMPONENT_TYPE: 0x8211;

  /**
   * Select framebuffer attachment red size in WebGL operations for framebuffers and renderbuffers.
   */
  FRAMEBUFFER_ATTACHMENT_RED_SIZE: 0x8212;

  /**
   * Select framebuffer attachment green size in WebGL operations for framebuffers and renderbuffers.
   */
  FRAMEBUFFER_ATTACHMENT_GREEN_SIZE: 0x8213;

  /**
   * Select framebuffer attachment blue size in WebGL operations for framebuffers and renderbuffers.
   */
  FRAMEBUFFER_ATTACHMENT_BLUE_SIZE: 0x8214;

  /**
   * Select framebuffer attachment alpha size in WebGL operations for framebuffers and renderbuffers.
   */
  FRAMEBUFFER_ATTACHMENT_ALPHA_SIZE: 0x8215;

  /**
   * Select framebuffer attachment depth size in WebGL operations for framebuffers and renderbuffers.
   */
  FRAMEBUFFER_ATTACHMENT_DEPTH_SIZE: 0x8216;

  /**
   * Select framebuffer attachment stencil size in WebGL operations for framebuffers and renderbuffers.
   */
  FRAMEBUFFER_ATTACHMENT_STENCIL_SIZE: 0x8217;

  /**
   * Select framebuffer default in WebGL operations for framebuffers and renderbuffers.
   */
  FRAMEBUFFER_DEFAULT: 0x8218;

  /**
   * WebGL enumeration for unsigned int 24 8. Refer to this value on the rendering context as `gl.UNSIGNED_INT_24_8`.
   */
  UNSIGNED_INT_24_8: 0x84FA;

  /**
   * Select depth24 stencil8 in WebGL operations for framebuffers and renderbuffers.
   */
  DEPTH24_STENCIL8: 0x88F0;

  /**
   * Select unsigned normalized in WebGL operations for data types.
   */
  UNSIGNED_NORMALIZED: 0x8C17;

  /**
   * Select draw framebuffer binding in WebGL operations for framebuffers and renderbuffers.
   */
  DRAW_FRAMEBUFFER_BINDING: 0x8CA6;

  /**
   * Select read framebuffer in WebGL operations for framebuffers and renderbuffers.
   */
  READ_FRAMEBUFFER: 0x8CA8;

  /**
   * Select draw framebuffer in WebGL operations for framebuffers and renderbuffers.
   */
  DRAW_FRAMEBUFFER: 0x8CA9;

  /**
   * Select read framebuffer binding in WebGL operations for framebuffers and renderbuffers.
   */
  READ_FRAMEBUFFER_BINDING: 0x8CAA;

  /**
   * Select renderbuffer samples in WebGL operations for framebuffers and renderbuffers.
   */
  RENDERBUFFER_SAMPLES: 0x8CAB;

  /**
   * Select framebuffer attachment texture layer in WebGL operations for framebuffers and renderbuffers.
   */
  FRAMEBUFFER_ATTACHMENT_TEXTURE_LAYER: 0x8CD4;

  /**
   * Select max color attachments in WebGL operations for draw buffers.
   */
  MAX_COLOR_ATTACHMENTS: 0x8CDF;

  /**
   * Select color attachment1 in WebGL operations for draw buffers.
   */
  COLOR_ATTACHMENT1: 0x8CE1;

  /**
   * Select color attachment2 in WebGL operations for draw buffers.
   */
  COLOR_ATTACHMENT2: 0x8CE2;

  /**
   * Select color attachment3 in WebGL operations for draw buffers.
   */
  COLOR_ATTACHMENT3: 0x8CE3;

  /**
   * Select color attachment4 in WebGL operations for draw buffers.
   */
  COLOR_ATTACHMENT4: 0x8CE4;

  /**
   * Select color attachment5 in WebGL operations for draw buffers.
   */
  COLOR_ATTACHMENT5: 0x8CE5;

  /**
   * Select color attachment6 in WebGL operations for draw buffers.
   */
  COLOR_ATTACHMENT6: 0x8CE6;

  /**
   * Select color attachment7 in WebGL operations for draw buffers.
   */
  COLOR_ATTACHMENT7: 0x8CE7;

  /**
   * Select color attachment8 in WebGL operations for draw buffers.
   */
  COLOR_ATTACHMENT8: 0x8CE8;

  /**
   * Select color attachment9 in WebGL operations for draw buffers.
   */
  COLOR_ATTACHMENT9: 0x8CE9;

  /**
   * Select color attachment10 in WebGL operations for draw buffers.
   */
  COLOR_ATTACHMENT10: 0x8CEA;

  /**
   * Select color attachment11 in WebGL operations for draw buffers.
   */
  COLOR_ATTACHMENT11: 0x8CEB;

  /**
   * Select color attachment12 in WebGL operations for draw buffers.
   */
  COLOR_ATTACHMENT12: 0x8CEC;

  /**
   * Select color attachment13 in WebGL operations for draw buffers.
   */
  COLOR_ATTACHMENT13: 0x8CED;

  /**
   * Select color attachment14 in WebGL operations for draw buffers.
   */
  COLOR_ATTACHMENT14: 0x8CEE;

  /**
   * Select color attachment15 in WebGL operations for draw buffers.
   */
  COLOR_ATTACHMENT15: 0x8CEF;

  /**
   * Select framebuffer incomplete multisample in WebGL operations for framebuffers and renderbuffers.
   */
  FRAMEBUFFER_INCOMPLETE_MULTISAMPLE: 0x8D56;

  /**
   * Select max samples in WebGL operations for samplers.
   */
  MAX_SAMPLES: 0x8D57;

  /**
   * Select half float in WebGL operations for pixel types.
   */
  HALF_FLOAT: 0x140B;

  /**
   * Select rg in WebGL operations for pixel types.
   */
  RG: 0x8227;

  /**
   * Select rg integer in WebGL operations for pixel types.
   */
  RG_INTEGER: 0x8228;

  /**
   * Constants passed to `WebGLRenderingContext.texParameteri()`, `WebGLRenderingContext.texParameterf()`, `WebGLRenderingContext.bindTexture()`, `WebGLRenderingContext.texImage2D()`, and others.
   */
  R8: 0x8229;

  /**
   * Constants passed to `WebGLRenderingContext.texParameteri()`, `WebGLRenderingContext.texParameterf()`, `WebGLRenderingContext.bindTexture()`, `WebGLRenderingContext.texImage2D()`, and others.
   */
  RG8: 0x822B;

  /**
   * WebGL enumeration for r16 f. Refer to this value on the rendering context as `gl.R16F`.
   */
  R16F: 0x822D;

  /**
   * WebGL enumeration for r32 f. Refer to this value on the rendering context as `gl.R32F`.
   */
  R32F: 0x822E;

  /**
   * WebGL enumeration for rg16 f. Refer to this value on the rendering context as `gl.RG16F`.
   */
  RG16F: 0x822F;

  /**
   * WebGL enumeration for rg32 f. Refer to this value on the rendering context as `gl.RG32F`.
   */
  RG32F: 0x8230;

  /**
   * WebGL enumeration for r8 i. Refer to this value on the rendering context as `gl.R8I`.
   */
  R8I: 0x8231;

  /**
   * WebGL enumeration for r8 UI. Refer to this value on the rendering context as `gl.R8UI`.
   */
  R8UI: 0x8232;

  /**
   * WebGL enumeration for r16 i. Refer to this value on the rendering context as `gl.R16I`.
   */
  R16I: 0x8233;

  /**
   * WebGL enumeration for r16 UI. Refer to this value on the rendering context as `gl.R16UI`.
   */
  R16UI: 0x8234;

  /**
   * WebGL enumeration for r32 i. Refer to this value on the rendering context as `gl.R32I`.
   */
  R32I: 0x8235;

  /**
   * WebGL enumeration for r32 UI. Refer to this value on the rendering context as `gl.R32UI`.
   */
  R32UI: 0x8236;

  /**
   * WebGL enumeration for rg8 i. Refer to this value on the rendering context as `gl.RG8I`.
   */
  RG8I: 0x8237;

  /**
   * WebGL enumeration for rg8 UI. Refer to this value on the rendering context as `gl.RG8UI`.
   */
  RG8UI: 0x8238;

  /**
   * WebGL enumeration for rg16 i. Refer to this value on the rendering context as `gl.RG16I`.
   */
  RG16I: 0x8239;

  /**
   * WebGL enumeration for rg16 UI. Refer to this value on the rendering context as `gl.RG16UI`.
   */
  RG16UI: 0x823A;

  /**
   * WebGL enumeration for rg32 i. Refer to this value on the rendering context as `gl.RG32I`.
   */
  RG32I: 0x823B;

  /**
   * WebGL enumeration for rg32 UI. Refer to this value on the rendering context as `gl.RG32UI`.
   */
  RG32UI: 0x823C;

  /**
   * Query with `gl.getParameter(gl.VERTEX_ARRAY_BINDING)`.
   */
  VERTEX_ARRAY_BINDING: 0x85B5;

  /**
   * WebGL enumeration for r8 snorm. Refer to this value on the rendering context as `gl.R8_SNORM`.
   */
  R8_SNORM: 0x8F94;

  /**
   * WebGL enumeration for rg8 snorm. Refer to this value on the rendering context as `gl.RG8_SNORM`.
   */
  RG8_SNORM: 0x8F95;

  /**
   * WebGL enumeration for rgb8 snorm. Refer to this value on the rendering context as `gl.RGB8_SNORM`.
   */
  RGB8_SNORM: 0x8F96;

  /**
   * WebGL enumeration for rgba8 snorm. Refer to this value on the rendering context as `gl.RGBA8_SNORM`.
   */
  RGBA8_SNORM: 0x8F97;

  /**
   * Select signed normalized in WebGL operations for data types.
   */
  SIGNED_NORMALIZED: 0x8F9C;

  /**
   * Select copy read buffer in WebGL operations for buffers.
   */
  COPY_READ_BUFFER: 0x8F36;

  /**
   * Select copy write buffer in WebGL operations for buffers.
   */
  COPY_WRITE_BUFFER: 0x8F37;

  /**
   * Select copy read buffer binding in WebGL operations for buffers.
   */
  COPY_READ_BUFFER_BINDING: 0x8F36;

  /**
   * Select copy write buffer binding in WebGL operations for buffers.
   */
  COPY_WRITE_BUFFER_BINDING: 0x8F37;

  /**
   * Select uniform buffer in WebGL operations for uniforms.
   */
  UNIFORM_BUFFER: 0x8A11;

  /**
   * Select uniform buffer binding in WebGL operations for uniforms.
   */
  UNIFORM_BUFFER_BINDING: 0x8A28;

  /**
   * Select uniform buffer start in WebGL operations for uniforms.
   */
  UNIFORM_BUFFER_START: 0x8A29;

  /**
   * Select uniform buffer size in WebGL operations for uniforms.
   */
  UNIFORM_BUFFER_SIZE: 0x8A2A;

  /**
   * Select max vertex uniform blocks in WebGL operations for uniforms.
   */
  MAX_VERTEX_UNIFORM_BLOCKS: 0x8A2B;

  /**
   * Select max fragment uniform blocks in WebGL operations for uniforms.
   */
  MAX_FRAGMENT_UNIFORM_BLOCKS: 0x8A2D;

  /**
   * Select max combined uniform blocks in WebGL operations for uniforms.
   */
  MAX_COMBINED_UNIFORM_BLOCKS: 0x8A2E;

  /**
   * Select max uniform buffer bindings in WebGL operations for uniforms.
   */
  MAX_UNIFORM_BUFFER_BINDINGS: 0x8A2F;

  /**
   * Select max uniform block size in WebGL operations for uniforms.
   */
  MAX_UNIFORM_BLOCK_SIZE: 0x8A30;

  /**
   * Select max combined vertex uniform components in WebGL operations for uniforms.
   */
  MAX_COMBINED_VERTEX_UNIFORM_COMPONENTS: 0x8A31;

  /**
   * Select max combined fragment uniform components in WebGL operations for uniforms.
   */
  MAX_COMBINED_FRAGMENT_UNIFORM_COMPONENTS: 0x8A33;

  /**
   * Select uniform buffer offset alignment in WebGL operations for uniforms.
   */
  UNIFORM_BUFFER_OFFSET_ALIGNMENT: 0x8A34;

  /**
   * Select active uniform blocks in WebGL operations for uniforms.
   */
  ACTIVE_UNIFORM_BLOCKS: 0x8A36;

  /**
   * Select uniform type in WebGL operations for uniforms.
   */
  UNIFORM_TYPE: 0x8A37;

  /**
   * Select uniform size in WebGL operations for uniforms.
   */
  UNIFORM_SIZE: 0x8A38;

  /**
   * Select uniform block index in WebGL operations for uniforms.
   */
  UNIFORM_BLOCK_INDEX: 0x8A3A;

  /**
   * Select uniform offset in WebGL operations for uniforms.
   */
  UNIFORM_OFFSET: 0x8A3B;

  /**
   * Select uniform array stride in WebGL operations for uniforms.
   */
  UNIFORM_ARRAY_STRIDE: 0x8A3C;

  /**
   * Select uniform matrix stride in WebGL operations for uniforms.
   */
  UNIFORM_MATRIX_STRIDE: 0x8A3D;

  /**
   * Select uniform is row major in WebGL operations for uniforms.
   */
  UNIFORM_IS_ROW_MAJOR: 0x8A3E;

  /**
   * Select uniform block binding in WebGL operations for uniforms.
   */
  UNIFORM_BLOCK_BINDING: 0x8A3F;

  /**
   * Select uniform block data size in WebGL operations for uniforms.
   */
  UNIFORM_BLOCK_DATA_SIZE: 0x8A40;

  /**
   * Select uniform block active uniforms in WebGL operations for uniforms.
   */
  UNIFORM_BLOCK_ACTIVE_UNIFORMS: 0x8A42;

  /**
   * Select uniform block active uniform indices in WebGL operations for uniforms.
   */
  UNIFORM_BLOCK_ACTIVE_UNIFORM_INDICES: 0x8A43;

  /**
   * Select uniform block referenced by vertex shader in WebGL operations for uniforms.
   */
  UNIFORM_BLOCK_REFERENCED_BY_VERTEX_SHADER: 0x8A44;

  /**
   * Select uniform block referenced by fragment shader in WebGL operations for uniforms.
   */
  UNIFORM_BLOCK_REFERENCED_BY_FRAGMENT_SHADER: 0x8A46;

  /**
   * Select invalid index in WebGL operations for miscellaneous constants.
   */
  INVALID_INDEX: 0xFFFFFFFF;

  /**
   * Query with `gl.getParameter(gl.MAX_VERTEX_OUTPUT_COMPONENTS)`.
   */
  MAX_VERTEX_OUTPUT_COMPONENTS: 0x9122;

  /**
   * Query with `gl.getParameter(gl.MAX_FRAGMENT_INPUT_COMPONENTS)`.
   */
  MAX_FRAGMENT_INPUT_COMPONENTS: 0x9125;

  /**
   * Query with `gl.getParameter(gl.MAX_SERVER_WAIT_TIMEOUT)`.
   */
  MAX_SERVER_WAIT_TIMEOUT: 0x9111;

  /**
   * Select object type in WebGL operations for sync objects.
   */
  OBJECT_TYPE: 0x9112;

  /**
   * Select sync condition in WebGL operations for sync objects.
   */
  SYNC_CONDITION: 0x9113;

  /**
   * Select sync status in WebGL operations for sync objects.
   */
  SYNC_STATUS: 0x9114;

  /**
   * Select sync flags in WebGL operations for sync objects.
   */
  SYNC_FLAGS: 0x9115;

  /**
   * Select sync fence in WebGL operations for sync objects.
   */
  SYNC_FENCE: 0x9116;

  /**
   * Select sync GPU commands complete in WebGL operations for sync objects.
   */
  SYNC_GPU_COMMANDS_COMPLETE: 0x9117;

  /**
   * Select unsignaled in WebGL operations for sync objects.
   */
  UNSIGNALED: 0x9118;

  /**
   * Select signaled in WebGL operations for sync objects.
   */
  SIGNALED: 0x9119;

  /**
   * Select already signaled in WebGL operations for sync objects.
   */
  ALREADY_SIGNALED: 0x911A;

  /**
   * Select timeout expired in WebGL operations for sync objects.
   */
  TIMEOUT_EXPIRED: 0x911B;

  /**
   * Select condition satisfied in WebGL operations for sync objects.
   */
  CONDITION_SATISFIED: 0x911C;

  /**
   * Select wait failed in WebGL operations for sync objects.
   */
  WAIT_FAILED: 0x911D;

  /**
   * Select sync flush commands bit in WebGL operations for sync objects.
   */
  SYNC_FLUSH_COMMANDS_BIT: 0x00000001;

  /**
   * Select vertex attrib array divisor in WebGL operations for vertex attributes.
   */
  VERTEX_ATTRIB_ARRAY_DIVISOR: 0x88FE;

  /**
   * Select any samples passed in WebGL operations for queries.
   */
  ANY_SAMPLES_PASSED: 0x8C2F;

  /**
   * Select any samples passed conservative in WebGL operations for queries.
   */
  ANY_SAMPLES_PASSED_CONSERVATIVE: 0x8D6A;

  /**
   * Select sampler binding in WebGL operations for samplers.
   */
  SAMPLER_BINDING: 0x8919;

  /**
   * Constants passed to `WebGLRenderingContext.texParameteri()`, `WebGLRenderingContext.texParameterf()`, `WebGLRenderingContext.bindTexture()`, `WebGLRenderingContext.texImage2D()`, and others.
   */
  RGB10_A2UI: 0x906F;

  /**
   * Select int 2 10 10 10 rev in WebGL operations for pixel types.
   */
  INT_2_10_10_10_REV: 0x8D9F;

  /**
   * Select transform feedback in WebGL operations for transform feedback.
   */
  TRANSFORM_FEEDBACK: 0x8E22;

  /**
   * Select transform feedback paused in WebGL operations for transform feedback.
   */
  TRANSFORM_FEEDBACK_PAUSED: 0x8E23;

  /**
   * Select transform feedback active in WebGL operations for transform feedback.
   */
  TRANSFORM_FEEDBACK_ACTIVE: 0x8E24;

  /**
   * Select transform feedback binding in WebGL operations for transform feedback.
   */
  TRANSFORM_FEEDBACK_BINDING: 0x8E25;

  /**
   * Constants passed to `WebGLRenderingContext.texParameteri()`, `WebGLRenderingContext.texParameterf()`, `WebGLRenderingContext.bindTexture()`, `WebGLRenderingContext.texImage2D()`, and others.
   */
  TEXTURE_IMMUTABLE_FORMAT: 0x912F;

  /**
   * Query with `gl.getParameter(gl.MAX_ELEMENT_INDEX)`.
   */
  MAX_ELEMENT_INDEX: 0x8D6B;

  /**
   * Constants passed to `WebGLRenderingContext.texParameteri()`, `WebGLRenderingContext.texParameterf()`, `WebGLRenderingContext.bindTexture()`, `WebGLRenderingContext.texImage2D()`, and others.
   */
  TEXTURE_IMMUTABLE_LEVELS: 0x82DF;

  /**
   * Select timeout ignored in WebGL operations for miscellaneous constants.
   */
  TIMEOUT_IGNORED: -1;

  /**
   * Select max client wait timeout webgl in WebGL operations for miscellaneous constants.
   */
  MAX_CLIENT_WAIT_TIMEOUT_WEBGL: 0x9247;

  /**
   * The `WebGL2RenderingContext.clearBuffer[fiuv]()` methods of the WebGL 2 API clear buffers from the currently bound framebuffer.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/clearBuffer)
   */
  clearBufferfv(buffer: GLenum, drawbuffer: GLint, values: Iterable<GLfloat>, srcOffset?: number): void;

  /**
   * The `WebGL2RenderingContext.clearBuffer[fiuv]()` methods of the WebGL 2 API clear buffers from the currently bound framebuffer.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/clearBuffer)
   */
  clearBufferiv(buffer: GLenum, drawbuffer: GLint, values: Iterable<GLint>, srcOffset?: number): void;

  /**
   * The `WebGL2RenderingContext.clearBuffer[fiuv]()` methods of the WebGL 2 API clear buffers from the currently bound framebuffer.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/clearBuffer)
   */
  clearBufferuiv(buffer: GLenum, drawbuffer: GLint, values: Iterable<GLuint>, srcOffset?: number): void;

  /**
   * The `WebGL2RenderingContext.drawBuffers()` method of the WebGL 2 API defines draw buffers to which fragment colors are written into. The draw buffer settings are part of the state of the currently bound framebuffer or the drawing buffer if no framebuffer is bound.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/drawBuffers)
   */
  drawBuffers(buffers: Iterable<GLenum>): void;

  /**
   * The `WebGL2RenderingContext.getActiveUniforms()` method of the WebGL 2 API retrieves information about active uniforms within a `WebGLProgram`.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/getActiveUniforms)
   */
  getActiveUniforms(program: WebGLProgram, uniformIndices: Iterable<GLuint>, pname: GLenum): any;

  /**
   * The `WebGL2RenderingContext.getUniformIndices()` method of the WebGL 2 API retrieves the indices of a number of uniforms within a `WebGLProgram`.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/getUniformIndices)
   */
  getUniformIndices(program: WebGLProgram, uniformNames: Iterable<string>): GLuint[] | null;

  /**
   * The `WebGL2RenderingContext.invalidateFramebuffer()` method of the WebGL 2 API invalidates the contents of attachments in a framebuffer.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/invalidateFramebuffer)
   */
  invalidateFramebuffer(target: GLenum, attachments: Iterable<GLenum>): void;

  /**
   * The `WebGL2RenderingContext.invalidateSubFramebuffer()` method of the WebGL 2 API invalidates portions of the contents of attachments in a framebuffer.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/invalidateSubFramebuffer)
   */
  invalidateSubFramebuffer(target: GLenum, attachments: Iterable<GLenum>, x: GLint, y: GLint, width: GLsizei, height: GLsizei): void;

  /**
   * The `WebGL2RenderingContext.transformFeedbackVaryings()` method of the WebGL 2 API specifies values to record in `WebGLTransformFeedback` buffers.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/transformFeedbackVaryings)
   */
  transformFeedbackVaryings(program: WebGLProgram, varyings: Iterable<string>, bufferMode: GLenum): void;

  /**
   * The `WebGL2RenderingContext.uniform[1234][uif][v]()` methods of the WebGL API specify values of uniform variables.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/uniform)
   */
  uniform1uiv(location: WebGLUniformLocation | null, data: Iterable<GLuint>, srcOffset?: number, srcLength?: GLuint): void;

  /**
   * The `WebGL2RenderingContext.uniform[1234][uif][v]()` methods of the WebGL API specify values of uniform variables.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/uniform)
   */
  uniform2uiv(location: WebGLUniformLocation | null, data: Iterable<GLuint>, srcOffset?: number, srcLength?: GLuint): void;

  /**
   * The `WebGL2RenderingContext.uniform[1234][uif][v]()` methods of the WebGL API specify values of uniform variables.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/uniform)
   */
  uniform3uiv(location: WebGLUniformLocation | null, data: Iterable<GLuint>, srcOffset?: number, srcLength?: GLuint): void;

  /**
   * The `WebGL2RenderingContext.uniform[1234][uif][v]()` methods of the WebGL API specify values of uniform variables.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/uniform)
   */
  uniform4uiv(location: WebGLUniformLocation | null, data: Iterable<GLuint>, srcOffset?: number, srcLength?: GLuint): void;

  /**
   * The `WebGL2RenderingContext.uniformMatrix[234]x[234]fv()` methods of the WebGL 2 API specify matrix values for uniform variables.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/uniformMatrix)
   */
  uniformMatrix2x3fv(location: WebGLUniformLocation | null, transpose: GLboolean, data: Iterable<GLfloat>, srcOffset?: number, srcLength?: GLuint): void;

  /**
   * The `WebGL2RenderingContext.uniformMatrix[234]x[234]fv()` methods of the WebGL 2 API specify matrix values for uniform variables.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/uniformMatrix)
   */
  uniformMatrix2x4fv(location: WebGLUniformLocation | null, transpose: GLboolean, data: Iterable<GLfloat>, srcOffset?: number, srcLength?: GLuint): void;

  /**
   * The `WebGL2RenderingContext.uniformMatrix[234]x[234]fv()` methods of the WebGL 2 API specify matrix values for uniform variables.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/uniformMatrix)
   */
  uniformMatrix3x2fv(location: WebGLUniformLocation | null, transpose: GLboolean, data: Iterable<GLfloat>, srcOffset?: number, srcLength?: GLuint): void;

  /**
   * The `WebGL2RenderingContext.uniformMatrix[234]x[234]fv()` methods of the WebGL 2 API specify matrix values for uniform variables.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/uniformMatrix)
   */
  uniformMatrix3x4fv(location: WebGLUniformLocation | null, transpose: GLboolean, data: Iterable<GLfloat>, srcOffset?: number, srcLength?: GLuint): void;

  /**
   * The `WebGL2RenderingContext.uniformMatrix[234]x[234]fv()` methods of the WebGL 2 API specify matrix values for uniform variables.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/uniformMatrix)
   */
  uniformMatrix4x2fv(location: WebGLUniformLocation | null, transpose: GLboolean, data: Iterable<GLfloat>, srcOffset?: number, srcLength?: GLuint): void;

  /**
   * The `WebGL2RenderingContext.uniformMatrix[234]x[234]fv()` methods of the WebGL 2 API specify matrix values for uniform variables.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/uniformMatrix)
   */
  uniformMatrix4x3fv(location: WebGLUniformLocation | null, transpose: GLboolean, data: Iterable<GLfloat>, srcOffset?: number, srcLength?: GLuint): void;

  /**
   * The `WebGL2RenderingContext.vertexAttribI4[u]i[v]()` methods of the WebGL 2 API specify integer values for generic vertex attributes.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/vertexAttribI)
   */
  vertexAttribI4iv(index: GLuint, values: Iterable<GLint>): void;

  /**
   * The `WebGL2RenderingContext.vertexAttribI4[u]i[v]()` methods of the WebGL 2 API specify integer values for generic vertex attributes.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/vertexAttribI)
   */
  vertexAttribI4uiv(index: GLuint, values: Iterable<GLuint>): void;
}
