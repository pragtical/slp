/**
 * Web GL rendering context base interface. Members include `canvas`, `drawingBufferColorSpace`, `drawingBufferHeight` and `drawingBufferWidth`.
 */
declare class WebGLRenderingContextBase {

  /**
   * The `WebGLRenderingContext.canvas` property is a read-only reference to the `HTMLCanvasElement` or `OffscreenCanvas` object that is associated with the context. It might be `null` if it is not associated with a `canvas` element or an `OffscreenCanvas` object.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/canvas)
   */
  canvas: HTMLCanvasElement | OffscreenCanvas;

  /**
   * The `WebGL2RenderingContext.drawingBufferColorSpace` property specifies the color space of the WebGL drawing buffer. Along with the default (`srgb`), the `display-p3` color space can be used.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/drawingBufferColorSpace)
   */
  drawingBufferColorSpace: PredefinedColorSpace;

  /**
   * The read-only `WebGLRenderingContext.drawingBufferHeight` property represents the actual height of the current drawing buffer. It should match the `height` attribute of the `canvas` element associated with this context, but might differ if the implementation is not able to provide the requested height.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/drawingBufferHeight)
   */
  drawingBufferHeight: GLsizei;

  /**
   * The read-only `WebGLRenderingContext.drawingBufferWidth` property represents the actual width of the current drawing buffer. It should match the `width` attribute of the `canvas` element associated with this context, but might differ if the implementation is not able to provide the requested width.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/drawingBufferWidth)
   */
  drawingBufferWidth: GLsizei;

  /**
   * The `WebGL2RenderingContext.unpackColorSpace` property specifies the color space to convert to when importing textures. Along with the default (`srgb`), the `display-p3` color space can be used.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGL2RenderingContext/unpackColorSpace)
   */
  unpackColorSpace: PredefinedColorSpace;

  /**
   * The `WebGLRenderingContext.activeTexture()` method of the WebGL API specifies which texture unit to make active.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/activeTexture)
   */
  activeTexture(texture: GLenum): void;

  /**
   * The **WebGLRenderingContext.attachShader()** method of the WebGL API attaches either a fragment or vertex `WebGLShader` to a `WebGLProgram`.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/attachShader)
   */
  attachShader(program: WebGLProgram, shader: WebGLShader): void;

  /**
   * The `WebGLRenderingContext.bindAttribLocation()` method of the WebGL API binds a generic vertex index to an attribute variable.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/bindAttribLocation)
   */
  bindAttribLocation(program: WebGLProgram, index: GLuint, name: string): void;

  /**
   * The `WebGLRenderingContext.bindBuffer()` method of the WebGL API binds a given `WebGLBuffer` to a target.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/bindBuffer)
   */
  bindBuffer(target: GLenum, buffer: WebGLBuffer | null): void;

  /**
   * The `WebGLRenderingContext.bindFramebuffer()` method of the WebGL API binds to the specified target the provided `WebGLFramebuffer`, or, if the `framebuffer` argument is null, the default `WebGLFramebuffer`, which is associated with the canvas rendering context.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/bindFramebuffer)
   */
  bindFramebuffer(target: GLenum, framebuffer: WebGLFramebuffer | null): void;

  /**
   * The `WebGLRenderingContext.bindRenderbuffer()` method of the WebGL API binds a given `WebGLRenderbuffer` to a target, which must be `gl.RENDERBUFFER`.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/bindRenderbuffer)
   */
  bindRenderbuffer(target: GLenum, renderbuffer: WebGLRenderbuffer | null): void;

  /**
   * The `WebGLRenderingContext.bindTexture()` method of the WebGL API binds a given `WebGLTexture` to a target (binding point).
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/bindTexture)
   */
  bindTexture(target: GLenum, texture: WebGLTexture | null): void;

  /**
   * The `WebGLRenderingContext.blendColor()` method of the WebGL API is used to set the source and destination blending factors.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/blendColor)
   */
  blendColor(red: GLclampf, green: GLclampf, blue: GLclampf, alpha: GLclampf): void;

  /**
   * The `WebGLRenderingContext.blendEquation()` method of the WebGL API is used to set both the RGB blend equation and alpha blend equation to a single equation.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/blendEquation)
   */
  blendEquation(mode: GLenum): void;

  /**
   * The `WebGLRenderingContext.blendEquationSeparate()` method of the WebGL API is used to set the RGB blend equation and alpha blend equation separately.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/blendEquationSeparate)
   */
  blendEquationSeparate(modeRGB: GLenum, modeAlpha: GLenum): void;

  /**
   * The `WebGLRenderingContext.blendFunc()` method of the WebGL API defines which function is used for blending pixel arithmetic.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/blendFunc)
   */
  blendFunc(sfactor: GLenum, dfactor: GLenum): void;

  /**
   * The `WebGLRenderingContext.blendFuncSeparate()` method of the WebGL API defines which function is used for blending pixel arithmetic for RGB and alpha components separately.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/blendFuncSeparate)
   */
  blendFuncSeparate(srcRGB: GLenum, dstRGB: GLenum, srcAlpha: GLenum, dstAlpha: GLenum): void;

  /**
   * The `WebGLRenderingContext.checkFramebufferStatus()` method of the WebGL API returns the completeness status of the `WebGLFramebuffer` object.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/checkFramebufferStatus)
   */
  checkFramebufferStatus(target: GLenum): GLenum;

  /**
   * The `WebGLRenderingContext.clear()` method of the WebGL API clears buffers to preset values.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/clear)
   */
  clear(mask: GLbitfield): void;

  /**
   * The `WebGLRenderingContext.clearColor()` method of the WebGL API specifies the color values used when clearing color buffers.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/clearColor)
   */
  clearColor(red: GLclampf, green: GLclampf, blue: GLclampf, alpha: GLclampf): void;

  /**
   * The `WebGLRenderingContext.clearDepth()` method of the WebGL API specifies the clear value for the depth buffer.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/clearDepth)
   */
  clearDepth(depth: GLclampf): void;

  /**
   * The `WebGLRenderingContext.clearStencil()` method of the WebGL API specifies the clear value for the stencil buffer.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/clearStencil)
   */
  clearStencil(s: GLint): void;

  /**
   * The `WebGLRenderingContext.colorMask()` method of the WebGL API sets which color components to enable or to disable when drawing or rendering to a `WebGLFramebuffer`.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/colorMask)
   */
  colorMask(red: GLboolean, green: GLboolean, blue: GLboolean, alpha: GLboolean): void;

  /**
   * The **WebGLRenderingContext.compileShader()** method of the WebGL API compiles a GLSL shader into binary data so that it can be used by a `WebGLProgram`.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/compileShader)
   */
  compileShader(shader: WebGLShader): void;

  /**
   * The `copyTexImage2D()` method of the `WebGLRenderingContext` interface of the WebGL API copies pixels from the current `WebGLFramebuffer` into a 2D texture image.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/copyTexImage2D)
   */
  copyTexImage2D(target: GLenum, level: GLint, internalformat: GLenum, x: GLint, y: GLint, width: GLsizei, height: GLsizei, border: GLint): void;

  /**
   * The `copyTexSubImage2D()` method of the `WebGLRenderingContext` interface of the WebGL API copies pixels from the current `WebGLFramebuffer` into a 2D texture sub-image.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/copyTexSubImage2D)
   */
  copyTexSubImage2D(target: GLenum, level: GLint, xoffset: GLint, yoffset: GLint, x: GLint, y: GLint, width: GLsizei, height: GLsizei): void;

  /**
   * The `WebGLRenderingContext.createBuffer()` method of the WebGL API creates and initializes a `WebGLBuffer` storing data such as vertices or colors.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/createBuffer)
   */
  createBuffer(): WebGLBuffer;

  /**
   * The `WebGLRenderingContext.createFramebuffer()` method of the WebGL API creates and initializes a `WebGLFramebuffer` object.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/createFramebuffer)
   */
  createFramebuffer(): WebGLFramebuffer;

  /**
   * The `WebGLRenderingContext.createProgram()` method of the WebGL API creates and initializes a `WebGLProgram` object.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/createProgram)
   */
  createProgram(): WebGLProgram;

  /**
   * The `WebGLRenderingContext.createRenderbuffer()` method of the WebGL API creates and initializes a `WebGLRenderbuffer` object.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/createRenderbuffer)
   */
  createRenderbuffer(): WebGLRenderbuffer;

  /**
   * The `WebGLRenderingContext` method `createShader()` of the WebGL API creates a `WebGLShader` that can then be configured further using `WebGLRenderingContext.shaderSource()` and `WebGLRenderingContext.compileShader()`.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/createShader)
   */
  createShader(type: GLenum): WebGLShader | null;

  /**
   * The `WebGLRenderingContext.createTexture()` method of the WebGL API creates and initializes a `WebGLTexture` object.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/createTexture)
   */
  createTexture(): WebGLTexture;

  /**
   * The `WebGLRenderingContext.cullFace()` method of the WebGL API specifies whether or not front- and/or back-facing polygons can be culled.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/cullFace)
   */
  cullFace(mode: GLenum): void;

  /**
   * The `WebGLRenderingContext.deleteBuffer()` method of the WebGL API deletes a given `WebGLBuffer`. This method has no effect if the buffer has already been deleted. Normally you don't need to call this method yourself, when the buffer object is dereferenced it will be marked as free.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/deleteBuffer)
   */
  deleteBuffer(buffer: WebGLBuffer | null): void;

  /**
   * The `WebGLRenderingContext.deleteFramebuffer()` method of the WebGL API deletes a given `WebGLFramebuffer` object. This method has no effect if the frame buffer has already been deleted.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/deleteFramebuffer)
   */
  deleteFramebuffer(framebuffer: WebGLFramebuffer | null): void;

  /**
   * The `WebGLRenderingContext.deleteProgram()` method of the WebGL API deletes a given `WebGLProgram` object. This method has no effect if the program has already been deleted.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/deleteProgram)
   */
  deleteProgram(program: WebGLProgram | null): void;

  /**
   * The `WebGLRenderingContext.deleteRenderbuffer()` method of the WebGL API deletes a given `WebGLRenderbuffer` object. This method has no effect if the render buffer has already been deleted.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/deleteRenderbuffer)
   */
  deleteRenderbuffer(renderbuffer: WebGLRenderbuffer | null): void;

  /**
   * The `WebGLRenderingContext.deleteShader()` method of the WebGL API marks a given `WebGLShader` object for deletion. It will then be deleted whenever the shader is no longer in use. This method has no effect if the shader has already been deleted, and the `WebGLShader` is automatically marked for deletion when it is destroyed by the garbage collector.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/deleteShader)
   */
  deleteShader(shader: WebGLShader | null): void;

  /**
   * The `WebGLRenderingContext.deleteTexture()` method of the WebGL API deletes a given `WebGLTexture` object. This method has no effect if the texture has already been deleted.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/deleteTexture)
   */
  deleteTexture(texture: WebGLTexture | null): void;

  /**
   * The `WebGLRenderingContext.depthFunc()` method of the WebGL API specifies a function that compares incoming pixel depth to the current depth buffer value.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/depthFunc)
   */
  depthFunc(func: GLenum): void;

  /**
   * The `WebGLRenderingContext.depthMask()` method of the WebGL API sets whether writing into the depth buffer is enabled or disabled.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/depthMask)
   */
  depthMask(flag: GLboolean): void;

  /**
   * The `WebGLRenderingContext.depthRange()` method of the WebGL API specifies the depth range mapping from normalized device coordinates to window or viewport coordinates.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/depthRange)
   */
  depthRange(zNear: GLclampf, zFar: GLclampf): void;

  /**
   * The `WebGLRenderingContext.detachShader()` method of the WebGL API detaches a previously attached `WebGLShader` from a `WebGLProgram`.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/detachShader)
   */
  detachShader(program: WebGLProgram, shader: WebGLShader): void;

  /**
   * The `WebGLRenderingContext.disable()` method of the WebGL API disables specific WebGL capabilities for this context.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/disable)
   */
  disable(cap: GLenum): void;

  /**
   * The `WebGLRenderingContext.disableVertexAttribArray()` method of the WebGL API turns the generic vertex attribute array off at a given index position.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/disableVertexAttribArray)
   */
  disableVertexAttribArray(index: GLuint): void;

