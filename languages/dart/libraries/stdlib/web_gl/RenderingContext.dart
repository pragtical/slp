import 'dart:web_gl';

/// Use `RenderingContext` from `dart:web_gl` as a class type.
class RenderingContext implements CanvasRenderingContext {

  /// Declared by `dart:web_gl`. Use `void activeTexture(int texture);` on `RenderingContext`.
  void activeTexture(int texture);

  /// Declared by `dart:web_gl`. Use `void attachShader(Program program, Shader shader);` on `RenderingContext`.
  void attachShader(Program program, Shader shader);

  /// Declared by `dart:web_gl`. Use `void bindAttribLocation(Program program, int index, String name);` on `RenderingContext`.
  void bindAttribLocation(Program program, int index, String name);

  /// Declared by `dart:web_gl`. Use `void bindBuffer(int target, Buffer? buffer);` on `RenderingContext`.
  void bindBuffer(int target, Buffer? buffer);

  /// Declared by `dart:web_gl`. Use `void bindFramebuffer(int target, Framebuffer? framebuffer);` on `RenderingContext`.
  void bindFramebuffer(int target, Framebuffer? framebuffer);

  /// Declared by `dart:web_gl`. Use `void bindRenderbuffer(int target, Renderbuffer? renderbuffer);` on `RenderingContext`.
  void bindRenderbuffer(int target, Renderbuffer? renderbuffer);

  /// Declared by `dart:web_gl`. Use `void bindTexture(int target, Texture? texture);` on `RenderingContext`.
  void bindTexture(int target, Texture? texture);

  /// Declared by `dart:web_gl`. Use `void blendColor(num red, num green, num blue, num alpha,);` on `RenderingContext`.
  void blendColor(num red, num green, num blue, num alpha,);

  /// Declared by `dart:web_gl`. Use `void blendEquation(int mode);` on `RenderingContext`.
  void blendEquation(int mode);

  /// Declared by `dart:web_gl`. Use `void blendEquationSeparate(int modeRGB, int modeAlpha);` on `RenderingContext`.
  void blendEquationSeparate(int modeRGB, int modeAlpha);

  /// Declared by `dart:web_gl`. Use `void blendFunc(int sfactor, int dfactor);` on `RenderingContext`.
  void blendFunc(int sfactor, int dfactor);

  /// Declared by `dart:web_gl`. Use `void blendFuncSeparate(int srcRGB, int dstRGB, int srcAlpha, int dstAlpha,);` on `RenderingContext`.
  void blendFuncSeparate(int srcRGB, int dstRGB, int srcAlpha, int dstAlpha,);

  /// Declared by `dart:web_gl`. Use `void bufferData(int target, dynamic data_OR_size, int usage);` on `RenderingContext`.
  void bufferData(int target, dynamic data_OR_size, int usage);

  /// Set the bufferData to `data`.
  void bufferDataTyped(int target, TypedData data, int usage);

  /// Declared by `dart:web_gl`. Use `void bufferSubData(int target, int offset, dynamic data);` on `RenderingContext`.
  void bufferSubData(int target, int offset, dynamic data);

  /// Set the bufferSubData to `data`.
  void bufferSubDataTyped(int target, int offset, TypedData data);

  /// Declared by `dart:web_gl`. Use `CanvasElement canvas;` on `RenderingContext`.
  CanvasElement canvas;

  /// Declared by `dart:web_gl`. Use `int checkFramebufferStatus(int target);` on `RenderingContext`.
  int checkFramebufferStatus(int target);

  /// Declared by `dart:web_gl`. Use `void clear(int mask);` on `RenderingContext`.
  void clear(int mask);

  /// Declared by `dart:web_gl`. Use `void clearColor(num red, num green, num blue, num alpha,);` on `RenderingContext`.
  void clearColor(num red, num green, num blue, num alpha,);

  /// Declared by `dart:web_gl`. Use `void clearDepth(num depth);` on `RenderingContext`.
  void clearDepth(num depth);