  /**
   * The `WebGLRenderingContext.drawArrays()` method of the WebGL API renders primitives from array data.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/drawArrays)
   */
  drawArrays(mode: GLenum, first: GLint, count: GLsizei): void;

  /**
   * The `WebGLRenderingContext.drawElements()` method of the WebGL API renders primitives from array data.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/drawElements)
   */
  drawElements(mode: GLenum, count: GLsizei, type: GLenum, offset: GLintptr): void;

  /**
   * The `WebGLRenderingContext.enable()` method of the WebGL API enables specific WebGL capabilities for this context.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/enable)
   */
  enable(cap: GLenum): void;

  /**
   * The `WebGLRenderingContext` method `enableVertexAttribArray()`, part of the WebGL API, turns on the generic vertex attribute array at the specified index into the list of attribute arrays.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/enableVertexAttribArray)
   */
  enableVertexAttribArray(index: GLuint): void;

  /**
   * The `WebGLRenderingContext.finish()` method of the WebGL API blocks execution until all previously called commands are finished.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/finish)
   */
  finish(): void;

  /**
   * The `WebGLRenderingContext.flush()` method of the WebGL API empties different buffer commands, causing all commands to be executed as quickly as possible.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/flush)
   */
  flush(): void;

  /**
   * The `WebGLRenderingContext.framebufferRenderbuffer()` method of the WebGL API attaches a `WebGLRenderbuffer` object to a `WebGLFramebuffer` object.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/framebufferRenderbuffer)
   */
  framebufferRenderbuffer(target: GLenum, attachment: GLenum, renderbuffertarget: GLenum, renderbuffer: WebGLRenderbuffer | null): void;

  /**
   * The `WebGLRenderingContext.framebufferTexture2D()` method of the WebGL API attaches a texture to a `WebGLFramebuffer`.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/framebufferTexture2D)
   */
  framebufferTexture2D(target: GLenum, attachment: GLenum, textarget: GLenum, texture: WebGLTexture | null, level: GLint): void;

  /**
   * The `WebGLRenderingContext.frontFace()` method of the WebGL API specifies whether polygons are front- or back-facing by setting a winding orientation.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/frontFace)
   */
  frontFace(mode: GLenum): void;

  /**
   * The `WebGLRenderingContext.generateMipmap()` method of the WebGL API generates a set of mipmaps for a `WebGLTexture` object.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/generateMipmap)
   */
  generateMipmap(target: GLenum): void;

  /**
   * The `WebGLRenderingContext.getActiveAttrib()` method of the WebGL API returns a `WebGLActiveInfo` object containing size, type, and name of a vertex attribute. It is generally used when querying unknown attributes either for debugging or generic library creation.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/getActiveAttrib)
   */
  getActiveAttrib(program: WebGLProgram, index: GLuint): WebGLActiveInfo | null;

  /**
   * The `WebGLRenderingContext.getActiveUniform()` method of the WebGL API returns a `WebGLActiveInfo` object containing size, type, and name of a uniform attribute. It is generally used when querying unknown uniforms either for debugging or generic library creation.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/getActiveUniform)
   */
  getActiveUniform(program: WebGLProgram, index: GLuint): WebGLActiveInfo | null;

  /**
   * The `WebGLRenderingContext.getAttachedShaders()` method of the WebGL API returns a list of `WebGLShader` objects attached to a `WebGLProgram`.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/getAttachedShaders)
   */
  getAttachedShaders(program: WebGLProgram): WebGLShader[] | null;

  /**
   * The `WebGLRenderingContext.getAttribLocation()` method of the WebGL API returns the location of an attribute variable in a given `WebGLProgram`.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/getAttribLocation)
   */
  getAttribLocation(program: WebGLProgram, name: string): GLint;

  /**
   * The `WebGLRenderingContext.getBufferParameter()` method of the WebGL API returns information about the buffer.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/getBufferParameter)
   */
  getBufferParameter(target: GLenum, pname: GLenum): any;

  /**
   * The `WebGLRenderingContext.getContextAttributes()` method returns a `WebGLContextAttributes` object that contains the actual context parameters. Might return `null`, if the context is lost.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/getContextAttributes)
   */
  getContextAttributes(): WebGLContextAttributes | null;

  /**
   * The `WebGLRenderingContext.getError()` method of the WebGL API returns error information.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/getError)
   */
  getError(): GLenum;

  /**
   * Enable a WebGL extension for this context. Check for `null` before using the extension, as availability depends on the implementation.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/getExtension)
   */
  getExtension(name: string): any;

  /**
   * Enable a WebGL extension for this context. Check for `null` before using the extension, as availability depends on the implementation.
   */
  getExtension(extensionName: "ANGLE_instanced_arrays"): ANGLE_instanced_arrays | null;

  /**
   * Enable a WebGL extension for this context. Check for `null` before using the extension, as availability depends on the implementation.
   */
  getExtension(extensionName: "EXT_blend_minmax"): EXT_blend_minmax | null;

  /**
   * Enable a WebGL extension for this context. Check for `null` before using the extension, as availability depends on the implementation.
   */
  getExtension(extensionName: "EXT_color_buffer_float"): EXT_color_buffer_float | null;

  /**
   * Enable a WebGL extension for this context. Check for `null` before using the extension, as availability depends on the implementation.
   */
  getExtension(extensionName: "EXT_color_buffer_half_float"): EXT_color_buffer_half_float | null;

  /**
   * Enable a WebGL extension for this context. Check for `null` before using the extension, as availability depends on the implementation.
   */
  getExtension(extensionName: "EXT_float_blend"): EXT_float_blend | null;

  /**
   * Enable a WebGL extension for this context. Check for `null` before using the extension, as availability depends on the implementation.
   */
  getExtension(extensionName: "EXT_frag_depth"): EXT_frag_depth | null;

  /**
   * Enable a WebGL extension for this context. Check for `null` before using the extension, as availability depends on the implementation.
   */
  getExtension(extensionName: "EXT_sRGB"): EXT_sRGB | null;

  /**
   * Enable a WebGL extension for this context. Check for `null` before using the extension, as availability depends on the implementation.
   */
  getExtension(extensionName: "EXT_shader_texture_lod"): EXT_shader_texture_lod | null;

  /**
   * Enable a WebGL extension for this context. Check for `null` before using the extension, as availability depends on the implementation.
   */
  getExtension(extensionName: "EXT_texture_compression_bptc"): EXT_texture_compression_bptc | null;

  /**
   * Enable a WebGL extension for this context. Check for `null` before using the extension, as availability depends on the implementation.
   */
  getExtension(extensionName: "EXT_texture_compression_rgtc"): EXT_texture_compression_rgtc | null;

  /**
   * Enable a WebGL extension for this context. Check for `null` before using the extension, as availability depends on the implementation.
   */
  getExtension(extensionName: "EXT_texture_filter_anisotropic"): EXT_texture_filter_anisotropic | null;

  /**
   * Enable a WebGL extension for this context. Check for `null` before using the extension, as availability depends on the implementation.
   */
  getExtension(extensionName: "KHR_parallel_shader_compile"): KHR_parallel_shader_compile | null;

  /**
   * Enable a WebGL extension for this context. Check for `null` before using the extension, as availability depends on the implementation.
   */
  getExtension(extensionName: "OES_element_index_uint"): OES_element_index_uint | null;

  /**
   * Enable a WebGL extension for this context. Check for `null` before using the extension, as availability depends on the implementation.
   */
  getExtension(extensionName: "OES_fbo_render_mipmap"): OES_fbo_render_mipmap | null;

  /**
   * Enable a WebGL extension for this context. Check for `null` before using the extension, as availability depends on the implementation.
   */
  getExtension(extensionName: "OES_standard_derivatives"): OES_standard_derivatives | null;

  /**
   * Enable a WebGL extension for this context. Check for `null` before using the extension, as availability depends on the implementation.
   */
  getExtension(extensionName: "OES_texture_float"): OES_texture_float | null;

  /**
   * Enable a WebGL extension for this context. Check for `null` before using the extension, as availability depends on the implementation.
   */
  getExtension(extensionName: "OES_texture_float_linear"): OES_texture_float_linear | null;

  /**
   * Enable a WebGL extension for this context. Check for `null` before using the extension, as availability depends on the implementation.
   */
  getExtension(extensionName: "OES_texture_half_float"): OES_texture_half_float | null;

  /**
   * Enable a WebGL extension for this context. Check for `null` before using the extension, as availability depends on the implementation.
   */
  getExtension(extensionName: "OES_texture_half_float_linear"): OES_texture_half_float_linear | null;

  /**
   * Enable a WebGL extension for this context. Check for `null` before using the extension, as availability depends on the implementation.
   */
  getExtension(extensionName: "OES_vertex_array_object"): OES_vertex_array_object | null;

  /**
   * Enable a WebGL extension for this context. Check for `null` before using the extension, as availability depends on the implementation.
   */
  getExtension(extensionName: "OVR_multiview2"): OVR_multiview2 | null;

  /**
   * Enable a WebGL extension for this context. Check for `null` before using the extension, as availability depends on the implementation.
   */
  getExtension(extensionName: "WEBGL_color_buffer_float"): WEBGL_color_buffer_float | null;

  /**
   * Enable a WebGL extension for this context. Check for `null` before using the extension, as availability depends on the implementation.
   */
  getExtension(extensionName: "WEBGL_compressed_texture_astc"): WEBGL_compressed_texture_astc | null;

  /**
   * Enable a WebGL extension for this context. Check for `null` before using the extension, as availability depends on the implementation.
   */
  getExtension(extensionName: "WEBGL_compressed_texture_etc"): WEBGL_compressed_texture_etc | null;

  /**
   * Enable a WebGL extension for this context. Check for `null` before using the extension, as availability depends on the implementation.
   */
  getExtension(extensionName: "WEBGL_compressed_texture_etc1"): WEBGL_compressed_texture_etc1 | null;

  /**
   * Enable a WebGL extension for this context. Check for `null` before using the extension, as availability depends on the implementation.
   */
  getExtension(extensionName: "WEBGL_compressed_texture_pvrtc"): WEBGL_compressed_texture_pvrtc | null;

  /**
   * Enable a WebGL extension for this context. Check for `null` before using the extension, as availability depends on the implementation.
   */
  getExtension(extensionName: "WEBGL_compressed_texture_s3tc"): WEBGL_compressed_texture_s3tc | null;

  /**
   * Enable a WebGL extension for this context. Check for `null` before using the extension, as availability depends on the implementation.
   */
  getExtension(extensionName: "WEBGL_compressed_texture_s3tc_srgb"): WEBGL_compressed_texture_s3tc_srgb | null;

  /**
   * Enable a WebGL extension for this context. Check for `null` before using the extension, as availability depends on the implementation.
   */
  getExtension(extensionName: "WEBGL_debug_renderer_info"): WEBGL_debug_renderer_info | null;

  /**
   * Enable a WebGL extension for this context. Check for `null` before using the extension, as availability depends on the implementation.
   */
  getExtension(extensionName: "WEBGL_debug_shaders"): WEBGL_debug_shaders | null;

  /**
   * Enable a WebGL extension for this context. Check for `null` before using the extension, as availability depends on the implementation.
   */
  getExtension(extensionName: "WEBGL_depth_texture"): WEBGL_depth_texture | null;

  /**
   * Enable a WebGL extension for this context. Check for `null` before using the extension, as availability depends on the implementation.
   */
  getExtension(extensionName: "WEBGL_draw_buffers"): WEBGL_draw_buffers | null;

  /**
   * Enable a WebGL extension for this context. Check for `null` before using the extension, as availability depends on the implementation.
   */
  getExtension(extensionName: "WEBGL_lose_context"): WEBGL_lose_context | null;

  /**
   * Enable a WebGL extension for this context. Check for `null` before using the extension, as availability depends on the implementation.
   */
  getExtension(extensionName: "WEBGL_multi_draw"): WEBGL_multi_draw | null;

  /**
   * The `WebGLRenderingContext.getFramebufferAttachmentParameter()` method of the WebGL API returns information about a framebuffer's attachment.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/getFramebufferAttachmentParameter)
   */
  getFramebufferAttachmentParameter(target: GLenum, attachment: GLenum, pname: GLenum): any;

  /**
   * The `WebGLRenderingContext.getParameter()` method of the WebGL API returns a value for the passed parameter name.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/getParameter)
   */
  getParameter(pname: GLenum): any;

  /**
   * The **WebGLRenderingContext.getProgramInfoLog** returns the information log for the specified `WebGLProgram` object. It contains errors that occurred during failed linking or validation of `WebGLProgram` objects.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/getProgramInfoLog)
   */
  getProgramInfoLog(program: WebGLProgram): string | null;

  /**
   * The `WebGLRenderingContext.getProgramParameter()` method of the WebGL API returns information about the given program.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/getProgramParameter)
   */
  getProgramParameter(program: WebGLProgram, pname: GLenum): any;

  /**
   * The `WebGLRenderingContext.getRenderbufferParameter()` method of the WebGL API returns information about the renderbuffer.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/getRenderbufferParameter)
   */
  getRenderbufferParameter(target: GLenum, pname: GLenum): any;

  /**
   * The **WebGLRenderingContext.getShaderInfoLog** returns the information log for the specified `WebGLShader` object. It contains warnings, debugging and compile information.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/getShaderInfoLog)
   */
  getShaderInfoLog(shader: WebGLShader): string | null;

  /**
   * The `WebGLRenderingContext.getShaderParameter()` method of the WebGL API returns information about the given shader.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/getShaderParameter)
   */
  getShaderParameter(shader: WebGLShader, pname: GLenum): any;

  /**
   * The `WebGLRenderingContext.getShaderPrecisionFormat()` method of the WebGL API returns a new `WebGLShaderPrecisionFormat` object describing the range and precision for the specified shader numeric format.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/getShaderPrecisionFormat)
   */
  getShaderPrecisionFormat(shadertype: GLenum, precisiontype: GLenum): WebGLShaderPrecisionFormat | null;

  /**
   * The `WebGLRenderingContext.getShaderSource()` method of the WebGL API returns the source code of a `WebGLShader` as a string.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/getShaderSource)
   */
  getShaderSource(shader: WebGLShader): string | null;

  /**
   * The `WebGLRenderingContext.getSupportedExtensions()` method returns a list of all the supported WebGL extensions.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/getSupportedExtensions)
   */
  getSupportedExtensions(): string[] | null;

  /**
   * The `WebGLRenderingContext.getTexParameter()` method of the WebGL API returns information about the given texture.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/getTexParameter)
   */
  getTexParameter(target: GLenum, pname: GLenum): any;

  /**
   * The `WebGLRenderingContext.getUniform()` method of the WebGL API returns the value of a uniform variable at a given location.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/getUniform)
   */
  getUniform(program: WebGLProgram, location: WebGLUniformLocation): any;

  /**
   * Part of the WebGL API, the `WebGLRenderingContext` method `getUniformLocation()` returns the location of a specific **uniform** variable which is part of a given `WebGLProgram`.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/getUniformLocation)
   */
  getUniformLocation(program: WebGLProgram, name: string): WebGLUniformLocation | null;

  /**
   * The `WebGLRenderingContext.getVertexAttrib()` method of the WebGL API returns information about a vertex attribute at a given position.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/getVertexAttrib)
   */
  getVertexAttrib(index: GLuint, pname: GLenum): any;

  /**
   * The `WebGLRenderingContext.getVertexAttribOffset()` method of the WebGL API returns the address of a specified vertex attribute.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/getVertexAttribOffset)
   */
  getVertexAttribOffset(index: GLuint, pname: GLenum): GLintptr;

  /**
   * The `WebGLRenderingContext.hint()` method of the WebGL API specifies hints for certain behaviors. The interpretation of these hints depend on the implementation.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/hint)
   */
  hint(target: GLenum, mode: GLenum): void;

  /**
   * The `WebGLRenderingContext.isBuffer()` method of the WebGL API returns `true` if the passed `WebGLBuffer` is valid and `false` otherwise.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/isBuffer)
   */
  isBuffer(buffer: WebGLBuffer | null): GLboolean;

  /**
   * The `WebGLRenderingContext.isContextLost()` method returns a boolean value indicating whether or not the WebGL context has been lost and must be re-established before rendering can resume.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/isContextLost)
   */
  isContextLost(): boolean;

  /**
   * The `WebGLRenderingContext.isEnabled()` method of the WebGL API tests whether a specific WebGL capability is enabled or not for this context.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/isEnabled)
   */
  isEnabled(cap: GLenum): GLboolean;

  /**
   * The `WebGLRenderingContext.isFramebuffer()` method of the WebGL API returns `true` if the passed `WebGLFramebuffer` is valid and `false` otherwise.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/isFramebuffer)
   */
  isFramebuffer(framebuffer: WebGLFramebuffer | null): GLboolean;

  /**
   * The `WebGLRenderingContext.isProgram()` method of the WebGL API returns `true` if the passed `WebGLProgram` is valid, `false` otherwise.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/isProgram)
   */
  isProgram(program: WebGLProgram | null): GLboolean;

  /**
   * The `WebGLRenderingContext.isRenderbuffer()` method of the WebGL API returns `true` if the passed `WebGLRenderbuffer` is valid and `false` otherwise.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/isRenderbuffer)
   */
  isRenderbuffer(renderbuffer: WebGLRenderbuffer | null): GLboolean;

  /**
   * The `WebGLRenderingContext.isShader()` method of the WebGL API returns `true` if the passed `WebGLShader` is valid, `false` otherwise.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/isShader)
   */
  isShader(shader: WebGLShader | null): GLboolean;

  /**
   * The `WebGLRenderingContext.isTexture()` method of the WebGL API returns `true` if the passed `WebGLTexture` is valid and `false` otherwise.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/isTexture)
   */
  isTexture(texture: WebGLTexture | null): GLboolean;

  /**
   * The `WebGLRenderingContext.lineWidth()` method of the WebGL API sets the line width of rasterized lines.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/lineWidth)
   */
  lineWidth(width: GLfloat): void;

  /**
   * The `WebGLRenderingContext` interface's `linkProgram()` method links a given `WebGLProgram`, completing the process of preparing the GPU code for the program's fragment and vertex shaders.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/linkProgram)
   */
  linkProgram(program: WebGLProgram): void;

  /**
   * The `WebGLRenderingContext.pixelStorei()` method of the WebGL API specifies the pixel storage modes.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/pixelStorei)
   */
  pixelStorei(pname: GLenum, param: GLint | GLboolean): void;

  /**
   * The `WebGLRenderingContext.polygonOffset()` method of the WebGL API specifies the scale factors and units to calculate depth values.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/polygonOffset)
   */
  polygonOffset(factor: GLfloat, units: GLfloat): void;

  /**
   * The `WebGLRenderingContext.renderbufferStorage()` method of the WebGL API creates and initializes a renderbuffer object's data store.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/renderbufferStorage)
   */
  renderbufferStorage(target: GLenum, internalformat: GLenum, width: GLsizei, height: GLsizei): void;

  /**
   * The `WebGLRenderingContext.sampleCoverage()` method of the WebGL API specifies multi-sample coverage parameters for anti-aliasing effects.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/sampleCoverage)
   */
  sampleCoverage(value: GLclampf, invert: GLboolean): void;

  /**
   * The `WebGLRenderingContext.scissor()` method of the WebGL API sets a scissor box, which limits the drawing to a specified rectangle.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/scissor)
   */
  scissor(x: GLint, y: GLint, width: GLsizei, height: GLsizei): void;

  /**
   * The `WebGLRenderingContext.shaderSource()` method of the WebGL API sets the source code of a `WebGLShader`.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/shaderSource)
   */
  shaderSource(shader: WebGLShader, source: string): void;

  /**
   * The `WebGLRenderingContext.stencilFunc()` method of the WebGL API sets the front and back function and reference value for stencil testing.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/stencilFunc)
   */
  stencilFunc(func: GLenum, ref: GLint, mask: GLuint): void;

  /**
   * The `WebGLRenderingContext.stencilFuncSeparate()` method of the WebGL API sets the front and/or back function and reference value for stencil testing.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/stencilFuncSeparate)
   */
  stencilFuncSeparate(face: GLenum, func: GLenum, ref: GLint, mask: GLuint): void;

  /**
   * The `WebGLRenderingContext.stencilMask()` method of the WebGL API controls enabling and disabling of both the front and back writing of individual bits in the stencil planes.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/stencilMask)
   */
  stencilMask(mask: GLuint): void;

  /**
   * The `WebGLRenderingContext.stencilMaskSeparate()` method of the WebGL API controls enabling and disabling of front and/or back writing of individual bits in the stencil planes.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/stencilMaskSeparate)
   */
  stencilMaskSeparate(face: GLenum, mask: GLuint): void;

  /**
   * The `WebGLRenderingContext.stencilOp()` method of the WebGL API sets both the front and back-facing stencil test actions.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/stencilOp)
   */
  stencilOp(fail: GLenum, zfail: GLenum, zpass: GLenum): void;

  /**
   * The `WebGLRenderingContext.stencilOpSeparate()` method of the WebGL API sets the front and/or back-facing stencil test actions.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/stencilOpSeparate)
   */
  stencilOpSeparate(face: GLenum, fail: GLenum, zfail: GLenum, zpass: GLenum): void;

  /**
   * The `WebGLRenderingContext.texParameter[fi]()` methods of the WebGL API set texture parameters.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/texParameter)
   */
  texParameterf(target: GLenum, pname: GLenum, param: GLfloat): void;

  /**
   * The `WebGLRenderingContext.texParameter[fi]()` methods of the WebGL API set texture parameters.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/texParameter)
   */
  texParameteri(target: GLenum, pname: GLenum, param: GLint): void;

  /**
   * The `WebGLRenderingContext.uniform[1234][fi][v]()` methods of the WebGL API specify values of uniform variables. All active uniform variables defined in a program object are initialized to 0 when the program object is linked successfully. They retain the values assigned to them by a call to this method until the next successful link operation occurs on the program object, when they are once again initialized to 0.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/uniform)
   */
  uniform1f(location: WebGLUniformLocation | null, x: GLfloat): void;

  /**
   * The `WebGLRenderingContext.uniform[1234][fi][v]()` methods of the WebGL API specify values of uniform variables. All active uniform variables defined in a program object are initialized to 0 when the program object is linked successfully. They retain the values assigned to them by a call to this method until the next successful link operation occurs on the program object, when they are once again initialized to 0.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/uniform)
   */
  uniform1i(location: WebGLUniformLocation | null, x: GLint): void;

  /**
   * The `WebGLRenderingContext.uniform[1234][fi][v]()` methods of the WebGL API specify values of uniform variables. All active uniform variables defined in a program object are initialized to 0 when the program object is linked successfully. They retain the values assigned to them by a call to this method until the next successful link operation occurs on the program object, when they are once again initialized to 0.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/uniform)
   */
  uniform2f(location: WebGLUniformLocation | null, x: GLfloat, y: GLfloat): void;

  /**
   * The `WebGLRenderingContext.uniform[1234][fi][v]()` methods of the WebGL API specify values of uniform variables. All active uniform variables defined in a program object are initialized to 0 when the program object is linked successfully. They retain the values assigned to them by a call to this method until the next successful link operation occurs on the program object, when they are once again initialized to 0.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/uniform)
   */
  uniform2i(location: WebGLUniformLocation | null, x: GLint, y: GLint): void;

  /**
   * The `WebGLRenderingContext.uniform[1234][fi][v]()` methods of the WebGL API specify values of uniform variables. All active uniform variables defined in a program object are initialized to 0 when the program object is linked successfully. They retain the values assigned to them by a call to this method until the next successful link operation occurs on the program object, when they are once again initialized to 0.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/uniform)
   */
  uniform3f(location: WebGLUniformLocation | null, x: GLfloat, y: GLfloat, z: GLfloat): void;

  /**
   * The `WebGLRenderingContext.uniform[1234][fi][v]()` methods of the WebGL API specify values of uniform variables. All active uniform variables defined in a program object are initialized to 0 when the program object is linked successfully. They retain the values assigned to them by a call to this method until the next successful link operation occurs on the program object, when they are once again initialized to 0.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/uniform)
   */
  uniform3i(location: WebGLUniformLocation | null, x: GLint, y: GLint, z: GLint): void;