  /// Declared by `dart:web_gl`. Use `void clearStencil(int s);` on `RenderingContext`.
  void clearStencil(int s);

  /// Declared by `dart:web_gl`. Use `void colorMask(bool red, bool green, bool blue, bool alpha,);` on `RenderingContext`.
  void colorMask(bool red, bool green, bool blue, bool alpha,);

  /// Declared by `dart:web_gl`. Use `Future commit();` on `RenderingContext`.
  Future commit();

  /// Declared by `dart:web_gl`. Use `void compileShader(Shader shader);` on `RenderingContext`.
  void compileShader(Shader shader);

  /// Declared by `dart:web_gl`. Use `void compressedTexImage2D(int target, int level, int internalformat, int width, int height, int border, TypedData data,);` on `RenderingContext`.
  void compressedTexImage2D(int target, int level, int internalformat, int width, int height, int border, TypedData data,);

  /// Declared by `dart:web_gl`. Use `void compressedTexSubImage2D(int target, int level, int xoffset, int yoffset, int width, int height, int format, TypedData data,);` on `RenderingContext`.
  void compressedTexSubImage2D(int target, int level, int xoffset, int yoffset, int width, int height, int format, TypedData data,);

  /// Declared by `dart:web_gl`. Use `void copyTexImage2D(int target, int level, int internalformat, int x, int y, int width, int height, int border,);` on `RenderingContext`.
  void copyTexImage2D(int target, int level, int internalformat, int x, int y, int width, int height, int border,);

  /// Declared by `dart:web_gl`. Use `void copyTexSubImage2D(int target, int level, int xoffset, int yoffset, int x, int y, int width, int height,);` on `RenderingContext`.
  void copyTexSubImage2D(int target, int level, int xoffset, int yoffset, int x, int y, int width, int height,);

  /// Declared by `dart:web_gl`. Use `Buffer createBuffer();` on `RenderingContext`.
  Buffer createBuffer();

  /// Declared by `dart:web_gl`. Use `Framebuffer createFramebuffer();` on `RenderingContext`.
  Framebuffer createFramebuffer();

  /// Declared by `dart:web_gl`. Use `Program createProgram();` on `RenderingContext`.
  Program createProgram();

  /// Declared by `dart:web_gl`. Use `Renderbuffer createRenderbuffer();` on `RenderingContext`.
  Renderbuffer createRenderbuffer();

  /// Declared by `dart:web_gl`. Use `Shader createShader(int type);` on `RenderingContext`.
  Shader createShader(int type);

  /// Declared by `dart:web_gl`. Use `Texture createTexture();` on `RenderingContext`.
  Texture createTexture();

  /// Declared by `dart:web_gl`. Use `void cullFace(int mode);` on `RenderingContext`.
  void cullFace(int mode);

  /// Declared by `dart:web_gl`. Use `void deleteBuffer(Buffer? buffer);` on `RenderingContext`.
  void deleteBuffer(Buffer? buffer);

  /// Declared by `dart:web_gl`. Use `void deleteFramebuffer(Framebuffer? framebuffer);` on `RenderingContext`.
  void deleteFramebuffer(Framebuffer? framebuffer);

  /// Declared by `dart:web_gl`. Use `void deleteProgram(Program? program);` on `RenderingContext`.
  void deleteProgram(Program? program);

  /// Declared by `dart:web_gl`. Use `void deleteRenderbuffer(Renderbuffer? renderbuffer);` on `RenderingContext`.
  void deleteRenderbuffer(Renderbuffer? renderbuffer);

  /// Declared by `dart:web_gl`. Use `void deleteShader(Shader? shader);` on `RenderingContext`.
  void deleteShader(Shader? shader);

  /// Declared by `dart:web_gl`. Use `void deleteTexture(Texture? texture);` on `RenderingContext`.
  void deleteTexture(Texture? texture);

  /// Declared by `dart:web_gl`. Use `void depthFunc(int func);` on `RenderingContext`.
  void depthFunc(int func);