  /**
   * The `WebGLRenderingContext.uniform[1234][fi][v]()` methods of the WebGL API specify values of uniform variables. All active uniform variables defined in a program object are initialized to 0 when the program object is linked successfully. They retain the values assigned to them by a call to this method until the next successful link operation occurs on the program object, when they are once again initialized to 0.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/uniform)
   */
  uniform4f(location: WebGLUniformLocation | null, x: GLfloat, y: GLfloat, z: GLfloat, w: GLfloat): void;

  /**
   * The `WebGLRenderingContext.uniform[1234][fi][v]()` methods of the WebGL API specify values of uniform variables. All active uniform variables defined in a program object are initialized to 0 when the program object is linked successfully. They retain the values assigned to them by a call to this method until the next successful link operation occurs on the program object, when they are once again initialized to 0.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/uniform)
   */
  uniform4i(location: WebGLUniformLocation | null, x: GLint, y: GLint, z: GLint, w: GLint): void;

  /**
   * The `WebGLRenderingContext.useProgram()` method of the WebGL API sets the specified `WebGLProgram` as part of the current rendering state.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/useProgram)
   */
  useProgram(program: WebGLProgram | null): void;

  /**
   * The `WebGLRenderingContext.validateProgram()` method of the WebGL API validates a `WebGLProgram`. It checks if it is successfully linked and if it can be used in the current WebGL state.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/validateProgram)
   */
  validateProgram(program: WebGLProgram): void;

  /**
   * The `WebGLRenderingContext.vertexAttrib[1234]f[v]()` methods of the WebGL API specify constant values for generic vertex attributes.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/vertexAttrib)
   */
  vertexAttrib1f(index: GLuint, x: GLfloat): void;

  /**
   * The `WebGLRenderingContext.vertexAttrib[1234]f[v]()` methods of the WebGL API specify constant values for generic vertex attributes.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/vertexAttrib)
   */
  vertexAttrib1fv(index: GLuint, values: Float32List): void;

  /**
   * The `WebGLRenderingContext.vertexAttrib[1234]f[v]()` methods of the WebGL API specify constant values for generic vertex attributes.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/vertexAttrib)
   */
  vertexAttrib2f(index: GLuint, x: GLfloat, y: GLfloat): void;

  /**
   * The `WebGLRenderingContext.vertexAttrib[1234]f[v]()` methods of the WebGL API specify constant values for generic vertex attributes.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/vertexAttrib)
   */
  vertexAttrib2fv(index: GLuint, values: Float32List): void;

  /**
   * The `WebGLRenderingContext.vertexAttrib[1234]f[v]()` methods of the WebGL API specify constant values for generic vertex attributes.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/vertexAttrib)
   */
  vertexAttrib3f(index: GLuint, x: GLfloat, y: GLfloat, z: GLfloat): void;

  /**
   * The `WebGLRenderingContext.vertexAttrib[1234]f[v]()` methods of the WebGL API specify constant values for generic vertex attributes.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/vertexAttrib)
   */
  vertexAttrib3fv(index: GLuint, values: Float32List): void;

  /**
   * The `WebGLRenderingContext.vertexAttrib[1234]f[v]()` methods of the WebGL API specify constant values for generic vertex attributes.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/vertexAttrib)
   */
  vertexAttrib4f(index: GLuint, x: GLfloat, y: GLfloat, z: GLfloat, w: GLfloat): void;

  /**
   * The `WebGLRenderingContext.vertexAttrib[1234]f[v]()` methods of the WebGL API specify constant values for generic vertex attributes.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/vertexAttrib)
   */
  vertexAttrib4fv(index: GLuint, values: Float32List): void;

  /**
   * The `WebGLRenderingContext.vertexAttribPointer()` method of the WebGL API binds the buffer currently bound to `gl.ARRAY_BUFFER` to a generic vertex attribute of the current vertex buffer object and specifies its layout.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/vertexAttribPointer)
   */
  vertexAttribPointer(index: GLuint, size: GLint, type: GLenum, normalized: GLboolean, stride: GLsizei, offset: GLintptr): void;

  /**
   * The `WebGLRenderingContext.viewport()` method of the WebGL API sets the viewport, which specifies the affine transformation of x and y from normalized device coordinates to window coordinates.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/viewport)
   */
  viewport(x: GLint, y: GLint, width: GLsizei, height: GLsizei): void;

  /**
   * Passed to `clear` to clear the current depth buffer.
   */
  DEPTH_BUFFER_BIT: 0x00000100;

  /**
   * Passed to `clear` to clear the current stencil buffer.
   */
  STENCIL_BUFFER_BIT: 0x00000400;

  /**
   * Passed to `clear` to clear the current color buffer.
   */
  COLOR_BUFFER_BIT: 0x00004000;

  /**
   * Passed to `drawElements` or `drawArrays` to draw single points.
   */
  POINTS: 0x0000;

  /**
   * Passed to `drawElements` or `drawArrays` to draw lines. Each vertex connects to the one after it.
   */
  LINES: 0x0001;

  /**
   * Passed to `drawElements` or `drawArrays` to draw lines. Each set of two vertices is treated as a separate line segment.
   */
  LINE_LOOP: 0x0002;

  /**
   * Passed to `drawElements` or `drawArrays` to draw a connected group of line segments from the first vertex to the last.
   */
  LINE_STRIP: 0x0003;

  /**
   * Passed to `drawElements` or `drawArrays` to draw triangles. Each set of three vertices creates a separate triangle.
   */
  TRIANGLES: 0x0004;

  /**
   * Passed to `drawElements` or `drawArrays` to draw a connected group of triangles.
   */
  TRIANGLE_STRIP: 0x0005;

  /**
   * Passed to `drawElements` or `drawArrays` to draw a connected group of triangles. Each vertex connects to the previous and the first vertex in the fan.
   */
  TRIANGLE_FAN: 0x0006;

  /**
   * Constant blend factor. Zero discards the component contribution and one preserves it in the blend equation.
   */
  ZERO: 0;

  /**
   * Constant blend factor. Zero discards the component contribution and one preserves it in the blend equation.
   */
  ONE: 1;

  /**
   * Passed to `blendFunc` or `blendFuncSeparate` to multiply a component by the source element's color.
   */
  SRC_COLOR: 0x0300;

  /**
   * Passed to `blendFunc` or `blendFuncSeparate` to multiply a component by one minus the source element's color.
   */
  ONE_MINUS_SRC_COLOR: 0x0301;

  /**
   * Passed to `blendFunc` or `blendFuncSeparate` to multiply a component by the source's alpha.
   */
  SRC_ALPHA: 0x0302;

  /**
   * Passed to `blendFunc` or `blendFuncSeparate` to multiply a component by one minus the source's alpha.
   */
  ONE_MINUS_SRC_ALPHA: 0x0303;

  /**
   * Passed to `blendFunc` or `blendFuncSeparate` to multiply a component by the destination's alpha.
   */
  DST_ALPHA: 0x0304;

  /**
   * Passed to `blendFunc` or `blendFuncSeparate` to multiply a component by one minus the destination's alpha.
   */
  ONE_MINUS_DST_ALPHA: 0x0305;

  /**
   * Passed to `blendFunc` or `blendFuncSeparate` to multiply a component by the destination's color.
   */
  DST_COLOR: 0x0306;

  /**
   * Passed to `blendFunc` or `blendFuncSeparate` to multiply a component by one minus the destination's color.
   */
  ONE_MINUS_DST_COLOR: 0x0307;

  /**
   * Passed to `blendFunc` or `blendFuncSeparate` to multiply a component by the minimum of source's alpha or one minus the destination's alpha.
   */
  SRC_ALPHA_SATURATE: 0x0308;

  /**
   * Passed to `blendEquation` or `blendEquationSeparate` to set an addition blend function.
   */
  FUNC_ADD: 0x8006;

  /**
   * Query with `gl.getParameter(gl.BLEND_EQUATION)`. Passed to `getParameter` to get the current RGB blend function.
   */
  BLEND_EQUATION: 0x8009;

  /**
   * Query with `gl.getParameter(gl.BLEND_EQUATION_RGB)`. Passed to `getParameter` to get the current RGB blend function. Same as `BLEND_EQUATION`
   */
  BLEND_EQUATION_RGB: 0x8009;

  /**
   * Query with `gl.getParameter(gl.BLEND_EQUATION_ALPHA)`. Passed to `getParameter` to get the current alpha blend function.
   */
  BLEND_EQUATION_ALPHA: 0x883D;

  /**
   * Passed to `blendEquation` or `blendEquationSeparate` to specify a subtraction blend function (source - destination).
   */
  FUNC_SUBTRACT: 0x800A;

  /**
   * Passed to `blendEquation` or `blendEquationSeparate` to specify a reverse subtraction blend function (destination - source).
   */
  FUNC_REVERSE_SUBTRACT: 0x800B;

  /**
   * Query with `gl.getParameter(gl.BLEND_DST_RGB)`. Passed to `getParameter` to get the current destination RGB blend function.
   */
  BLEND_DST_RGB: 0x80C8;

  /**
   * Query with `gl.getParameter(gl.BLEND_SRC_RGB)`. Passed to `getParameter` to get the current source RGB blend function.
   */
  BLEND_SRC_RGB: 0x80C9;

  /**
   * Query with `gl.getParameter(gl.BLEND_DST_ALPHA)`. Passed to `getParameter` to get the current destination alpha blend function.
   */
  BLEND_DST_ALPHA: 0x80CA;

  /**
   * Query with `gl.getParameter(gl.BLEND_SRC_ALPHA)`. Passed to `getParameter` to get the current source alpha blend function.
   */
  BLEND_SRC_ALPHA: 0x80CB;

  /**
   * Passed to `blendFunc` or `blendFuncSeparate` to specify a constant color blend function.
   */
  CONSTANT_COLOR: 0x8001;

  /**
   * Passed to `blendFunc` or `blendFuncSeparate` to specify one minus a constant color blend function.
   */
  ONE_MINUS_CONSTANT_COLOR: 0x8002;

  /**
   * Passed to `blendFunc` or `blendFuncSeparate` to specify a constant alpha blend function.
   */
  CONSTANT_ALPHA: 0x8003;

  /**
   * Passed to `blendFunc` or `blendFuncSeparate` to specify one minus a constant alpha blend function.
   */
  ONE_MINUS_CONSTANT_ALPHA: 0x8004;

  /**
   * Query with `gl.getParameter(gl.BLEND_COLOR)`. Passed to `getParameter` to return the current blend color.
   */
  BLEND_COLOR: 0x8005;

  /**
   * Passed to `bindBuffer` or `bufferData` to specify the type of buffer being used.
   */
  ARRAY_BUFFER: 0x8892;

  /**
   * Passed to `bindBuffer` or `bufferData` to specify the type of buffer being used.
   */
  ELEMENT_ARRAY_BUFFER: 0x8893;

  /**
   * Query with `gl.getParameter(gl.ARRAY_BUFFER_BINDING)`. Passed to `getParameter` to get the array buffer binding.
   */
  ARRAY_BUFFER_BINDING: 0x8894;

  /**
   * Query with `gl.getParameter(gl.ELEMENT_ARRAY_BUFFER_BINDING)`. Passed to `getParameter` to get the current element array buffer.
   */
  ELEMENT_ARRAY_BUFFER_BINDING: 0x8895;

  /**
   * Passed to `bufferData` as a hint about whether the contents of the buffer are likely to not be used often.
   */
  STREAM_DRAW: 0x88E0;

  /**
   * Passed to `bufferData` as a hint about whether the contents of the buffer are likely to be used often and not change often.
   */
  STATIC_DRAW: 0x88E4;

  /**
   * Passed to `bufferData` as a hint about whether the contents of the buffer are likely to be used often and change often.
   */
  DYNAMIC_DRAW: 0x88E8;

  /**
   * Passed to `getBufferParameter` to get a buffer's size.
   */
  BUFFER_SIZE: 0x8764;

  /**
   * Passed to `getBufferParameter` to get the hint for the buffer passed in when it was created.
   */
  BUFFER_USAGE: 0x8765;

  /**
   * Passed to `getVertexAttrib` to read back the current vertex attribute.
   */
  CURRENT_VERTEX_ATTRIB: 0x8626;

  /**
   * Passed to `cullFace` to specify that only front faces should be culled.
   */
  FRONT: 0x0404;

  /**
   * Passed to `cullFace` to specify that only back faces should be culled.
   */
  BACK: 0x0405;

  /**
   * Passed to `cullFace` to specify that front and back faces should be culled.
   */
  FRONT_AND_BACK: 0x0408;

  /**
   * Passed to `enable`/`disable` to turn on/off culling. Can also be used with `getParameter` to find the current culling method.
   */
  CULL_FACE: 0x0B44;

  /**
   * Passed to `enable`/`disable` to turn on/off blending. Can also be used with `getParameter` to find the current blending method.
   */
  BLEND: 0x0BE2;

  /**
   * Passed to `enable`/`disable` to turn on/off dithering. Can also be used with `getParameter` to find the current dithering method.
   */
  DITHER: 0x0BD0;

  /**
   * Passed to `enable`/`disable` to turn on/off the stencil test. Can also be used with `getParameter` to query the stencil test.
   */
  STENCIL_TEST: 0x0B90;

  /**
   * Passed to `enable`/`disable` to turn on/off the depth test. Can also be used with `getParameter` to query the depth test.
   */
  DEPTH_TEST: 0x0B71;

  /**
   * Passed to `enable`/`disable` to turn on/off the scissor test. Can also be used with `getParameter` to query the scissor test.
   */
  SCISSOR_TEST: 0x0C11;

  /**
   * Passed to `enable`/`disable` to turn on/off the polygon offset. Useful for rendering hidden-line images, decals, and solids with highlighted edges. Can also be used with `getParameter` to query the scissor test.
   */
  POLYGON_OFFSET_FILL: 0x8037;

  /**
   * Passed to `enable`/`disable` to turn on/off the alpha to coverage. Used in multi-sampling alpha channels.
   */
  SAMPLE_ALPHA_TO_COVERAGE: 0x809E;

  /**
   * Passed to `enable`/`disable` to turn on/off the sample coverage. Used in multi-sampling.
   */
  SAMPLE_COVERAGE: 0x80A0;

  /**
   * The context has no pending error. Compare the return value of `gl.getError()` with `gl.NO_ERROR`.
   */
  NO_ERROR: 0;

  /**
   * Returned from `getError`.
   */
  INVALID_ENUM: 0x0500;

  /**
   * Returned from `getError`.
   */
  INVALID_VALUE: 0x0501;

  /**
   * Returned from `getError`.
   */
  INVALID_OPERATION: 0x0502;

  /**
   * Returned from `getError`.
   */
  OUT_OF_MEMORY: 0x0505;

  /**
   * Passed to `frontFace` to specify the front face of a polygon is drawn in the clockwise direction
   */
  CW: 0x0900;

  /**
   * Passed to `frontFace` to specify the front face of a polygon is drawn in the counter clockwise direction
   */
  CCW: 0x0901;

  /**
   * Query with `gl.getParameter(gl.LINE_WIDTH)`. Passed to `getParameter` to get the current `lineWidth` (set by the `lineWidth` method).
   */
  LINE_WIDTH: 0x0B21;

  /**
   * Query with `gl.getParameter(gl.ALIASED_POINT_SIZE_RANGE)`. Passed to `getParameter` to get the current size of a point drawn with `gl.POINTS`
   */
  ALIASED_POINT_SIZE_RANGE: 0x846D;

  /**
   * Query with `gl.getParameter(gl.ALIASED_LINE_WIDTH_RANGE)`. Passed to `getParameter` to get the range of available widths for a line. The `getParameter` method then returns an array with two elements: the first element is the minimum width value and the second element is the maximum width value.
   */
  ALIASED_LINE_WIDTH_RANGE: 0x846E;

  /**
   * Query with `gl.getParameter(gl.CULL_FACE_MODE)`. Passed to `getParameter` to get the current value of `cullFace`. Should return `FRONT`, `BACK`, or `FRONT_AND_BACK`
   */
  CULL_FACE_MODE: 0x0B45;

  /**
   * Query with `gl.getParameter(gl.FRONT_FACE)`. Passed to `getParameter` to determine the current value of `frontFace`. Should return `CW` or `CCW`.
   */
  FRONT_FACE: 0x0B46;

  /**
   * Query with `gl.getParameter(gl.DEPTH_RANGE)`. Passed to `getParameter` to return a length-2 array of floats giving the current depth range.
   */
  DEPTH_RANGE: 0x0B70;

  /**
   * Query with `gl.getParameter(gl.DEPTH_WRITEMASK)`. Passed to `getParameter` to determine if the depth write mask is enabled.
   */
  DEPTH_WRITEMASK: 0x0B72;

  /**
   * Query with `gl.getParameter(gl.DEPTH_CLEAR_VALUE)`. Passed to `getParameter` to determine the current depth clear value.
   */
  DEPTH_CLEAR_VALUE: 0x0B73;

  /**
   * Query with `gl.getParameter(gl.DEPTH_FUNC)`. Passed to `getParameter` to get the current depth function. Returns `NEVER`, `ALWAYS`, `LESS`, `EQUAL`, `LEQUAL`, `GREATER`, `GEQUAL`, or `NOTEQUAL`.
   */
  DEPTH_FUNC: 0x0B74;

  /**
   * Query with `gl.getParameter(gl.STENCIL_CLEAR_VALUE)`. Passed to `getParameter` to get the value the stencil will be cleared to.
   */
  STENCIL_CLEAR_VALUE: 0x0B91;

  /**
   * Query with `gl.getParameter(gl.STENCIL_FUNC)`. Passed to `getParameter` to get the current stencil function. Returns `NEVER`, `ALWAYS`, `LESS`, `EQUAL`, `LEQUAL`, `GREATER`, `GEQUAL`, or `NOTEQUAL`.
   */
  STENCIL_FUNC: 0x0B92;

  /**
   * Query with `gl.getParameter(gl.STENCIL_FAIL)`. Passed to `getParameter` to get the current stencil fail function. Should return `KEEP`, `REPLACE`, `INCR`, `DECR`, `INVERT`, `INCR_WRAP`, or `DECR_WRAP`.
   */
  STENCIL_FAIL: 0x0B94;

  /**
   * Query with `gl.getParameter(gl.STENCIL_PASS_DEPTH_FAIL)`. Passed to `getParameter` to get the current stencil fail function should the depth buffer test fail. Should return `KEEP`, `REPLACE`, `INCR`, `DECR`, `INVERT`, `INCR_WRAP`, or `DECR_WRAP`.
   */
  STENCIL_PASS_DEPTH_FAIL: 0x0B95;

  /**
   * Query with `gl.getParameter(gl.STENCIL_PASS_DEPTH_PASS)`. Passed to `getParameter` to get the current stencil fail function should the depth buffer test pass. Should return `KEEP`, `REPLACE`, `INCR`, `DECR`, `INVERT`, `INCR_WRAP`, or `DECR_WRAP`.
   */
  STENCIL_PASS_DEPTH_PASS: 0x0B96;

  /**
   * Query with `gl.getParameter(gl.STENCIL_REF)`. Passed to `getParameter` to get the reference value used for stencil tests.
   */
  STENCIL_REF: 0x0B97;

  /**
   * Query with `gl.getParameter(gl.STENCIL_VALUE_MASK)`.
   */
  STENCIL_VALUE_MASK: 0x0B93;

  /**
   * Query with `gl.getParameter(gl.STENCIL_WRITEMASK)`.
   */
  STENCIL_WRITEMASK: 0x0B98;

  /**
   * Query with `gl.getParameter(gl.STENCIL_BACK_FUNC)`.
   */
  STENCIL_BACK_FUNC: 0x8800;

  /**
   * Query with `gl.getParameter(gl.STENCIL_BACK_FAIL)`.
   */
  STENCIL_BACK_FAIL: 0x8801;

  /**
   * Query with `gl.getParameter(gl.STENCIL_BACK_PASS_DEPTH_FAIL)`.
   */
  STENCIL_BACK_PASS_DEPTH_FAIL: 0x8802;

  /**
   * Query with `gl.getParameter(gl.STENCIL_BACK_PASS_DEPTH_PASS)`.
   */
  STENCIL_BACK_PASS_DEPTH_PASS: 0x8803;

  /**
   * Query with `gl.getParameter(gl.STENCIL_BACK_REF)`.
   */
  STENCIL_BACK_REF: 0x8CA3;

  /**
   * Query with `gl.getParameter(gl.STENCIL_BACK_VALUE_MASK)`.
   */
  STENCIL_BACK_VALUE_MASK: 0x8CA4;

  /**
   * Query with `gl.getParameter(gl.STENCIL_BACK_WRITEMASK)`.
   */
  STENCIL_BACK_WRITEMASK: 0x8CA5;

  /**
   * Query with `gl.getParameter(gl.VIEWPORT)`. Returns an `Int32Array` with four elements for the current viewport dimensions.
   */
  VIEWPORT: 0x0BA2;

  /**
   * Query with `gl.getParameter(gl.SCISSOR_BOX)`. Returns an `Int32Array` with four elements for the current scissor box dimensions.
   */
  SCISSOR_BOX: 0x0C10;

  /**
   * Query with `gl.getParameter(gl.COLOR_CLEAR_VALUE)`.
   */
  COLOR_CLEAR_VALUE: 0x0C22;

  /**
   * Query with `gl.getParameter(gl.COLOR_WRITEMASK)`.
   */
  COLOR_WRITEMASK: 0x0C23;

  /**
   * Query with `gl.getParameter(gl.UNPACK_ALIGNMENT)`.
   */
  UNPACK_ALIGNMENT: 0x0CF5;

  /**
   * Query with `gl.getParameter(gl.PACK_ALIGNMENT)`.
   */
  PACK_ALIGNMENT: 0x0D05;

  /**
   * Query with `gl.getParameter(gl.MAX_TEXTURE_SIZE)`.
   */
  MAX_TEXTURE_SIZE: 0x0D33;

  /**
   * Query with `gl.getParameter(gl.MAX_VIEWPORT_DIMS)`.
   */
  MAX_VIEWPORT_DIMS: 0x0D3A;

  /**
   * Query with `gl.getParameter(gl.SUBPIXEL_BITS)`.
   */
  SUBPIXEL_BITS: 0x0D50;

  /**
   * Query with `gl.getParameter(gl.RED_BITS)`.
   */
  RED_BITS: 0x0D52;

  /**
   * Query with `gl.getParameter(gl.GREEN_BITS)`.
   */
  GREEN_BITS: 0x0D53;

  /**
   * Query with `gl.getParameter(gl.BLUE_BITS)`.
   */
  BLUE_BITS: 0x0D54;

  /**
   * Query with `gl.getParameter(gl.ALPHA_BITS)`.
   */
  ALPHA_BITS: 0x0D55;

  /**
   * Query with `gl.getParameter(gl.DEPTH_BITS)`.
   */
  DEPTH_BITS: 0x0D56;

  /**
   * Query with `gl.getParameter(gl.STENCIL_BITS)`.
   */
  STENCIL_BITS: 0x0D57;

  /**
   * Query with `gl.getParameter(gl.POLYGON_OFFSET_UNITS)`.
   */
  POLYGON_OFFSET_UNITS: 0x2A00;

  /**
   * Query with `gl.getParameter(gl.POLYGON_OFFSET_FACTOR)`.
   */
  POLYGON_OFFSET_FACTOR: 0x8038;

  /**
   * Query with `gl.getParameter(gl.TEXTURE_BINDING_2D)`.
   */
  TEXTURE_BINDING_2D: 0x8069;

  /**
   * Query with `gl.getParameter(gl.SAMPLE_BUFFERS)`.
   */
  SAMPLE_BUFFERS: 0x80A8;

  /**
   * Query with `gl.getParameter(gl.SAMPLES)`.
   */
  SAMPLES: 0x80A9;

  /**
   * Query with `gl.getParameter(gl.SAMPLE_COVERAGE_VALUE)`.
   */
  SAMPLE_COVERAGE_VALUE: 0x80AA;

  /**
   * Query with `gl.getParameter(gl.SAMPLE_COVERAGE_INVERT)`.
   */
  SAMPLE_COVERAGE_INVERT: 0x80AB;

  /**
   * Query with `gl.getParameter(gl.COMPRESSED_TEXTURE_FORMATS)`.
   */
  COMPRESSED_TEXTURE_FORMATS: 0x86A3;