  /// Declared by `dart:web_gl`. Use `void depthMask(bool flag);` on `RenderingContext`.
  void depthMask(bool flag);

  /// Declared by `dart:web_gl`. Use `void depthRange(num zNear, num zFar);` on `RenderingContext`.
  void depthRange(num zNear, num zFar);

  /// Declared by `dart:web_gl`. Use `void detachShader(Program program, Shader shader);` on `RenderingContext`.
  void detachShader(Program program, Shader shader);

  /// Declared by `dart:web_gl`. Use `void disable(int cap);` on `RenderingContext`.
  void disable(int cap);

  /// Declared by `dart:web_gl`. Use `void disableVertexAttribArray(int index);` on `RenderingContext`.
  void disableVertexAttribArray(int index);

  /// Declared by `dart:web_gl`. Use `void drawArrays(int mode, int first, int count);` on `RenderingContext`.
  void drawArrays(int mode, int first, int count);

  /// Declared by `dart:web_gl`. Use `void drawElements(int mode, int count, int type, int offset,);` on `RenderingContext`.
  void drawElements(int mode, int count, int type, int offset,);

  /// Declared by `dart:web_gl`. Use `int? drawingBufferHeight;` on `RenderingContext`.
  int? drawingBufferHeight;

  /// Declared by `dart:web_gl`. Use `int? drawingBufferWidth;` on `RenderingContext`.
  int? drawingBufferWidth;

  /// Declared by `dart:web_gl`. Use `void enable(int cap);` on `RenderingContext`.
  void enable(int cap);

  /// Declared by `dart:web_gl`. Use `void enableVertexAttribArray(int index);` on `RenderingContext`.
  void enableVertexAttribArray(int index);

  /// Declared by `dart:web_gl`. Use `void finish();` on `RenderingContext`.
  void finish();

  /// Declared by `dart:web_gl`. Use `void flush();` on `RenderingContext`.
  void flush();

  /// Declared by `dart:web_gl`. Use `void framebufferRenderbuffer(int target, int attachment, int renderbuffertarget, Renderbuffer? renderbuffer,);` on `RenderingContext`.
  void framebufferRenderbuffer(int target, int attachment, int renderbuffertarget, Renderbuffer? renderbuffer,);

  /// Declared by `dart:web_gl`. Use `void framebufferTexture2D(int target, int attachment, int textarget, Texture? texture, int level,);` on `RenderingContext`.
  void framebufferTexture2D(int target, int attachment, int textarget, Texture? texture, int level,);

  /// Declared by `dart:web_gl`. Use `void frontFace(int mode);` on `RenderingContext`.
  void frontFace(int mode);

  /// Declared by `dart:web_gl`. Use `void generateMipmap(int target);` on `RenderingContext`.
  void generateMipmap(int target);

  /// Declared by `dart:web_gl`. Use `ActiveInfo getActiveAttrib(Program program, int index);` on `RenderingContext`.
  ActiveInfo getActiveAttrib(Program program, int index);

  /// Declared by `dart:web_gl`. Use `ActiveInfo getActiveUniform(Program program, int index);` on `RenderingContext`.
  ActiveInfo getActiveUniform(Program program, int index);

  /// Declared by `dart:web_gl`. Use `List<Shader>? getAttachedShaders(Program program);` on `RenderingContext`.
  List<Shader>? getAttachedShaders(Program program);

  /// Declared by `dart:web_gl`. Use `int getAttribLocation(Program program, String name);` on `RenderingContext`.
  int getAttribLocation(Program program, String name);

  /// Declared by `dart:web_gl`. Use `Object? getBufferParameter(int target, int pname);` on `RenderingContext`.
  Object? getBufferParameter(int target, int pname);

  /// Declared by `dart:web_gl`. Use `Map? getContextAttributes();` on `RenderingContext`.
  Map? getContextAttributes();

  /// Declared by `dart:web_gl`. Use `int getError();` on `RenderingContext`.
  int getError();

  /// Declared by `dart:web_gl`. Use `Object? getExtension(String name);` on `RenderingContext`.
  Object? getExtension(String name);