  /**
   * There is no preference for this behavior.
   */
  DONT_CARE: 0x1100;

  /**
   * The most efficient behavior should be used.
   */
  FASTEST: 0x1101;

  /**
   * The most correct or the highest quality option should be used.
   */
  NICEST: 0x1102;

  /**
   * Hint for the quality of filtering when generating mipmap images with `WebGLRenderingContext.generateMipmap()`.
   */
  GENERATE_MIPMAP_HINT: 0x8192;

  /**
   * Select byte in WebGL operations for data types.
   */
  BYTE: 0x1400;

  /**
   * Interpret each component as an unsigned eight-bit value. Use a `Uint8Array` for typed pixel data.
   */
  UNSIGNED_BYTE: 0x1401;

  /**
   * Select short in WebGL operations for data types.
   */
  SHORT: 0x1402;

  /**
   * Select unsigned short in WebGL operations for data types.
   */
  UNSIGNED_SHORT: 0x1403;

  /**
   * Select int in WebGL operations for data types.
   */
  INT: 0x1404;

  /**
   * Select unsigned int in WebGL operations for data types.
   */
  UNSIGNED_INT: 0x1405;

  /**
   * Select float in WebGL operations for data types.
   */
  FLOAT: 0x1406;

  /**
   * Select depth component in WebGL operations for pixel formats.
   */
  DEPTH_COMPONENT: 0x1902;

  /**
   * Select alpha in WebGL operations for pixel formats.
   */
  ALPHA: 0x1906;

  /**
   * Select RGB in WebGL operations for pixel formats.
   */
  RGB: 0x1907;

  /**
   * Four color channels in red, green, blue, alpha order. Use with matching texture data and component type.
   */
  RGBA: 0x1908;

  /**
   * Select luminance in WebGL operations for pixel formats.
   */
  LUMINANCE: 0x1909;

  /**
   * Select luminance alpha in WebGL operations for pixel formats.
   */
  LUMINANCE_ALPHA: 0x190A;

  /**
   * Select unsigned short 4 4 4 4 in WebGL operations for pixel types.
   */
  UNSIGNED_SHORT_4_4_4_4: 0x8033;

  /**
   * Select unsigned short 5 5 5 1 in WebGL operations for pixel types.
   */
  UNSIGNED_SHORT_5_5_5_1: 0x8034;

  /**
   * Select unsigned short 5 6 5 in WebGL operations for pixel types.
   */
  UNSIGNED_SHORT_5_6_5: 0x8363;

  /**
   * Passed to `createShader` to define a fragment shader.
   */
  FRAGMENT_SHADER: 0x8B30;

  /**
   * Passed to `createShader` to define a vertex shader
   */
  VERTEX_SHADER: 0x8B31;

  /**
   * The maximum number of entries possible in the vertex attribute list.
   */
  MAX_VERTEX_ATTRIBS: 0x8869;

  /**
   * Constants passed to `WebGLRenderingContext.createShader()` or `WebGLRenderingContext.getShaderParameter()`
   */
  MAX_VERTEX_UNIFORM_VECTORS: 0x8DFB;

  /**
   * Constants passed to `WebGLRenderingContext.createShader()` or `WebGLRenderingContext.getShaderParameter()`
   */
  MAX_VARYING_VECTORS: 0x8DFC;

  /**
   * Constants passed to `WebGLRenderingContext.createShader()` or `WebGLRenderingContext.getShaderParameter()`
   */
  MAX_COMBINED_TEXTURE_IMAGE_UNITS: 0x8B4D;

  /**
   * Constants passed to `WebGLRenderingContext.createShader()` or `WebGLRenderingContext.getShaderParameter()`
   */
  MAX_VERTEX_TEXTURE_IMAGE_UNITS: 0x8B4C;

  /**
   * Implementation-dependent number of maximum texture units. At least 8.
   */
  MAX_TEXTURE_IMAGE_UNITS: 0x8872;

  /**
   * Constants passed to `WebGLRenderingContext.createShader()` or `WebGLRenderingContext.getShaderParameter()`
   */
  MAX_FRAGMENT_UNIFORM_VECTORS: 0x8DFD;

  /**
   * Constants passed to `WebGLRenderingContext.createShader()` or `WebGLRenderingContext.getShaderParameter()`
   */
  SHADER_TYPE: 0x8B4F;

  /**
   * Passed to `getShaderParameter` to determine if a shader was deleted via `deleteShader`. Returns true if it was, false otherwise.
   */
  DELETE_STATUS: 0x8B80;

  /**
   * Passed to `getProgramParameter` after calling `linkProgram` to determine if a program was linked correctly. Returns false if there were errors. Use `getProgramInfoLog` to find the exact error.
   */
  LINK_STATUS: 0x8B82;

  /**
   * Passed to `getProgramParameter` after calling `validateProgram` to determine if it is valid. Returns false if errors were found.
   */
  VALIDATE_STATUS: 0x8B83;

  /**
   * Passed to `getProgramParameter` after calling `attachShader` to determine if the shader was attached correctly. Returns false if errors occurred.
   */
  ATTACHED_SHADERS: 0x8B85;

  /**
   * Passed to `getProgramParameter` to get the number of uniforms active in a program.
   */
  ACTIVE_UNIFORMS: 0x8B86;

  /**
   * Passed to `getProgramParameter` to get the number of attributes active in a program.
   */
  ACTIVE_ATTRIBUTES: 0x8B89;

  /**
   * Constants passed to `WebGLRenderingContext.createShader()` or `WebGLRenderingContext.getShaderParameter()`
   */
  SHADING_LANGUAGE_VERSION: 0x8B8C;

  /**
   * Constants passed to `WebGLRenderingContext.createShader()` or `WebGLRenderingContext.getShaderParameter()`
   */
  CURRENT_PROGRAM: 0x8B8D;

  /**
   * Passed to `depthFunction` or `stencilFunction` to specify depth or stencil tests will never pass, i.e., nothing will be drawn.
   */
  NEVER: 0x0200;

  /**
   * Passed to `depthFunction` or `stencilFunction` to specify depth or stencil tests will pass if the new depth value is less than the stored value.
   */
  LESS: 0x0201;

  /**
   * Passed to `depthFunction` or `stencilFunction` to specify depth or stencil tests will pass if the new depth value is equals to the stored value.
   */
  EQUAL: 0x0202;

  /**
   * Passed to `depthFunction` or `stencilFunction` to specify depth or stencil tests will pass if the new depth value is less than or equal to the stored value.
   */
  LEQUAL: 0x0203;

  /**
   * Passed to `depthFunction` or `stencilFunction` to specify depth or stencil tests will pass if the new depth value is greater than the stored value.
   */
  GREATER: 0x0204;

  /**
   * Passed to `depthFunction` or `stencilFunction` to specify depth or stencil tests will pass if the new depth value is not equal to the stored value.
   */
  NOTEQUAL: 0x0205;

  /**
   * Passed to `depthFunction` or `stencilFunction` to specify depth or stencil tests will pass if the new depth value is greater than or equal to the stored value.
   */
  GEQUAL: 0x0206;

  /**
   * Passed to `depthFunction` or `stencilFunction` to specify depth or stencil tests will always pass, i.e., pixels will be drawn in the order they are drawn.
   */
  ALWAYS: 0x0207;

  /**
   * Constants passed to `WebGLRenderingContext.stencilOp()`.
   */
  KEEP: 0x1E00;

  /**
   * Constants passed to `WebGLRenderingContext.stencilOp()`.
   */
  REPLACE: 0x1E01;

  /**
   * Constants passed to `WebGLRenderingContext.stencilOp()`.
   */
  INCR: 0x1E02;

  /**
   * Constants passed to `WebGLRenderingContext.stencilOp()`.
   */
  DECR: 0x1E03;

  /**
   * Constants passed to `WebGLRenderingContext.stencilOp()`.
   */
  INVERT: 0x150A;

  /**
   * Constants passed to `WebGLRenderingContext.stencilOp()`.
   */
  INCR_WRAP: 0x8507;

  /**
   * Constants passed to `WebGLRenderingContext.stencilOp()`.
   */
  DECR_WRAP: 0x8508;

  /**
   * Query with `gl.getParameter(gl.VENDOR)`.
   */
  VENDOR: 0x1F00;

  /**
   * Query with `gl.getParameter(gl.RENDERER)`.
   */
  RENDERER: 0x1F01;

  /**
   * Query with `gl.getParameter(gl.VERSION)`.
   */
  VERSION: 0x1F02;

  /**
   * Constants passed to `WebGLRenderingContext.texParameteri()`, `WebGLRenderingContext.texParameterf()`, `WebGLRenderingContext.bindTexture()`, `WebGLRenderingContext.texImage2D()`, and others.
   */
  NEAREST: 0x2600;

  /**
   * Constants passed to `WebGLRenderingContext.texParameteri()`, `WebGLRenderingContext.texParameterf()`, `WebGLRenderingContext.bindTexture()`, `WebGLRenderingContext.texImage2D()`, and others.
   */
  LINEAR: 0x2601;

  /**
   * Constants passed to `WebGLRenderingContext.texParameteri()`, `WebGLRenderingContext.texParameterf()`, `WebGLRenderingContext.bindTexture()`, `WebGLRenderingContext.texImage2D()`, and others.
   */
  NEAREST_MIPMAP_NEAREST: 0x2700;

  /**
   * Constants passed to `WebGLRenderingContext.texParameteri()`, `WebGLRenderingContext.texParameterf()`, `WebGLRenderingContext.bindTexture()`, `WebGLRenderingContext.texImage2D()`, and others.
   */
  LINEAR_MIPMAP_NEAREST: 0x2701;

  /**
   * Constants passed to `WebGLRenderingContext.texParameteri()`, `WebGLRenderingContext.texParameterf()`, `WebGLRenderingContext.bindTexture()`, `WebGLRenderingContext.texImage2D()`, and others.
   */
  NEAREST_MIPMAP_LINEAR: 0x2702;

  /**
   * Constants passed to `WebGLRenderingContext.texParameteri()`, `WebGLRenderingContext.texParameterf()`, `WebGLRenderingContext.bindTexture()`, `WebGLRenderingContext.texImage2D()`, and others.
   */
  LINEAR_MIPMAP_LINEAR: 0x2703;

  /**
   * Constants passed to `WebGLRenderingContext.texParameteri()`, `WebGLRenderingContext.texParameterf()`, `WebGLRenderingContext.bindTexture()`, `WebGLRenderingContext.texImage2D()`, and others.
   */
  TEXTURE_MAG_FILTER: 0x2800;

  /**
   * Constants passed to `WebGLRenderingContext.texParameteri()`, `WebGLRenderingContext.texParameterf()`, `WebGLRenderingContext.bindTexture()`, `WebGLRenderingContext.texImage2D()`, and others.
   */
  TEXTURE_MIN_FILTER: 0x2801;

  /**
   * Constants passed to `WebGLRenderingContext.texParameteri()`, `WebGLRenderingContext.texParameterf()`, `WebGLRenderingContext.bindTexture()`, `WebGLRenderingContext.texImage2D()`, and others.
   */
  TEXTURE_WRAP_S: 0x2802;

  /**
   * Constants passed to `WebGLRenderingContext.texParameteri()`, `WebGLRenderingContext.texParameterf()`, `WebGLRenderingContext.bindTexture()`, `WebGLRenderingContext.texImage2D()`, and others.
   */
  TEXTURE_WRAP_T: 0x2803;

  /**
   * Select a two-dimensional texture when binding or uploading image data.
   */
  TEXTURE_2D: 0x0DE1;

  /**
   * Constants passed to `WebGLRenderingContext.texParameteri()`, `WebGLRenderingContext.texParameterf()`, `WebGLRenderingContext.bindTexture()`, `WebGLRenderingContext.texImage2D()`, and others.
   */
  TEXTURE: 0x1702;

  /**
   * Constants passed to `WebGLRenderingContext.texParameteri()`, `WebGLRenderingContext.texParameterf()`, `WebGLRenderingContext.bindTexture()`, `WebGLRenderingContext.texImage2D()`, and others.
   */
  TEXTURE_CUBE_MAP: 0x8513;

  /**
   * Constants passed to `WebGLRenderingContext.texParameteri()`, `WebGLRenderingContext.texParameterf()`, `WebGLRenderingContext.bindTexture()`, `WebGLRenderingContext.texImage2D()`, and others.
   */
  TEXTURE_BINDING_CUBE_MAP: 0x8514;

  /**
   * Constants passed to `WebGLRenderingContext.texParameteri()`, `WebGLRenderingContext.texParameterf()`, `WebGLRenderingContext.bindTexture()`, `WebGLRenderingContext.texImage2D()`, and others.
   */
  TEXTURE_CUBE_MAP_POSITIVE_X: 0x8515;

  /**
   * Constants passed to `WebGLRenderingContext.texParameteri()`, `WebGLRenderingContext.texParameterf()`, `WebGLRenderingContext.bindTexture()`, `WebGLRenderingContext.texImage2D()`, and others.
   */
  TEXTURE_CUBE_MAP_NEGATIVE_X: 0x8516;

  /**
   * Constants passed to `WebGLRenderingContext.texParameteri()`, `WebGLRenderingContext.texParameterf()`, `WebGLRenderingContext.bindTexture()`, `WebGLRenderingContext.texImage2D()`, and others.
   */
  TEXTURE_CUBE_MAP_POSITIVE_Y: 0x8517;

  /**
   * Constants passed to `WebGLRenderingContext.texParameteri()`, `WebGLRenderingContext.texParameterf()`, `WebGLRenderingContext.bindTexture()`, `WebGLRenderingContext.texImage2D()`, and others.
   */
  TEXTURE_CUBE_MAP_NEGATIVE_Y: 0x8518;

  /**
   * Constants passed to `WebGLRenderingContext.texParameteri()`, `WebGLRenderingContext.texParameterf()`, `WebGLRenderingContext.bindTexture()`, `WebGLRenderingContext.texImage2D()`, and others.
   */
  TEXTURE_CUBE_MAP_POSITIVE_Z: 0x8519;

  /**
   * Constants passed to `WebGLRenderingContext.texParameteri()`, `WebGLRenderingContext.texParameterf()`, `WebGLRenderingContext.bindTexture()`, `WebGLRenderingContext.texImage2D()`, and others.
   */
  TEXTURE_CUBE_MAP_NEGATIVE_Z: 0x851A;

  /**
   * Constants passed to `WebGLRenderingContext.texParameteri()`, `WebGLRenderingContext.texParameterf()`, `WebGLRenderingContext.bindTexture()`, `WebGLRenderingContext.texImage2D()`, and others.
   */
  MAX_CUBE_MAP_TEXTURE_SIZE: 0x851C;

  /**
   * Texture unit 0. Call `gl.activeTexture(gl.TEXTURE0)` to direct subsequent texture operations to this unit. Check `MAX_COMBINED_TEXTURE_IMAGE_UNITS` first.
   */
  TEXTURE0: 0x84C0;

  /**
   * Texture unit 1. Call `gl.activeTexture(gl.TEXTURE1)` to direct subsequent texture operations to this unit. Check `MAX_COMBINED_TEXTURE_IMAGE_UNITS` first.
   */
  TEXTURE1: 0x84C1;

  /**
   * Texture unit 2. Call `gl.activeTexture(gl.TEXTURE2)` to direct subsequent texture operations to this unit. Check `MAX_COMBINED_TEXTURE_IMAGE_UNITS` first.
   */
  TEXTURE2: 0x84C2;

  /**
   * Texture unit 3. Call `gl.activeTexture(gl.TEXTURE3)` to direct subsequent texture operations to this unit. Check `MAX_COMBINED_TEXTURE_IMAGE_UNITS` first.
   */
  TEXTURE3: 0x84C3;

  /**
   * Texture unit 4. Call `gl.activeTexture(gl.TEXTURE4)` to direct subsequent texture operations to this unit. Check `MAX_COMBINED_TEXTURE_IMAGE_UNITS` first.
   */
  TEXTURE4: 0x84C4;

  /**
   * Texture unit 5. Call `gl.activeTexture(gl.TEXTURE5)` to direct subsequent texture operations to this unit. Check `MAX_COMBINED_TEXTURE_IMAGE_UNITS` first.
   */
  TEXTURE5: 0x84C5;

  /**
   * Texture unit 6. Call `gl.activeTexture(gl.TEXTURE6)` to direct subsequent texture operations to this unit. Check `MAX_COMBINED_TEXTURE_IMAGE_UNITS` first.
   */
  TEXTURE6: 0x84C6;

  /**
   * Texture unit 7. Call `gl.activeTexture(gl.TEXTURE7)` to direct subsequent texture operations to this unit. Check `MAX_COMBINED_TEXTURE_IMAGE_UNITS` first.
   */
  TEXTURE7: 0x84C7;

  /**
   * Texture unit 8. Call `gl.activeTexture(gl.TEXTURE8)` to direct subsequent texture operations to this unit. Check `MAX_COMBINED_TEXTURE_IMAGE_UNITS` first.
   */
  TEXTURE8: 0x84C8;

  /**
   * Texture unit 9. Call `gl.activeTexture(gl.TEXTURE9)` to direct subsequent texture operations to this unit. Check `MAX_COMBINED_TEXTURE_IMAGE_UNITS` first.
   */
  TEXTURE9: 0x84C9;

  /**
   * Texture unit 10. Call `gl.activeTexture(gl.TEXTURE10)` to direct subsequent texture operations to this unit. Check `MAX_COMBINED_TEXTURE_IMAGE_UNITS` first.
   */
  TEXTURE10: 0x84CA;

  /**
   * Texture unit 11. Call `gl.activeTexture(gl.TEXTURE11)` to direct subsequent texture operations to this unit. Check `MAX_COMBINED_TEXTURE_IMAGE_UNITS` first.
   */
  TEXTURE11: 0x84CB;

  /**
   * Texture unit 12. Call `gl.activeTexture(gl.TEXTURE12)` to direct subsequent texture operations to this unit. Check `MAX_COMBINED_TEXTURE_IMAGE_UNITS` first.
   */
  TEXTURE12: 0x84CC;

  /**
   * Texture unit 13. Call `gl.activeTexture(gl.TEXTURE13)` to direct subsequent texture operations to this unit. Check `MAX_COMBINED_TEXTURE_IMAGE_UNITS` first.
   */
  TEXTURE13: 0x84CD;

  /**
   * Texture unit 14. Call `gl.activeTexture(gl.TEXTURE14)` to direct subsequent texture operations to this unit. Check `MAX_COMBINED_TEXTURE_IMAGE_UNITS` first.
   */
  TEXTURE14: 0x84CE;

  /**
   * Texture unit 15. Call `gl.activeTexture(gl.TEXTURE15)` to direct subsequent texture operations to this unit. Check `MAX_COMBINED_TEXTURE_IMAGE_UNITS` first.
   */
  TEXTURE15: 0x84CF;

  /**
   * Texture unit 16. Call `gl.activeTexture(gl.TEXTURE16)` to direct subsequent texture operations to this unit. Check `MAX_COMBINED_TEXTURE_IMAGE_UNITS` first.
   */
  TEXTURE16: 0x84D0;

  /**
   * Texture unit 17. Call `gl.activeTexture(gl.TEXTURE17)` to direct subsequent texture operations to this unit. Check `MAX_COMBINED_TEXTURE_IMAGE_UNITS` first.
   */
  TEXTURE17: 0x84D1;

  /**
   * Texture unit 18. Call `gl.activeTexture(gl.TEXTURE18)` to direct subsequent texture operations to this unit. Check `MAX_COMBINED_TEXTURE_IMAGE_UNITS` first.
   */
  TEXTURE18: 0x84D2;

  /**
   * Texture unit 19. Call `gl.activeTexture(gl.TEXTURE19)` to direct subsequent texture operations to this unit. Check `MAX_COMBINED_TEXTURE_IMAGE_UNITS` first.
   */
  TEXTURE19: 0x84D3;

  /**
   * Texture unit 20. Call `gl.activeTexture(gl.TEXTURE20)` to direct subsequent texture operations to this unit. Check `MAX_COMBINED_TEXTURE_IMAGE_UNITS` first.
   */
  TEXTURE20: 0x84D4;

  /**
   * Texture unit 21. Call `gl.activeTexture(gl.TEXTURE21)` to direct subsequent texture operations to this unit. Check `MAX_COMBINED_TEXTURE_IMAGE_UNITS` first.
   */
  TEXTURE21: 0x84D5;

  /**
   * Texture unit 22. Call `gl.activeTexture(gl.TEXTURE22)` to direct subsequent texture operations to this unit. Check `MAX_COMBINED_TEXTURE_IMAGE_UNITS` first.
   */
  TEXTURE22: 0x84D6;

  /**
   * Texture unit 23. Call `gl.activeTexture(gl.TEXTURE23)` to direct subsequent texture operations to this unit. Check `MAX_COMBINED_TEXTURE_IMAGE_UNITS` first.
   */
  TEXTURE23: 0x84D7;

  /**
   * Texture unit 24. Call `gl.activeTexture(gl.TEXTURE24)` to direct subsequent texture operations to this unit. Check `MAX_COMBINED_TEXTURE_IMAGE_UNITS` first.
   */
  TEXTURE24: 0x84D8;

  /**
   * Texture unit 25. Call `gl.activeTexture(gl.TEXTURE25)` to direct subsequent texture operations to this unit. Check `MAX_COMBINED_TEXTURE_IMAGE_UNITS` first.
   */
  TEXTURE25: 0x84D9;

  /**
   * Texture unit 26. Call `gl.activeTexture(gl.TEXTURE26)` to direct subsequent texture operations to this unit. Check `MAX_COMBINED_TEXTURE_IMAGE_UNITS` first.
   */
  TEXTURE26: 0x84DA;

  /**
   * Texture unit 27. Call `gl.activeTexture(gl.TEXTURE27)` to direct subsequent texture operations to this unit. Check `MAX_COMBINED_TEXTURE_IMAGE_UNITS` first.
   */
  TEXTURE27: 0x84DB;

  /**
   * Texture unit 28. Call `gl.activeTexture(gl.TEXTURE28)` to direct subsequent texture operations to this unit. Check `MAX_COMBINED_TEXTURE_IMAGE_UNITS` first.
   */
  TEXTURE28: 0x84DC;

  /**
   * Texture unit 29. Call `gl.activeTexture(gl.TEXTURE29)` to direct subsequent texture operations to this unit. Check `MAX_COMBINED_TEXTURE_IMAGE_UNITS` first.
   */
  TEXTURE29: 0x84DD;

  /**
   * Texture unit 30. Call `gl.activeTexture(gl.TEXTURE30)` to direct subsequent texture operations to this unit. Check `MAX_COMBINED_TEXTURE_IMAGE_UNITS` first.
   */
  TEXTURE30: 0x84DE;

  /**
   * Texture unit 31. Call `gl.activeTexture(gl.TEXTURE31)` to direct subsequent texture operations to this unit. Check `MAX_COMBINED_TEXTURE_IMAGE_UNITS` first.
   */
  TEXTURE31: 0x84DF;

  /**
   * The current active texture unit.
   */
  ACTIVE_TEXTURE: 0x84E0;

  /**
   * Constants passed to `WebGLRenderingContext.texParameteri()`, `WebGLRenderingContext.texParameterf()`, `WebGLRenderingContext.bindTexture()`, `WebGLRenderingContext.texImage2D()`, and others.
   */
  REPEAT: 0x2901;

  /**
   * Constants passed to `WebGLRenderingContext.texParameteri()`, `WebGLRenderingContext.texParameterf()`, `WebGLRenderingContext.bindTexture()`, `WebGLRenderingContext.texImage2D()`, and others.
   */
  CLAMP_TO_EDGE: 0x812F;

  /**
   * Constants passed to `WebGLRenderingContext.texParameteri()`, `WebGLRenderingContext.texParameterf()`, `WebGLRenderingContext.bindTexture()`, `WebGLRenderingContext.texImage2D()`, and others.
   */
  MIRRORED_REPEAT: 0x8370;

  /**
   * Select float vec2 in WebGL operations for uniform types.
   */
  FLOAT_VEC2: 0x8B50;

  /**
   * Select float vec3 in WebGL operations for uniform types.
   */
  FLOAT_VEC3: 0x8B51;

  /**
   * Select float vec4 in WebGL operations for uniform types.
   */
  FLOAT_VEC4: 0x8B52;