  /// Declared by `dart:web_gl`. Use `Object? getFramebufferAttachmentParameter(int target, int attachment, int pname);` on `RenderingContext`.
  Object? getFramebufferAttachmentParameter(int target, int attachment, int pname);

  /// Declared by `dart:web_gl`. Use `Object? getParameter(int pname);` on `RenderingContext`.
  Object? getParameter(int pname);

  /// Declared by `dart:web_gl`. Use `String? getProgramInfoLog(Program program);` on `RenderingContext`.
  String? getProgramInfoLog(Program program);

  /// Declared by `dart:web_gl`. Use `Object? getProgramParameter(Program program, int pname);` on `RenderingContext`.
  Object? getProgramParameter(Program program, int pname);

  /// Declared by `dart:web_gl`. Use `Object? getRenderbufferParameter(int target, int pname);` on `RenderingContext`.
  Object? getRenderbufferParameter(int target, int pname);

  /// Declared by `dart:web_gl`. Use `String? getShaderInfoLog(Shader shader);` on `RenderingContext`.
  String? getShaderInfoLog(Shader shader);

  /// Declared by `dart:web_gl`. Use `Object? getShaderParameter(Shader shader, int pname);` on `RenderingContext`.
  Object? getShaderParameter(Shader shader, int pname);

  /// Declared by `dart:web_gl`. Use `ShaderPrecisionFormat getShaderPrecisionFormat(int shadertype, int precisiontype);` on `RenderingContext`.
  ShaderPrecisionFormat getShaderPrecisionFormat(int shadertype, int precisiontype);

  /// Declared by `dart:web_gl`. Use `String? getShaderSource(Shader shader);` on `RenderingContext`.
  String? getShaderSource(Shader shader);

  /// Declared by `dart:web_gl`. Use `List<String>? getSupportedExtensions();` on `RenderingContext`.
  List<String>? getSupportedExtensions();

  /// Declared by `dart:web_gl`. Use `Object? getTexParameter(int target, int pname);` on `RenderingContext`.
  Object? getTexParameter(int target, int pname);

  /// Declared by `dart:web_gl`. Use `Object? getUniform(Program program, UniformLocation location);` on `RenderingContext`.
  Object? getUniform(Program program, UniformLocation location);

  /// Declared by `dart:web_gl`. Use `UniformLocation getUniformLocation(Program program, String name);` on `RenderingContext`.
  UniformLocation getUniformLocation(Program program, String name);

  /// Declared by `dart:web_gl`. Use `Object? getVertexAttrib(int index, int pname);` on `RenderingContext`.
  Object? getVertexAttrib(int index, int pname);

  /// Declared by `dart:web_gl`. Use `int getVertexAttribOffset(int index, int pname);` on `RenderingContext`.
  int getVertexAttribOffset(int index, int pname);

  /// Declared by `dart:web_gl`. Use `void hint(int target, int mode);` on `RenderingContext`.
  void hint(int target, int mode);

  /// Declared by `dart:web_gl`. Use `bool isBuffer(Buffer? buffer);` on `RenderingContext`.
  bool isBuffer(Buffer? buffer);

  /// Declared by `dart:web_gl`. Use `bool isContextLost();` on `RenderingContext`.
  bool isContextLost();

  /// Declared by `dart:web_gl`. Use `bool isEnabled(int cap);` on `RenderingContext`.
  bool isEnabled(int cap);

  /// Declared by `dart:web_gl`. Use `bool isFramebuffer(Framebuffer? framebuffer);` on `RenderingContext`.
  bool isFramebuffer(Framebuffer? framebuffer);

  /// Declared by `dart:web_gl`. Use `bool isProgram(Program? program);` on `RenderingContext`.
  bool isProgram(Program? program);

  /// Declared by `dart:web_gl`. Use `bool isRenderbuffer(Renderbuffer? renderbuffer);` on `RenderingContext`.
  bool isRenderbuffer(Renderbuffer? renderbuffer);

  /// Declared by `dart:web_gl`. Use `bool isShader(Shader? shader);` on `RenderingContext`.
  bool isShader(Shader? shader);

  /// Declared by `dart:web_gl`. Use `bool isTexture(Texture? texture);` on `RenderingContext`.
  bool isTexture(Texture? texture);

  /// Declared by `dart:web_gl`. Use `void lineWidth(num width);` on `RenderingContext`.
  void lineWidth(num width);

  /// Declared by `dart:web_gl`. Use `void linkProgram(Program program);` on `RenderingContext`.
  void linkProgram(Program program);

  /// Declared by `dart:web_gl`. Use `void pixelStorei(int pname, int param);` on `RenderingContext`.
  void pixelStorei(int pname, int param);

  /// Declared by `dart:web_gl`. Use `void polygonOffset(num factor, num units);` on `RenderingContext`.
  void polygonOffset(num factor, num units);

  /// Declared by `dart:web_gl`. Use `void readPixels(int x, int y, int width, int height, int format, int type, TypedData? pixels,);` on `RenderingContext`.
  void readPixels(int x, int y, int width, int height, int format, int type, TypedData? pixels,);

  /// Declared by `dart:web_gl`. Use `void renderbufferStorage(int target, int internalformat, int width, int height,);` on `RenderingContext`.
  void renderbufferStorage(int target, int internalformat, int width, int height,);

  /// Declared by `dart:web_gl`. Use `void sampleCoverage(num value, bool invert);` on `RenderingContext`.
  void sampleCoverage(num value, bool invert);

  /// Declared by `dart:web_gl`. Use `void scissor(int x, int y, int width, int height,);` on `RenderingContext`.
  void scissor(int x, int y, int width, int height,);

  /// Declared by `dart:web_gl`. Use `void shaderSource(Shader shader, String string);` on `RenderingContext`.
  void shaderSource(Shader shader, String string);

  /// Declared by `dart:web_gl`. Use `void stencilFunc(int func, int ref, int mask);` on `RenderingContext`.
  void stencilFunc(int func, int ref, int mask);

  /// Declared by `dart:web_gl`. Use `void stencilFuncSeparate(int face, int func, int ref, int mask,);` on `RenderingContext`.
  void stencilFuncSeparate(int face, int func, int ref, int mask,);

  /// Declared by `dart:web_gl`. Use `void stencilMask(int mask);` on `RenderingContext`.
  void stencilMask(int mask);

  /// Declared by `dart:web_gl`. Use `void stencilMaskSeparate(int face, int mask);` on `RenderingContext`.
  void stencilMaskSeparate(int face, int mask);

  /// Declared by `dart:web_gl`. Use `void stencilOp(int fail, int zfail, int zpass);` on `RenderingContext`.
  void stencilOp(int fail, int zfail, int zpass);

  /// Declared by `dart:web_gl`. Use `void stencilOpSeparate(int face, int fail, int zfail, int zpass,);` on `RenderingContext`.
  void stencilOpSeparate(int face, int fail, int zfail, int zpass,);

  /// Checks if this type is supported on the current platform.
  bool supported;

  /// Declared by `dart:web_gl`. Use `void texImage2D(int target, int level, int internalformat, int format_OR_width, int height_OR_type, dynamic bitmap_OR_border_OR_canvas_OR_image_OR_pixels_OR_video, [ int? format, int? type, TypedData? pixels, ]);` on `RenderingContext`.
  void texImage2D(int target, int level, int internalformat, int format_OR_width, int height_OR_type, dynamic bitmap_OR_border_OR_canvas_OR_image_OR_pixels_OR_video, [ int? format, int? type, TypedData? pixels, ]);

  /// Sets the currently bound texture to `data`.
  ///
  /// This is deprecated in favour of texImage2D.
  void texImage2DTyped(int targetTexture, int levelOfDetail, int internalFormat, int width, int height, int border, int format, int type, TypedData data,);