  /**
   * Select int vec2 in WebGL operations for uniform types.
   */
  INT_VEC2: 0x8B53;

  /**
   * Select int vec3 in WebGL operations for uniform types.
   */
  INT_VEC3: 0x8B54;

  /**
   * Select int vec4 in WebGL operations for uniform types.
   */
  INT_VEC4: 0x8B55;

  /**
   * Select bool in WebGL operations for uniform types.
   */
  BOOL: 0x8B56;

  /**
   * Select bool vec2 in WebGL operations for uniform types.
   */
  BOOL_VEC2: 0x8B57;

  /**
   * Select bool vec3 in WebGL operations for uniform types.
   */
  BOOL_VEC3: 0x8B58;

  /**
   * Select bool vec4 in WebGL operations for uniform types.
   */
  BOOL_VEC4: 0x8B59;

  /**
   * Select float mat2 in WebGL operations for uniform types.
   */
  FLOAT_MAT2: 0x8B5A;

  /**
   * Select float mat3 in WebGL operations for uniform types.
   */
  FLOAT_MAT3: 0x8B5B;

  /**
   * Select float mat4 in WebGL operations for uniform types.
   */
  FLOAT_MAT4: 0x8B5C;

  /**
   * Select sampler 2 d in WebGL operations for uniform types.
   */
  SAMPLER_2D: 0x8B5E;

  /**
   * Select sampler cube in WebGL operations for uniform types.
   */
  SAMPLER_CUBE: 0x8B60;

  /**
   * Constants passed to `WebGLRenderingContext.getVertexAttrib()`.
   */
  VERTEX_ATTRIB_ARRAY_ENABLED: 0x8622;

  /**
   * Constants passed to `WebGLRenderingContext.getVertexAttrib()`.
   */
  VERTEX_ATTRIB_ARRAY_SIZE: 0x8623;

  /**
   * Constants passed to `WebGLRenderingContext.getVertexAttrib()`.
   */
  VERTEX_ATTRIB_ARRAY_STRIDE: 0x8624;

  /**
   * Constants passed to `WebGLRenderingContext.getVertexAttrib()`.
   */
  VERTEX_ATTRIB_ARRAY_TYPE: 0x8625;

  /**
   * Constants passed to `WebGLRenderingContext.getVertexAttrib()`.
   */
  VERTEX_ATTRIB_ARRAY_NORMALIZED: 0x886A;

  /**
   * Constants passed to `WebGLRenderingContext.getVertexAttrib()`.
   */
  VERTEX_ATTRIB_ARRAY_POINTER: 0x8645;

  /**
   * Constants passed to `WebGLRenderingContext.getVertexAttrib()`.
   */
  VERTEX_ATTRIB_ARRAY_BUFFER_BINDING: 0x889F;

  /**
   * Query with `gl.getParameter(gl.IMPLEMENTATION_COLOR_READ_TYPE)`.
   */
  IMPLEMENTATION_COLOR_READ_TYPE: 0x8B9A;

  /**
   * Query with `gl.getParameter(gl.IMPLEMENTATION_COLOR_READ_FORMAT)`.
   */
  IMPLEMENTATION_COLOR_READ_FORMAT: 0x8B9B;

  /**
   * Passed to `getShaderParameter` to get the status of the compilation. Returns false if the shader was not compiled. You can then query `getShaderInfoLog` to find the exact error
   */
  COMPILE_STATUS: 0x8B81;

  /**
   * Select low float in WebGL operations for shader precision-specified types.
   */
  LOW_FLOAT: 0x8DF0;

  /**
   * Select medium float in WebGL operations for shader precision-specified types.
   */
  MEDIUM_FLOAT: 0x8DF1;

  /**
   * Select high float in WebGL operations for shader precision-specified types.
   */
  HIGH_FLOAT: 0x8DF2;

  /**
   * Select low int in WebGL operations for shader precision-specified types.
   */
  LOW_INT: 0x8DF3;

  /**
   * Select medium int in WebGL operations for shader precision-specified types.
   */
  MEDIUM_INT: 0x8DF4;

  /**
   * Select high int in WebGL operations for shader precision-specified types.
   */
  HIGH_INT: 0x8DF5;

  /**
   * Select framebuffer in WebGL operations for framebuffers and renderbuffers.
   */
  FRAMEBUFFER: 0x8D40;

  /**
   * Select renderbuffer in WebGL operations for framebuffers and renderbuffers.
   */
  RENDERBUFFER: 0x8D41;

  /**
   * Select rgba4 in WebGL operations for framebuffers and renderbuffers.
   */
  RGBA4: 0x8056;

  /**
   * Select rgb5 a1 in WebGL operations for framebuffers and renderbuffers.
   */
  RGB5_A1: 0x8057;

  /**
   * Constants passed to `WebGLRenderingContext.texParameteri()`, `WebGLRenderingContext.texParameterf()`, `WebGLRenderingContext.bindTexture()`, `WebGLRenderingContext.texImage2D()`, and others.
   */
  RGBA8: 0x8058;

  /**
   * Select rgb565 in WebGL operations for framebuffers and renderbuffers.
   */
  RGB565: 0x8D62;

  /**
   * Select depth component16 in WebGL operations for framebuffers and renderbuffers.
   */
  DEPTH_COMPONENT16: 0x81A5;

  /**
   * Select stencil index8 in WebGL operations for framebuffers and renderbuffers.
   */
  STENCIL_INDEX8: 0x8D48;

  /**
   * Select depth stencil in WebGL operations for framebuffers and renderbuffers.
   */
  DEPTH_STENCIL: 0x84F9;

  /**
   * Select renderbuffer width in WebGL operations for framebuffers and renderbuffers.
   */
  RENDERBUFFER_WIDTH: 0x8D42;

  /**
   * Select renderbuffer height in WebGL operations for framebuffers and renderbuffers.
   */
  RENDERBUFFER_HEIGHT: 0x8D43;

  /**
   * Select renderbuffer internal format in WebGL operations for framebuffers and renderbuffers.
   */
  RENDERBUFFER_INTERNAL_FORMAT: 0x8D44;

  /**
   * Select renderbuffer red size in WebGL operations for framebuffers and renderbuffers.
   */
  RENDERBUFFER_RED_SIZE: 0x8D50;

  /**
   * Select renderbuffer green size in WebGL operations for framebuffers and renderbuffers.
   */
  RENDERBUFFER_GREEN_SIZE: 0x8D51;

  /**
   * Select renderbuffer blue size in WebGL operations for framebuffers and renderbuffers.
   */
  RENDERBUFFER_BLUE_SIZE: 0x8D52;

  /**
   * Select renderbuffer alpha size in WebGL operations for framebuffers and renderbuffers.
   */
  RENDERBUFFER_ALPHA_SIZE: 0x8D53;

  /**
   * Select renderbuffer depth size in WebGL operations for framebuffers and renderbuffers.
   */
  RENDERBUFFER_DEPTH_SIZE: 0x8D54;

  /**
   * Select renderbuffer stencil size in WebGL operations for framebuffers and renderbuffers.
   */
  RENDERBUFFER_STENCIL_SIZE: 0x8D55;

  /**
   * Select framebuffer attachment object type in WebGL operations for framebuffers and renderbuffers.
   */
  FRAMEBUFFER_ATTACHMENT_OBJECT_TYPE: 0x8CD0;

  /**
   * Select framebuffer attachment object name in WebGL operations for framebuffers and renderbuffers.
   */
  FRAMEBUFFER_ATTACHMENT_OBJECT_NAME: 0x8CD1;

  /**
   * Select framebuffer attachment texture level in WebGL operations for framebuffers and renderbuffers.
   */
  FRAMEBUFFER_ATTACHMENT_TEXTURE_LEVEL: 0x8CD2;

  /**
   * Select framebuffer attachment texture cube map face in WebGL operations for framebuffers and renderbuffers.
   */
  FRAMEBUFFER_ATTACHMENT_TEXTURE_CUBE_MAP_FACE: 0x8CD3;

  /**
   * Select color attachment0 in WebGL operations for framebuffers and renderbuffers.
   */
  COLOR_ATTACHMENT0: 0x8CE0;

  /**
   * Select depth attachment in WebGL operations for framebuffers and renderbuffers.
   */
  DEPTH_ATTACHMENT: 0x8D00;

  /**
   * Select stencil attachment in WebGL operations for framebuffers and renderbuffers.
   */
  STENCIL_ATTACHMENT: 0x8D20;

  /**
   * Select depth stencil attachment in WebGL operations for framebuffers and renderbuffers.
   */
  DEPTH_STENCIL_ATTACHMENT: 0x821A;

  /**
   * Select none in WebGL operations for framebuffers and renderbuffers.
   */
  NONE: 0;

  /**
   * Select framebuffer complete in WebGL operations for framebuffers and renderbuffers.
   */
  FRAMEBUFFER_COMPLETE: 0x8CD5;

  /**
   * Select framebuffer incomplete attachment in WebGL operations for framebuffers and renderbuffers.
   */
  FRAMEBUFFER_INCOMPLETE_ATTACHMENT: 0x8CD6;

  /**
   * Select framebuffer incomplete missing attachment in WebGL operations for framebuffers and renderbuffers.
   */
  FRAMEBUFFER_INCOMPLETE_MISSING_ATTACHMENT: 0x8CD7;

  /**
   * Select framebuffer incomplete dimensions in WebGL operations for framebuffers and renderbuffers.
   */
  FRAMEBUFFER_INCOMPLETE_DIMENSIONS: 0x8CD9;

  /**
   * Select framebuffer unsupported in WebGL operations for framebuffers and renderbuffers.
   */
  FRAMEBUFFER_UNSUPPORTED: 0x8CDD;

  /**
   * Select framebuffer binding in WebGL operations for framebuffers and renderbuffers.
   */
  FRAMEBUFFER_BINDING: 0x8CA6;

  /**
   * Select renderbuffer binding in WebGL operations for framebuffers and renderbuffers.
   */
  RENDERBUFFER_BINDING: 0x8CA7;

  /**
   * Select max renderbuffer size in WebGL operations for framebuffers and renderbuffers.
   */
  MAX_RENDERBUFFER_SIZE: 0x84E8;

  /**
   * Select invalid framebuffer operation in WebGL operations for framebuffers and renderbuffers.
   */
  INVALID_FRAMEBUFFER_OPERATION: 0x0506;

  /**
   * Constants passed to `WebGLRenderingContext.pixelStorei()`.
   */
  UNPACK_FLIP_Y_WEBGL: 0x9240;

  /**
   * Constants passed to `WebGLRenderingContext.pixelStorei()`.
   */
  UNPACK_PREMULTIPLY_ALPHA_WEBGL: 0x9241;

  /**
   * Returned from `getError`.
   */
  CONTEXT_LOST_WEBGL: 0x9242;

  /**
   * Constants passed to `WebGLRenderingContext.pixelStorei()`.
   */
  UNPACK_COLORSPACE_CONVERSION_WEBGL: 0x9243;

  /**
   * Query with `gl.getParameter(gl.BROWSER_DEFAULT_WEBGL)`.
   */
  BROWSER_DEFAULT_WEBGL: 0x9244;

  /**
   * The `WebGLRenderingContext.vertexAttrib[1234]f[v]()` methods of the WebGL API specify constant values for generic vertex attributes.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/vertexAttrib)
   */
  vertexAttrib1fv(index: GLuint, values: Iterable<GLfloat>): void;

  /**
   * The `WebGLRenderingContext.vertexAttrib[1234]f[v]()` methods of the WebGL API specify constant values for generic vertex attributes.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/vertexAttrib)
   */
  vertexAttrib2fv(index: GLuint, values: Iterable<GLfloat>): void;

  /**
   * The `WebGLRenderingContext.vertexAttrib[1234]f[v]()` methods of the WebGL API specify constant values for generic vertex attributes.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/vertexAttrib)
   */
  vertexAttrib3fv(index: GLuint, values: Iterable<GLfloat>): void;

  /**
   * The `WebGLRenderingContext.vertexAttrib[1234]f[v]()` methods of the WebGL API specify constant values for generic vertex attributes.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebGLRenderingContext/vertexAttrib)
   */
  vertexAttrib4fv(index: GLuint, values: Iterable<GLfloat>): void;
}