  /// Sets the currently bound texture to `data`.
  ///
  /// `data` can be either an ImageElement, a CanvasElement, a VideoElement, TypedData or an ImageData object.
  void texImage2DUntyped(int targetTexture, int levelOfDetail, int internalFormat, int format, int type, dynamic data,);

  /// Declared by `dart:web_gl`. Use `void texParameterf(int target, int pname, num param);` on `RenderingContext`.
  void texParameterf(int target, int pname, num param);

  /// Declared by `dart:web_gl`. Use `void texParameteri(int target, int pname, int param);` on `RenderingContext`.
  void texParameteri(int target, int pname, int param);

  /// Declared by `dart:web_gl`. Use `void texSubImage2D(int target, int level, int xoffset, int yoffset, int format_OR_width, int height_OR_type, dynamic bitmap_OR_canvas_OR_format_OR_image_OR_pixels_OR_video, [ int? type, TypedData? pixels, ]);` on `RenderingContext`.
  void texSubImage2D(int target, int level, int xoffset, int yoffset, int format_OR_width, int height_OR_type, dynamic bitmap_OR_canvas_OR_format_OR_image_OR_pixels_OR_video, [ int? type, TypedData? pixels, ]);

  /// Updates a sub-rectangle of the currently bound texture to `data`.
  void texSubImage2DTyped(int targetTexture, int levelOfDetail, int xOffset, int yOffset, int width, int height, int border, int format, int type, TypedData data,);

  /// Updates a sub-rectangle of the currently bound texture to `data`.
  ///
  /// `data` can be either an ImageElement, a CanvasElement, a VideoElement, TypedData or an ImageData object.
  void texSubImage2DUntyped(int targetTexture, int levelOfDetail, int xOffset, int yOffset, int format, int type, dynamic data,);

  /// Declared by `dart:web_gl`. Use `void uniform1f(UniformLocation? location, num x);` on `RenderingContext`.
  void uniform1f(UniformLocation? location, num x);

  /// Declared by `dart:web_gl`. Use `void uniform1fv(UniformLocation? location, dynamic v);` on `RenderingContext`.
  void uniform1fv(UniformLocation? location, dynamic v);

  /// Declared by `dart:web_gl`. Use `void uniform1i(UniformLocation? location, int x);` on `RenderingContext`.
  void uniform1i(UniformLocation? location, int x);

  /// Declared by `dart:web_gl`. Use `void uniform1iv(UniformLocation? location, dynamic v);` on `RenderingContext`.
  void uniform1iv(UniformLocation? location, dynamic v);

  /// Declared by `dart:web_gl`. Use `void uniform2f(UniformLocation? location, num x, num y);` on `RenderingContext`.
  void uniform2f(UniformLocation? location, num x, num y);

  /// Declared by `dart:web_gl`. Use `void uniform2fv(UniformLocation? location, dynamic v);` on `RenderingContext`.
  void uniform2fv(UniformLocation? location, dynamic v);

  /// Declared by `dart:web_gl`. Use `void uniform2i(UniformLocation? location, int x, int y);` on `RenderingContext`.
  void uniform2i(UniformLocation? location, int x, int y);

  /// Declared by `dart:web_gl`. Use `void uniform2iv(UniformLocation? location, dynamic v);` on `RenderingContext`.
  void uniform2iv(UniformLocation? location, dynamic v);

  /// Declared by `dart:web_gl`. Use `void uniform3f(UniformLocation? location, num x, num y, num z,);` on `RenderingContext`.
  void uniform3f(UniformLocation? location, num x, num y, num z,);

  /// Declared by `dart:web_gl`. Use `void uniform3fv(UniformLocation? location, dynamic v);` on `RenderingContext`.
  void uniform3fv(UniformLocation? location, dynamic v);

  /// Declared by `dart:web_gl`. Use `void uniform3i(UniformLocation? location, int x, int y, int z,);` on `RenderingContext`.
  void uniform3i(UniformLocation? location, int x, int y, int z,);

  /// Declared by `dart:web_gl`. Use `void uniform3iv(UniformLocation? location, dynamic v);` on `RenderingContext`.
  void uniform3iv(UniformLocation? location, dynamic v);

  /// Declared by `dart:web_gl`. Use `void uniform4f(UniformLocation? location, num x, num y, num z, num w,);` on `RenderingContext`.
  void uniform4f(UniformLocation? location, num x, num y, num z, num w,);

  /// Declared by `dart:web_gl`. Use `void uniform4fv(UniformLocation? location, dynamic v);` on `RenderingContext`.
  void uniform4fv(UniformLocation? location, dynamic v);

  /// Declared by `dart:web_gl`. Use `void uniform4i(UniformLocation? location, int x, int y, int z, int w,);` on `RenderingContext`.
  void uniform4i(UniformLocation? location, int x, int y, int z, int w,);

  /// Declared by `dart:web_gl`. Use `void uniform4iv(UniformLocation? location, dynamic v);` on `RenderingContext`.
  void uniform4iv(UniformLocation? location, dynamic v);

  /// Declared by `dart:web_gl`. Use `void uniformMatrix2fv(UniformLocation? location, bool transpose, dynamic array);` on `RenderingContext`.
  void uniformMatrix2fv(UniformLocation? location, bool transpose, dynamic array);

  /// Declared by `dart:web_gl`. Use `void uniformMatrix3fv(UniformLocation? location, bool transpose, dynamic array);` on `RenderingContext`.
  void uniformMatrix3fv(UniformLocation? location, bool transpose, dynamic array);

  /// Declared by `dart:web_gl`. Use `void uniformMatrix4fv(UniformLocation? location, bool transpose, dynamic array);` on `RenderingContext`.
  void uniformMatrix4fv(UniformLocation? location, bool transpose, dynamic array);

  /// Declared by `dart:web_gl`. Use `void useProgram(Program? program);` on `RenderingContext`.
  void useProgram(Program? program);

  /// Declared by `dart:web_gl`. Use `void validateProgram(Program program);` on `RenderingContext`.
  void validateProgram(Program program);

  /// Declared by `dart:web_gl`. Use `void vertexAttrib1f(int indx, num x);` on `RenderingContext`.
  void vertexAttrib1f(int indx, num x);

  /// Declared by `dart:web_gl`. Use `void vertexAttrib1fv(int indx, dynamic values);` on `RenderingContext`.
  void vertexAttrib1fv(int indx, dynamic values);

  /// Declared by `dart:web_gl`. Use `void vertexAttrib2f(int indx, num x, num y);` on `RenderingContext`.
  void vertexAttrib2f(int indx, num x, num y);

  /// Declared by `dart:web_gl`. Use `void vertexAttrib2fv(int indx, dynamic values);` on `RenderingContext`.
  void vertexAttrib2fv(int indx, dynamic values);

  /// Declared by `dart:web_gl`. Use `void vertexAttrib3f(int indx, num x, num y, num z,);` on `RenderingContext`.
  void vertexAttrib3f(int indx, num x, num y, num z,);

  /// Declared by `dart:web_gl`. Use `void vertexAttrib3fv(int indx, dynamic values);` on `RenderingContext`.
  void vertexAttrib3fv(int indx, dynamic values);

  /// Declared by `dart:web_gl`. Use `void vertexAttrib4f(int indx, num x, num y, num z, num w,);` on `RenderingContext`.
  void vertexAttrib4f(int indx, num x, num y, num z, num w,);

  /// Declared by `dart:web_gl`. Use `void vertexAttrib4fv(int indx, dynamic values);` on `RenderingContext`.
  void vertexAttrib4fv(int indx, dynamic values);

  /// Declared by `dart:web_gl`. Use `void vertexAttribPointer(int indx, int size, int type, bool normalized, int stride, int offset,);` on `RenderingContext`.
  void vertexAttribPointer(int indx, int size, int type, bool normalized, int stride, int offset,);

  /// Declared by `dart:web_gl`. Use `void viewport(int x, int y, int width, int height,);` on `RenderingContext`.
  void viewport(int x, int y, int width, int height,);

}
