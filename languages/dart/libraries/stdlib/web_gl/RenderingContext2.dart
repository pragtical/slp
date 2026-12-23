import 'dart:web_gl';

/// Use `RenderingContext2` from `dart:web_gl` as a class type.
class RenderingContext2 {

  /// Declared by `dart:web_gl`. Use `void activeTexture(int texture);` on `RenderingContext2`.
  void activeTexture(int texture);

  /// Declared by `dart:web_gl`. Use `void attachShader(Program program, Shader shader);` on `RenderingContext2`.
  void attachShader(Program program, Shader shader);

  /// Declared by `dart:web_gl`. Use `void beginQuery(int target, Query query);` on `RenderingContext2`.
  void beginQuery(int target, Query query);

  /// Declared by `dart:web_gl`. Use `void beginTransformFeedback(int primitiveMode);` on `RenderingContext2`.
  void beginTransformFeedback(int primitiveMode);

  /// Declared by `dart:web_gl`. Use `void bindAttribLocation(Program program, int index, String name);` on `RenderingContext2`.
  void bindAttribLocation(Program program, int index, String name);

  /// Declared by `dart:web_gl`. Use `void bindBuffer(int target, Buffer? buffer);` on `RenderingContext2`.
  void bindBuffer(int target, Buffer? buffer);

  /// Declared by `dart:web_gl`. Use `void bindBufferBase(int target, int index, Buffer? buffer);` on `RenderingContext2`.
  void bindBufferBase(int target, int index, Buffer? buffer);

  /// Declared by `dart:web_gl`. Use `void bindBufferRange(int target, int index, Buffer? buffer, int offset, int size,);` on `RenderingContext2`.
  void bindBufferRange(int target, int index, Buffer? buffer, int offset, int size,);

  /// Declared by `dart:web_gl`. Use `void bindFramebuffer(int target, Framebuffer? framebuffer);` on `RenderingContext2`.
  void bindFramebuffer(int target, Framebuffer? framebuffer);

  /// Declared by `dart:web_gl`. Use `void bindRenderbuffer(int target, Renderbuffer? renderbuffer);` on `RenderingContext2`.
  void bindRenderbuffer(int target, Renderbuffer? renderbuffer);

  /// Declared by `dart:web_gl`. Use `void bindSampler(int unit, Sampler? sampler);` on `RenderingContext2`.
  void bindSampler(int unit, Sampler? sampler);

  /// Declared by `dart:web_gl`. Use `void bindTexture(int target, Texture? texture);` on `RenderingContext2`.
  void bindTexture(int target, Texture? texture);

  /// Declared by `dart:web_gl`. Use `void bindTransformFeedback(int target, TransformFeedback? feedback);` on `RenderingContext2`.
  void bindTransformFeedback(int target, TransformFeedback? feedback);

  /// Declared by `dart:web_gl`. Use `void bindVertexArray(VertexArrayObject? vertexArray);` on `RenderingContext2`.
  void bindVertexArray(VertexArrayObject? vertexArray);

  /// Declared by `dart:web_gl`. Use `void blendColor(num red, num green, num blue, num alpha,);` on `RenderingContext2`.
  void blendColor(num red, num green, num blue, num alpha,);

  /// Declared by `dart:web_gl`. Use `void blendEquation(int mode);` on `RenderingContext2`.
  void blendEquation(int mode);

  /// Declared by `dart:web_gl`. Use `void blendEquationSeparate(int modeRGB, int modeAlpha);` on `RenderingContext2`.
  void blendEquationSeparate(int modeRGB, int modeAlpha);

  /// Declared by `dart:web_gl`. Use `void blendFunc(int sfactor, int dfactor);` on `RenderingContext2`.
  void blendFunc(int sfactor, int dfactor);

  /// Declared by `dart:web_gl`. Use `void blendFuncSeparate(int srcRGB, int dstRGB, int srcAlpha, int dstAlpha,);` on `RenderingContext2`.
  void blendFuncSeparate(int srcRGB, int dstRGB, int srcAlpha, int dstAlpha,);

  /// Declared by `dart:web_gl`. Use `void blitFramebuffer(int srcX0, int srcY0, int srcX1, int srcY1, int dstX0, int dstY0, int dstX1, int dstY1, int mask, int filter,);` on `RenderingContext2`.
  void blitFramebuffer(int srcX0, int srcY0, int srcX1, int srcY1, int dstX0, int dstY0, int dstX1, int dstY1, int mask, int filter,);

  /// Declared by `dart:web_gl`. Use `void bufferData(int target, dynamic data_OR_size, int usage);` on `RenderingContext2`.
  void bufferData(int target, dynamic data_OR_size, int usage);

  /// Declared by `dart:web_gl`. Use `void bufferData2(int target, TypedData srcData, int usage, int srcOffset, [ int? length, ]);` on `RenderingContext2`.
  void bufferData2(int target, TypedData srcData, int usage, int srcOffset, [ int? length, ]);

  /// Declared by `dart:web_gl`. Use `void bufferSubData(int target, int offset, dynamic data);` on `RenderingContext2`.
  void bufferSubData(int target, int offset, dynamic data);

  /// Declared by `dart:web_gl`. Use `void bufferSubData2(int target, int dstByteOffset, TypedData srcData, int srcOffset, [ int? length, ]);` on `RenderingContext2`.
  void bufferSubData2(int target, int dstByteOffset, TypedData srcData, int srcOffset, [ int? length, ]);

  /// Declared by `dart:web_gl`. Use `Canvas? canvas;` on `RenderingContext2`.
  Canvas? canvas;

  /// Declared by `dart:web_gl`. Use `int checkFramebufferStatus(int target);` on `RenderingContext2`.
  int checkFramebufferStatus(int target);

  /// Declared by `dart:web_gl`. Use `void clear(int mask);` on `RenderingContext2`.
  void clear(int mask);

  /// Declared by `dart:web_gl`. Use `void clearBufferfi(int buffer, int drawbuffer, num depth, int stencil,);` on `RenderingContext2`.
  void clearBufferfi(int buffer, int drawbuffer, num depth, int stencil,);

  /// Declared by `dart:web_gl`. Use `void clearBufferfv(int buffer, int drawbuffer, dynamic value, [ int? srcOffset, ]);` on `RenderingContext2`.
  void clearBufferfv(int buffer, int drawbuffer, dynamic value, [ int? srcOffset, ]);

  /// Declared by `dart:web_gl`. Use `void clearBufferiv(int buffer, int drawbuffer, dynamic value, [ int? srcOffset, ]);` on `RenderingContext2`.
  void clearBufferiv(int buffer, int drawbuffer, dynamic value, [ int? srcOffset, ]);

  /// Declared by `dart:web_gl`. Use `void clearBufferuiv(int buffer, int drawbuffer, dynamic value, [ int? srcOffset, ]);` on `RenderingContext2`.
  void clearBufferuiv(int buffer, int drawbuffer, dynamic value, [ int? srcOffset, ]);

  /// Declared by `dart:web_gl`. Use `void clearColor(num red, num green, num blue, num alpha,);` on `RenderingContext2`.
  void clearColor(num red, num green, num blue, num alpha,);

  /// Declared by `dart:web_gl`. Use `void clearDepth(num depth);` on `RenderingContext2`.
  void clearDepth(num depth);

  /// Declared by `dart:web_gl`. Use `void clearStencil(int s);` on `RenderingContext2`.
  void clearStencil(int s);

  /// Declared by `dart:web_gl`. Use `int clientWaitSync(Sync sync, int flags, int timeout);` on `RenderingContext2`.
  int clientWaitSync(Sync sync, int flags, int timeout);

  /// Declared by `dart:web_gl`. Use `void colorMask(bool red, bool green, bool blue, bool alpha,);` on `RenderingContext2`.
  void colorMask(bool red, bool green, bool blue, bool alpha,);

  /// Declared by `dart:web_gl`. Use `Future commit();` on `RenderingContext2`.
  Future commit();

  /// Declared by `dart:web_gl`. Use `void compileShader(Shader shader);` on `RenderingContext2`.
  void compileShader(Shader shader);

  /// Declared by `dart:web_gl`. Use `void compressedTexImage2D(int target, int level, int internalformat, int width, int height, int border, TypedData data,);` on `RenderingContext2`.
  void compressedTexImage2D(int target, int level, int internalformat, int width, int height, int border, TypedData data,);

  /// Declared by `dart:web_gl`. Use `void compressedTexImage2D2(int target, int level, int internalformat, int width, int height, int border, TypedData data, int srcOffset, [ int? srcLengthOverride, ]);` on `RenderingContext2`.
  void compressedTexImage2D2(int target, int level, int internalformat, int width, int height, int border, TypedData data, int srcOffset, [ int? srcLengthOverride, ]);

  /// Declared by `dart:web_gl`. Use `void compressedTexImage2D3(int target, int level, int internalformat, int width, int height, int border, int imageSize, int offset,);` on `RenderingContext2`.
  void compressedTexImage2D3(int target, int level, int internalformat, int width, int height, int border, int imageSize, int offset,);

  /// Declared by `dart:web_gl`. Use `void compressedTexImage3D(int target, int level, int internalformat, int width, int height, int depth, int border, TypedData data, [ int? srcOffset, int? srcLengthOverride, ]);` on `RenderingContext2`.
  void compressedTexImage3D(int target, int level, int internalformat, int width, int height, int depth, int border, TypedData data, [ int? srcOffset, int? srcLengthOverride, ]);

  /// Declared by `dart:web_gl`. Use `void compressedTexImage3D2(int target, int level, int internalformat, int width, int height, int depth, int border, int imageSize, int offset,);` on `RenderingContext2`.
  void compressedTexImage3D2(int target, int level, int internalformat, int width, int height, int depth, int border, int imageSize, int offset,);

  /// Declared by `dart:web_gl`. Use `void compressedTexSubImage2D(int target, int level, int xoffset, int yoffset, int width, int height, int format, TypedData data,);` on `RenderingContext2`.
  void compressedTexSubImage2D(int target, int level, int xoffset, int yoffset, int width, int height, int format, TypedData data,);

  /// Declared by `dart:web_gl`. Use `void compressedTexSubImage2D2(int target, int level, int xoffset, int yoffset, int width, int height, int format, TypedData data, int srcOffset, [ int? srcLengthOverride, ]);` on `RenderingContext2`.
  void compressedTexSubImage2D2(int target, int level, int xoffset, int yoffset, int width, int height, int format, TypedData data, int srcOffset, [ int? srcLengthOverride, ]);

  /// Declared by `dart:web_gl`. Use `void compressedTexSubImage2D3(int target, int level, int xoffset, int yoffset, int width, int height, int format, int imageSize, int offset,);` on `RenderingContext2`.
  void compressedTexSubImage2D3(int target, int level, int xoffset, int yoffset, int width, int height, int format, int imageSize, int offset,);

  /// Declared by `dart:web_gl`. Use `void compressedTexSubImage3D(int target, int level, int xoffset, int yoffset, int zoffset, int width, int height, int depth, int format, TypedData data, [ int? srcOffset, int? srcLengthOverride, ]);` on `RenderingContext2`.
  void compressedTexSubImage3D(int target, int level, int xoffset, int yoffset, int zoffset, int width, int height, int depth, int format, TypedData data, [ int? srcOffset, int? srcLengthOverride, ]);

  /// Declared by `dart:web_gl`. Use `void compressedTexSubImage3D2(int target, int level, int xoffset, int yoffset, int zoffset, int width, int height, int depth, int format, int imageSize, int offset,);` on `RenderingContext2`.
  void compressedTexSubImage3D2(int target, int level, int xoffset, int yoffset, int zoffset, int width, int height, int depth, int format, int imageSize, int offset,);

  /// Declared by `dart:web_gl`. Use `void copyBufferSubData(int readTarget, int writeTarget, int readOffset, int writeOffset, int size,);` on `RenderingContext2`.
  void copyBufferSubData(int readTarget, int writeTarget, int readOffset, int writeOffset, int size,);

  /// Declared by `dart:web_gl`. Use `void copyTexImage2D(int target, int level, int internalformat, int x, int y, int width, int height, int border,);` on `RenderingContext2`.
  void copyTexImage2D(int target, int level, int internalformat, int x, int y, int width, int height, int border,);

  /// Declared by `dart:web_gl`. Use `void copyTexSubImage2D(int target, int level, int xoffset, int yoffset, int x, int y, int width, int height,);` on `RenderingContext2`.
  void copyTexSubImage2D(int target, int level, int xoffset, int yoffset, int x, int y, int width, int height,);

  /// Declared by `dart:web_gl`. Use `void copyTexSubImage3D(int target, int level, int xoffset, int yoffset, int zoffset, int x, int y, int width, int height,);` on `RenderingContext2`.
  void copyTexSubImage3D(int target, int level, int xoffset, int yoffset, int zoffset, int x, int y, int width, int height,);

  /// Declared by `dart:web_gl`. Use `Buffer createBuffer();` on `RenderingContext2`.
  Buffer createBuffer();

  /// Declared by `dart:web_gl`. Use `Framebuffer createFramebuffer();` on `RenderingContext2`.
  Framebuffer createFramebuffer();

  /// Declared by `dart:web_gl`. Use `Program createProgram();` on `RenderingContext2`.
  Program createProgram();

  /// Declared by `dart:web_gl`. Use `Query? createQuery();` on `RenderingContext2`.
  Query? createQuery();

  /// Declared by `dart:web_gl`. Use `Renderbuffer createRenderbuffer();` on `RenderingContext2`.
  Renderbuffer createRenderbuffer();

  /// Declared by `dart:web_gl`. Use `Sampler? createSampler();` on `RenderingContext2`.
  Sampler? createSampler();

  /// Declared by `dart:web_gl`. Use `Shader createShader(int type);` on `RenderingContext2`.
  Shader createShader(int type);

  /// Declared by `dart:web_gl`. Use `Texture createTexture();` on `RenderingContext2`.
  Texture createTexture();

  /// Declared by `dart:web_gl`. Use `TransformFeedback? createTransformFeedback();` on `RenderingContext2`.
  TransformFeedback? createTransformFeedback();

  /// Declared by `dart:web_gl`. Use `VertexArrayObject? createVertexArray();` on `RenderingContext2`.
  VertexArrayObject? createVertexArray();

  /// Declared by `dart:web_gl`. Use `void cullFace(int mode);` on `RenderingContext2`.
  void cullFace(int mode);

  /// Declared by `dart:web_gl`. Use `void deleteBuffer(Buffer? buffer);` on `RenderingContext2`.
  void deleteBuffer(Buffer? buffer);

  /// Declared by `dart:web_gl`. Use `void deleteFramebuffer(Framebuffer? framebuffer);` on `RenderingContext2`.
  void deleteFramebuffer(Framebuffer? framebuffer);

  /// Declared by `dart:web_gl`. Use `void deleteProgram(Program? program);` on `RenderingContext2`.
  void deleteProgram(Program? program);

  /// Declared by `dart:web_gl`. Use `void deleteQuery(Query? query);` on `RenderingContext2`.
  void deleteQuery(Query? query);

  /// Declared by `dart:web_gl`. Use `void deleteRenderbuffer(Renderbuffer? renderbuffer);` on `RenderingContext2`.
  void deleteRenderbuffer(Renderbuffer? renderbuffer);

  /// Declared by `dart:web_gl`. Use `void deleteSampler(Sampler? sampler);` on `RenderingContext2`.
  void deleteSampler(Sampler? sampler);

  /// Declared by `dart:web_gl`. Use `void deleteShader(Shader? shader);` on `RenderingContext2`.
  void deleteShader(Shader? shader);

  /// Declared by `dart:web_gl`. Use `void deleteSync(Sync? sync);` on `RenderingContext2`.
  void deleteSync(Sync? sync);

  /// Declared by `dart:web_gl`. Use `void deleteTexture(Texture? texture);` on `RenderingContext2`.
  void deleteTexture(Texture? texture);

  /// Declared by `dart:web_gl`. Use `void deleteTransformFeedback(TransformFeedback? feedback);` on `RenderingContext2`.
  void deleteTransformFeedback(TransformFeedback? feedback);

  /// Declared by `dart:web_gl`. Use `void deleteVertexArray(VertexArrayObject? vertexArray);` on `RenderingContext2`.
  void deleteVertexArray(VertexArrayObject? vertexArray);

  /// Declared by `dart:web_gl`. Use `void depthFunc(int func);` on `RenderingContext2`.
  void depthFunc(int func);

  /// Declared by `dart:web_gl`. Use `void depthMask(bool flag);` on `RenderingContext2`.
  void depthMask(bool flag);

  /// Declared by `dart:web_gl`. Use `void depthRange(num zNear, num zFar);` on `RenderingContext2`.
  void depthRange(num zNear, num zFar);

  /// Declared by `dart:web_gl`. Use `void detachShader(Program program, Shader shader);` on `RenderingContext2`.
  void detachShader(Program program, Shader shader);

  /// Declared by `dart:web_gl`. Use `void disable(int cap);` on `RenderingContext2`.
  void disable(int cap);

  /// Declared by `dart:web_gl`. Use `void disableVertexAttribArray(int index);` on `RenderingContext2`.
  void disableVertexAttribArray(int index);

  /// Declared by `dart:web_gl`. Use `void drawArrays(int mode, int first, int count);` on `RenderingContext2`.
  void drawArrays(int mode, int first, int count);

  /// Declared by `dart:web_gl`. Use `void drawArraysInstanced(int mode, int first, int count, int instanceCount,);` on `RenderingContext2`.
  void drawArraysInstanced(int mode, int first, int count, int instanceCount,);

  /// Declared by `dart:web_gl`. Use `void drawBuffers(List<int> buffers);` on `RenderingContext2`.
  void drawBuffers(List<int> buffers);

  /// Declared by `dart:web_gl`. Use `void drawElements(int mode, int count, int type, int offset,);` on `RenderingContext2`.
  void drawElements(int mode, int count, int type, int offset,);

  /// Declared by `dart:web_gl`. Use `void drawElementsInstanced(int mode, int count, int type, int offset, int instanceCount,);` on `RenderingContext2`.
  void drawElementsInstanced(int mode, int count, int type, int offset, int instanceCount,);

  /// Declared by `dart:web_gl`. Use `void drawRangeElements(int mode, int start, int end, int count, int type, int offset,);` on `RenderingContext2`.
  void drawRangeElements(int mode, int start, int end, int count, int type, int offset,);

  /// Declared by `dart:web_gl`. Use `int? drawingBufferHeight;` on `RenderingContext2`.
  int? drawingBufferHeight;

  /// Declared by `dart:web_gl`. Use `int? drawingBufferWidth;` on `RenderingContext2`.
  int? drawingBufferWidth;

  /// Declared by `dart:web_gl`. Use `void enable(int cap);` on `RenderingContext2`.
  void enable(int cap);

  /// Declared by `dart:web_gl`. Use `void enableVertexAttribArray(int index);` on `RenderingContext2`.
  void enableVertexAttribArray(int index);

  /// Declared by `dart:web_gl`. Use `void endQuery(int target);` on `RenderingContext2`.
  void endQuery(int target);

  /// Declared by `dart:web_gl`. Use `void endTransformFeedback();` on `RenderingContext2`.
  void endTransformFeedback();

  /// Declared by `dart:web_gl`. Use `Sync? fenceSync(int condition, int flags);` on `RenderingContext2`.
  Sync? fenceSync(int condition, int flags);

  /// Declared by `dart:web_gl`. Use `void finish();` on `RenderingContext2`.
  void finish();

  /// Declared by `dart:web_gl`. Use `void flush();` on `RenderingContext2`.
  void flush();

  /// Declared by `dart:web_gl`. Use `void framebufferRenderbuffer(int target, int attachment, int renderbuffertarget, Renderbuffer? renderbuffer,);` on `RenderingContext2`.
  void framebufferRenderbuffer(int target, int attachment, int renderbuffertarget, Renderbuffer? renderbuffer,);

  /// Declared by `dart:web_gl`. Use `void framebufferTexture2D(int target, int attachment, int textarget, Texture? texture, int level,);` on `RenderingContext2`.
  void framebufferTexture2D(int target, int attachment, int textarget, Texture? texture, int level,);

  /// Declared by `dart:web_gl`. Use `void framebufferTextureLayer(int target, int attachment, Texture? texture, int level, int layer,);` on `RenderingContext2`.
  void framebufferTextureLayer(int target, int attachment, Texture? texture, int level, int layer,);

  /// Declared by `dart:web_gl`. Use `void frontFace(int mode);` on `RenderingContext2`.
  void frontFace(int mode);

  /// Declared by `dart:web_gl`. Use `void generateMipmap(int target);` on `RenderingContext2`.
  void generateMipmap(int target);

  /// Declared by `dart:web_gl`. Use `ActiveInfo getActiveAttrib(Program program, int index);` on `RenderingContext2`.
  ActiveInfo getActiveAttrib(Program program, int index);

  /// Declared by `dart:web_gl`. Use `ActiveInfo getActiveUniform(Program program, int index);` on `RenderingContext2`.
  ActiveInfo getActiveUniform(Program program, int index);

  /// Declared by `dart:web_gl`. Use `String? getActiveUniformBlockName(Program program, int uniformBlockIndex);` on `RenderingContext2`.
  String? getActiveUniformBlockName(Program program, int uniformBlockIndex);

  /// Declared by `dart:web_gl`. Use `Object? getActiveUniformBlockParameter(Program program, int uniformBlockIndex, int pname);` on `RenderingContext2`.
  Object? getActiveUniformBlockParameter(Program program, int uniformBlockIndex, int pname);

  /// Declared by `dart:web_gl`. Use `Object? getActiveUniforms(Program program, List<int> uniformIndices, int pname);` on `RenderingContext2`.
  Object? getActiveUniforms(Program program, List<int> uniformIndices, int pname);

  /// Declared by `dart:web_gl`. Use `List<Shader>? getAttachedShaders(Program program);` on `RenderingContext2`.
  List<Shader>? getAttachedShaders(Program program);

  /// Declared by `dart:web_gl`. Use `int getAttribLocation(Program program, String name);` on `RenderingContext2`.
  int getAttribLocation(Program program, String name);

  /// Declared by `dart:web_gl`. Use `Object? getBufferParameter(int target, int pname);` on `RenderingContext2`.
  Object? getBufferParameter(int target, int pname);

  /// Declared by `dart:web_gl`. Use `void getBufferSubData(int target, int srcByteOffset, TypedData dstData, [ int? dstOffset, int? length, ]);` on `RenderingContext2`.
  void getBufferSubData(int target, int srcByteOffset, TypedData dstData, [ int? dstOffset, int? length, ]);

  /// Declared by `dart:web_gl`. Use `Map? getContextAttributes();` on `RenderingContext2`.
  Map? getContextAttributes();

  /// Declared by `dart:web_gl`. Use `int getError();` on `RenderingContext2`.
  int getError();

  /// Declared by `dart:web_gl`. Use `Object? getExtension(String name);` on `RenderingContext2`.
  Object? getExtension(String name);

  /// Declared by `dart:web_gl`. Use `int getFragDataLocation(Program program, String name);` on `RenderingContext2`.
  int getFragDataLocation(Program program, String name);

  /// Declared by `dart:web_gl`. Use `Object? getFramebufferAttachmentParameter(int target, int attachment, int pname);` on `RenderingContext2`.
  Object? getFramebufferAttachmentParameter(int target, int attachment, int pname);

  /// Declared by `dart:web_gl`. Use `Object? getIndexedParameter(int target, int index);` on `RenderingContext2`.
  Object? getIndexedParameter(int target, int index);

  /// Declared by `dart:web_gl`. Use `Object? getInternalformatParameter(int target, int internalformat, int pname);` on `RenderingContext2`.
  Object? getInternalformatParameter(int target, int internalformat, int pname);

  /// Declared by `dart:web_gl`. Use `Object? getParameter(int pname);` on `RenderingContext2`.
  Object? getParameter(int pname);

  /// Declared by `dart:web_gl`. Use `String? getProgramInfoLog(Program program);` on `RenderingContext2`.
  String? getProgramInfoLog(Program program);

  /// Declared by `dart:web_gl`. Use `Object? getProgramParameter(Program program, int pname);` on `RenderingContext2`.
  Object? getProgramParameter(Program program, int pname);

  /// Declared by `dart:web_gl`. Use `Object? getQuery(int target, int pname);` on `RenderingContext2`.
  Object? getQuery(int target, int pname);

  /// Declared by `dart:web_gl`. Use `Object? getQueryParameter(Query query, int pname);` on `RenderingContext2`.
  Object? getQueryParameter(Query query, int pname);

  /// Declared by `dart:web_gl`. Use `Object? getRenderbufferParameter(int target, int pname);` on `RenderingContext2`.
  Object? getRenderbufferParameter(int target, int pname);

  /// Declared by `dart:web_gl`. Use `Object? getSamplerParameter(Sampler sampler, int pname);` on `RenderingContext2`.
  Object? getSamplerParameter(Sampler sampler, int pname);

  /// Declared by `dart:web_gl`. Use `String? getShaderInfoLog(Shader shader);` on `RenderingContext2`.
  String? getShaderInfoLog(Shader shader);

  /// Declared by `dart:web_gl`. Use `Object? getShaderParameter(Shader shader, int pname);` on `RenderingContext2`.
  Object? getShaderParameter(Shader shader, int pname);

  /// Declared by `dart:web_gl`. Use `ShaderPrecisionFormat getShaderPrecisionFormat(int shadertype, int precisiontype);` on `RenderingContext2`.
  ShaderPrecisionFormat getShaderPrecisionFormat(int shadertype, int precisiontype);

  /// Declared by `dart:web_gl`. Use `String? getShaderSource(Shader shader);` on `RenderingContext2`.
  String? getShaderSource(Shader shader);

  /// Declared by `dart:web_gl`. Use `List<String>? getSupportedExtensions();` on `RenderingContext2`.
  List<String>? getSupportedExtensions();

  /// Declared by `dart:web_gl`. Use `Object? getSyncParameter(Sync sync, int pname);` on `RenderingContext2`.
  Object? getSyncParameter(Sync sync, int pname);

  /// Declared by `dart:web_gl`. Use `Object? getTexParameter(int target, int pname);` on `RenderingContext2`.
  Object? getTexParameter(int target, int pname);

  /// Declared by `dart:web_gl`. Use `ActiveInfo? getTransformFeedbackVarying(Program program, int index);` on `RenderingContext2`.
  ActiveInfo? getTransformFeedbackVarying(Program program, int index);

  /// Declared by `dart:web_gl`. Use `Object? getUniform(Program program, UniformLocation location);` on `RenderingContext2`.
  Object? getUniform(Program program, UniformLocation location);

  /// Declared by `dart:web_gl`. Use `int getUniformBlockIndex(Program program, String uniformBlockName);` on `RenderingContext2`.
  int getUniformBlockIndex(Program program, String uniformBlockName);

  /// Declared by `dart:web_gl`. Use `List<int>? getUniformIndices(Program program, List<String> uniformNames);` on `RenderingContext2`.
  List<int>? getUniformIndices(Program program, List<String> uniformNames);

  /// Declared by `dart:web_gl`. Use `UniformLocation getUniformLocation(Program program, String name);` on `RenderingContext2`.
  UniformLocation getUniformLocation(Program program, String name);

  /// Declared by `dart:web_gl`. Use `Object? getVertexAttrib(int index, int pname);` on `RenderingContext2`.
  Object? getVertexAttrib(int index, int pname);

  /// Declared by `dart:web_gl`. Use `int getVertexAttribOffset(int index, int pname);` on `RenderingContext2`.
  int getVertexAttribOffset(int index, int pname);

  /// Declared by `dart:web_gl`. Use `void hint(int target, int mode);` on `RenderingContext2`.
  void hint(int target, int mode);

  /// Declared by `dart:web_gl`. Use `void invalidateFramebuffer(int target, List<int> attachments);` on `RenderingContext2`.
  void invalidateFramebuffer(int target, List<int> attachments);

  /// Declared by `dart:web_gl`. Use `void invalidateSubFramebuffer(int target, List<int> attachments, int x, int y, int width, int height,);` on `RenderingContext2`.
  void invalidateSubFramebuffer(int target, List<int> attachments, int x, int y, int width, int height,);

  /// Declared by `dart:web_gl`. Use `bool isBuffer(Buffer? buffer);` on `RenderingContext2`.
  bool isBuffer(Buffer? buffer);

  /// Declared by `dart:web_gl`. Use `bool isContextLost();` on `RenderingContext2`.
  bool isContextLost();

  /// Declared by `dart:web_gl`. Use `bool isEnabled(int cap);` on `RenderingContext2`.
  bool isEnabled(int cap);

  /// Declared by `dart:web_gl`. Use `bool isFramebuffer(Framebuffer? framebuffer);` on `RenderingContext2`.
  bool isFramebuffer(Framebuffer? framebuffer);

  /// Declared by `dart:web_gl`. Use `bool isProgram(Program? program);` on `RenderingContext2`.
  bool isProgram(Program? program);

  /// Declared by `dart:web_gl`. Use `bool isQuery(Query? query);` on `RenderingContext2`.
  bool isQuery(Query? query);

  /// Declared by `dart:web_gl`. Use `bool isRenderbuffer(Renderbuffer? renderbuffer);` on `RenderingContext2`.
  bool isRenderbuffer(Renderbuffer? renderbuffer);

  /// Declared by `dart:web_gl`. Use `bool isSampler(Sampler? sampler);` on `RenderingContext2`.
  bool isSampler(Sampler? sampler);

  /// Declared by `dart:web_gl`. Use `bool isShader(Shader? shader);` on `RenderingContext2`.
  bool isShader(Shader? shader);

  /// Declared by `dart:web_gl`. Use `bool isSync(Sync? sync);` on `RenderingContext2`.
  bool isSync(Sync? sync);

  /// Declared by `dart:web_gl`. Use `bool isTexture(Texture? texture);` on `RenderingContext2`.
  bool isTexture(Texture? texture);

  /// Declared by `dart:web_gl`. Use `bool isTransformFeedback(TransformFeedback? feedback);` on `RenderingContext2`.
  bool isTransformFeedback(TransformFeedback? feedback);

  /// Declared by `dart:web_gl`. Use `bool isVertexArray(VertexArrayObject? vertexArray);` on `RenderingContext2`.
  bool isVertexArray(VertexArrayObject? vertexArray);

  /// Declared by `dart:web_gl`. Use `void lineWidth(num width);` on `RenderingContext2`.
  void lineWidth(num width);

  /// Declared by `dart:web_gl`. Use `void linkProgram(Program program);` on `RenderingContext2`.
  void linkProgram(Program program);

  /// Declared by `dart:web_gl`. Use `void pauseTransformFeedback();` on `RenderingContext2`.
  void pauseTransformFeedback();

  /// Declared by `dart:web_gl`. Use `void pixelStorei(int pname, int param);` on `RenderingContext2`.
  void pixelStorei(int pname, int param);

  /// Declared by `dart:web_gl`. Use `void polygonOffset(num factor, num units);` on `RenderingContext2`.
  void polygonOffset(num factor, num units);

  /// Declared by `dart:web_gl`. Use `void readBuffer(int mode);` on `RenderingContext2`.
  void readBuffer(int mode);

  /// Declared by `dart:web_gl`. Use `void readPixels(int x, int y, int width, int height, int format, int type, TypedData pixels,);` on `RenderingContext2`.
  void readPixels(int x, int y, int width, int height, int format, int type, TypedData pixels,);

  /// Declared by `dart:web_gl`. Use `void readPixels2(int x, int y, int width, int height, int format, int type, dynamic dstData_OR_offset, [ int? offset, ]);` on `RenderingContext2`.
  void readPixels2(int x, int y, int width, int height, int format, int type, dynamic dstData_OR_offset, [ int? offset, ]);

  /// Declared by `dart:web_gl`. Use `void renderbufferStorage(int target, int internalformat, int width, int height,);` on `RenderingContext2`.
  void renderbufferStorage(int target, int internalformat, int width, int height,);

  /// Declared by `dart:web_gl`. Use `void renderbufferStorageMultisample(int target, int samples, int internalformat, int width, int height,);` on `RenderingContext2`.
  void renderbufferStorageMultisample(int target, int samples, int internalformat, int width, int height,);

  /// Declared by `dart:web_gl`. Use `void resumeTransformFeedback();` on `RenderingContext2`.
  void resumeTransformFeedback();

  /// Declared by `dart:web_gl`. Use `void sampleCoverage(num value, bool invert);` on `RenderingContext2`.
  void sampleCoverage(num value, bool invert);

  /// Declared by `dart:web_gl`. Use `void samplerParameterf(Sampler sampler, int pname, num param);` on `RenderingContext2`.
  void samplerParameterf(Sampler sampler, int pname, num param);

  /// Declared by `dart:web_gl`. Use `void samplerParameteri(Sampler sampler, int pname, int param);` on `RenderingContext2`.
  void samplerParameteri(Sampler sampler, int pname, int param);

  /// Declared by `dart:web_gl`. Use `void scissor(int x, int y, int width, int height,);` on `RenderingContext2`.
  void scissor(int x, int y, int width, int height,);

  /// Declared by `dart:web_gl`. Use `void shaderSource(Shader shader, String string);` on `RenderingContext2`.
  void shaderSource(Shader shader, String string);

  /// Declared by `dart:web_gl`. Use `void stencilFunc(int func, int ref, int mask);` on `RenderingContext2`.
  void stencilFunc(int func, int ref, int mask);

  /// Declared by `dart:web_gl`. Use `void stencilFuncSeparate(int face, int func, int ref, int mask,);` on `RenderingContext2`.
  void stencilFuncSeparate(int face, int func, int ref, int mask,);

  /// Declared by `dart:web_gl`. Use `void stencilMask(int mask);` on `RenderingContext2`.
  void stencilMask(int mask);

  /// Declared by `dart:web_gl`. Use `void stencilMaskSeparate(int face, int mask);` on `RenderingContext2`.
  void stencilMaskSeparate(int face, int mask);

  /// Declared by `dart:web_gl`. Use `void stencilOp(int fail, int zfail, int zpass);` on `RenderingContext2`.
  void stencilOp(int fail, int zfail, int zpass);

  /// Declared by `dart:web_gl`. Use `void stencilOpSeparate(int face, int fail, int zfail, int zpass,);` on `RenderingContext2`.
  void stencilOpSeparate(int face, int fail, int zfail, int zpass,);

  /// Declared by `dart:web_gl`. Use `void texImage2D(int target, int level, int internalformat, int format_OR_width, int height_OR_type, dynamic bitmap_OR_border_OR_canvas_OR_image_OR_pixels_OR_video, [ int? format, int? type, TypedData? pixels, ]);` on `RenderingContext2`.
  void texImage2D(int target, int level, int internalformat, int format_OR_width, int height_OR_type, dynamic bitmap_OR_border_OR_canvas_OR_image_OR_pixels_OR_video, [ int? format, int? type, TypedData? pixels, ]);

  /// Declared by `dart:web_gl`. Use `void texImage2D2(int target, int level, int internalformat, int width, int height, int border, int format, int type, dynamic bitmap_OR_canvas_OR_data_OR_image_OR_offset_OR_srcData_OR_video, [ int? srcOffset, ]);` on `RenderingContext2`.
  void texImage2D2(int target, int level, int internalformat, int width, int height, int border, int format, int type, dynamic bitmap_OR_canvas_OR_data_OR_image_OR_offset_OR_srcData_OR_video, [ int? srcOffset, ]);

  /// Declared by `dart:web_gl`. Use `void texImage3D(int target, int level, int internalformat, int width, int height, int depth, int border, int format, int type, dynamic bitmap_OR_canvas_OR_data_OR_image_OR_offset_OR_pixels_OR_video, [ int? srcOffset, ]);` on `RenderingContext2`.
  void texImage3D(int target, int level, int internalformat, int width, int height, int depth, int border, int format, int type, dynamic bitmap_OR_canvas_OR_data_OR_image_OR_offset_OR_pixels_OR_video, [ int? srcOffset, ]);

  /// Declared by `dart:web_gl`. Use `void texParameterf(int target, int pname, num param);` on `RenderingContext2`.
  void texParameterf(int target, int pname, num param);

  /// Declared by `dart:web_gl`. Use `void texParameteri(int target, int pname, int param);` on `RenderingContext2`.
  void texParameteri(int target, int pname, int param);

  /// Declared by `dart:web_gl`. Use `void texStorage2D(int target, int levels, int internalformat, int width, int height,);` on `RenderingContext2`.
  void texStorage2D(int target, int levels, int internalformat, int width, int height,);

  /// Declared by `dart:web_gl`. Use `void texStorage3D(int target, int levels, int internalformat, int width, int height, int depth,);` on `RenderingContext2`.
  void texStorage3D(int target, int levels, int internalformat, int width, int height, int depth,);

  /// Declared by `dart:web_gl`. Use `void texSubImage2D(int target, int level, int xoffset, int yoffset, int format_OR_width, int height_OR_type, dynamic bitmap_OR_canvas_OR_format_OR_image_OR_pixels_OR_video, [ int? type, TypedData? pixels, ]);` on `RenderingContext2`.
  void texSubImage2D(int target, int level, int xoffset, int yoffset, int format_OR_width, int height_OR_type, dynamic bitmap_OR_canvas_OR_format_OR_image_OR_pixels_OR_video, [ int? type, TypedData? pixels, ]);

  /// Declared by `dart:web_gl`. Use `void texSubImage2D2(int target, int level, int xoffset, int yoffset, int width, int height, int format, int type, dynamic bitmap_OR_canvas_OR_data_OR_image_OR_offset_OR_srcData_OR_video, [ int? srcOffset, ]);` on `RenderingContext2`.
  void texSubImage2D2(int target, int level, int xoffset, int yoffset, int width, int height, int format, int type, dynamic bitmap_OR_canvas_OR_data_OR_image_OR_offset_OR_srcData_OR_video, [ int? srcOffset, ]);

  /// Declared by `dart:web_gl`. Use `void texSubImage3D(int target, int level, int xoffset, int yoffset, int zoffset, int width, int height, int depth, int format, int type, dynamic bitmap_OR_canvas_OR_data_OR_image_OR_offset_OR_pixels_OR_video, [ int? srcOffset, ]);` on `RenderingContext2`.
  void texSubImage3D(int target, int level, int xoffset, int yoffset, int zoffset, int width, int height, int depth, int format, int type, dynamic bitmap_OR_canvas_OR_data_OR_image_OR_offset_OR_pixels_OR_video, [ int? srcOffset, ]);

  /// Declared by `dart:web_gl`. Use `void transformFeedbackVaryings(Program program, List<String> varyings, int bufferMode);` on `RenderingContext2`.
  void transformFeedbackVaryings(Program program, List<String> varyings, int bufferMode);

  /// Declared by `dart:web_gl`. Use `void uniform1f(UniformLocation? location, num x);` on `RenderingContext2`.
  void uniform1f(UniformLocation? location, num x);

  /// Declared by `dart:web_gl`. Use `void uniform1fv(UniformLocation? location, dynamic v);` on `RenderingContext2`.
  void uniform1fv(UniformLocation? location, dynamic v);

  /// Declared by `dart:web_gl`. Use `void uniform1fv2(UniformLocation? location, dynamic v, int srcOffset, [ int? srcLength, ]);` on `RenderingContext2`.
  void uniform1fv2(UniformLocation? location, dynamic v, int srcOffset, [ int? srcLength, ]);

  /// Declared by `dart:web_gl`. Use `void uniform1i(UniformLocation? location, int x);` on `RenderingContext2`.
  void uniform1i(UniformLocation? location, int x);

  /// Declared by `dart:web_gl`. Use `void uniform1iv(UniformLocation? location, dynamic v);` on `RenderingContext2`.
  void uniform1iv(UniformLocation? location, dynamic v);

  /// Declared by `dart:web_gl`. Use `void uniform1iv2(UniformLocation? location, dynamic v, int srcOffset, [ int? srcLength, ]);` on `RenderingContext2`.
  void uniform1iv2(UniformLocation? location, dynamic v, int srcOffset, [ int? srcLength, ]);

  /// Declared by `dart:web_gl`. Use `void uniform1ui(UniformLocation? location, int v0);` on `RenderingContext2`.
  void uniform1ui(UniformLocation? location, int v0);

  /// Declared by `dart:web_gl`. Use `void uniform1uiv(UniformLocation? location, dynamic v, [ int? srcOffset, int? srcLength, ]);` on `RenderingContext2`.
  void uniform1uiv(UniformLocation? location, dynamic v, [ int? srcOffset, int? srcLength, ]);

  /// Declared by `dart:web_gl`. Use `void uniform2f(UniformLocation? location, num x, num y);` on `RenderingContext2`.
  void uniform2f(UniformLocation? location, num x, num y);

  /// Declared by `dart:web_gl`. Use `void uniform2fv(UniformLocation? location, dynamic v);` on `RenderingContext2`.
  void uniform2fv(UniformLocation? location, dynamic v);

  /// Declared by `dart:web_gl`. Use `void uniform2fv2(UniformLocation? location, dynamic v, int srcOffset, [ int? srcLength, ]);` on `RenderingContext2`.
  void uniform2fv2(UniformLocation? location, dynamic v, int srcOffset, [ int? srcLength, ]);

  /// Declared by `dart:web_gl`. Use `void uniform2i(UniformLocation? location, int x, int y);` on `RenderingContext2`.
  void uniform2i(UniformLocation? location, int x, int y);

  /// Declared by `dart:web_gl`. Use `void uniform2iv(UniformLocation? location, dynamic v);` on `RenderingContext2`.
  void uniform2iv(UniformLocation? location, dynamic v);

  /// Declared by `dart:web_gl`. Use `void uniform2iv2(UniformLocation? location, dynamic v, int srcOffset, [ int? srcLength, ]);` on `RenderingContext2`.
  void uniform2iv2(UniformLocation? location, dynamic v, int srcOffset, [ int? srcLength, ]);

  /// Declared by `dart:web_gl`. Use `void uniform2ui(UniformLocation? location, int v0, int v1);` on `RenderingContext2`.
  void uniform2ui(UniformLocation? location, int v0, int v1);

  /// Declared by `dart:web_gl`. Use `void uniform2uiv(UniformLocation? location, dynamic v, [ int? srcOffset, int? srcLength, ]);` on `RenderingContext2`.
  void uniform2uiv(UniformLocation? location, dynamic v, [ int? srcOffset, int? srcLength, ]);

  /// Declared by `dart:web_gl`. Use `void uniform3f(UniformLocation? location, num x, num y, num z,);` on `RenderingContext2`.
  void uniform3f(UniformLocation? location, num x, num y, num z,);

  /// Declared by `dart:web_gl`. Use `void uniform3fv(UniformLocation? location, dynamic v);` on `RenderingContext2`.
  void uniform3fv(UniformLocation? location, dynamic v);

  /// Declared by `dart:web_gl`. Use `void uniform3fv2(UniformLocation? location, dynamic v, int srcOffset, [ int? srcLength, ]);` on `RenderingContext2`.
  void uniform3fv2(UniformLocation? location, dynamic v, int srcOffset, [ int? srcLength, ]);

  /// Declared by `dart:web_gl`. Use `void uniform3i(UniformLocation? location, int x, int y, int z,);` on `RenderingContext2`.
  void uniform3i(UniformLocation? location, int x, int y, int z,);

  /// Declared by `dart:web_gl`. Use `void uniform3iv(UniformLocation? location, dynamic v);` on `RenderingContext2`.
  void uniform3iv(UniformLocation? location, dynamic v);

  /// Declared by `dart:web_gl`. Use `void uniform3iv2(UniformLocation? location, dynamic v, int srcOffset, [ int? srcLength, ]);` on `RenderingContext2`.
  void uniform3iv2(UniformLocation? location, dynamic v, int srcOffset, [ int? srcLength, ]);

  /// Declared by `dart:web_gl`. Use `void uniform3ui(UniformLocation? location, int v0, int v1, int v2,);` on `RenderingContext2`.
  void uniform3ui(UniformLocation? location, int v0, int v1, int v2,);

  /// Declared by `dart:web_gl`. Use `void uniform3uiv(UniformLocation? location, dynamic v, [ int? srcOffset, int? srcLength, ]);` on `RenderingContext2`.
  void uniform3uiv(UniformLocation? location, dynamic v, [ int? srcOffset, int? srcLength, ]);

  /// Declared by `dart:web_gl`. Use `void uniform4f(UniformLocation? location, num x, num y, num z, num w,);` on `RenderingContext2`.
  void uniform4f(UniformLocation? location, num x, num y, num z, num w,);

  /// Declared by `dart:web_gl`. Use `void uniform4fv(UniformLocation? location, dynamic v);` on `RenderingContext2`.
  void uniform4fv(UniformLocation? location, dynamic v);

  /// Declared by `dart:web_gl`. Use `void uniform4fv2(UniformLocation? location, dynamic v, int srcOffset, [ int? srcLength, ]);` on `RenderingContext2`.
  void uniform4fv2(UniformLocation? location, dynamic v, int srcOffset, [ int? srcLength, ]);

  /// Declared by `dart:web_gl`. Use `void uniform4i(UniformLocation? location, int x, int y, int z, int w,);` on `RenderingContext2`.
  void uniform4i(UniformLocation? location, int x, int y, int z, int w,);

  /// Declared by `dart:web_gl`. Use `void uniform4iv(UniformLocation? location, dynamic v);` on `RenderingContext2`.
  void uniform4iv(UniformLocation? location, dynamic v);

  /// Declared by `dart:web_gl`. Use `void uniform4iv2(UniformLocation? location, dynamic v, int srcOffset, [ int? srcLength, ]);` on `RenderingContext2`.
  void uniform4iv2(UniformLocation? location, dynamic v, int srcOffset, [ int? srcLength, ]);

  /// Declared by `dart:web_gl`. Use `void uniform4ui(UniformLocation? location, int v0, int v1, int v2, int v3,);` on `RenderingContext2`.
  void uniform4ui(UniformLocation? location, int v0, int v1, int v2, int v3,);

  /// Declared by `dart:web_gl`. Use `void uniform4uiv(UniformLocation? location, dynamic v, [ int? srcOffset, int? srcLength, ]);` on `RenderingContext2`.
  void uniform4uiv(UniformLocation? location, dynamic v, [ int? srcOffset, int? srcLength, ]);

  /// Declared by `dart:web_gl`. Use `void uniformBlockBinding(Program program, int uniformBlockIndex, int uniformBlockBinding);` on `RenderingContext2`.
  void uniformBlockBinding(Program program, int uniformBlockIndex, int uniformBlockBinding);

  /// Declared by `dart:web_gl`. Use `void uniformMatrix2fv(UniformLocation? location, bool transpose, dynamic array);` on `RenderingContext2`.
  void uniformMatrix2fv(UniformLocation? location, bool transpose, dynamic array);

  /// Declared by `dart:web_gl`. Use `void uniformMatrix2fv2(UniformLocation? location, bool transpose, dynamic array, int srcOffset, [ int? srcLength, ]);` on `RenderingContext2`.
  void uniformMatrix2fv2(UniformLocation? location, bool transpose, dynamic array, int srcOffset, [ int? srcLength, ]);

  /// Declared by `dart:web_gl`. Use `void uniformMatrix2x3fv(UniformLocation? location, bool transpose, dynamic value, [ int? srcOffset, int? srcLength, ]);` on `RenderingContext2`.
  void uniformMatrix2x3fv(UniformLocation? location, bool transpose, dynamic value, [ int? srcOffset, int? srcLength, ]);

  /// Declared by `dart:web_gl`. Use `void uniformMatrix2x4fv(UniformLocation? location, bool transpose, dynamic value, [ int? srcOffset, int? srcLength, ]);` on `RenderingContext2`.
  void uniformMatrix2x4fv(UniformLocation? location, bool transpose, dynamic value, [ int? srcOffset, int? srcLength, ]);

  /// Declared by `dart:web_gl`. Use `void uniformMatrix3fv(UniformLocation? location, bool transpose, dynamic array);` on `RenderingContext2`.
  void uniformMatrix3fv(UniformLocation? location, bool transpose, dynamic array);

  /// Declared by `dart:web_gl`. Use `void uniformMatrix3fv2(UniformLocation? location, bool transpose, dynamic array, int srcOffset, [ int? srcLength, ]);` on `RenderingContext2`.
  void uniformMatrix3fv2(UniformLocation? location, bool transpose, dynamic array, int srcOffset, [ int? srcLength, ]);

  /// Declared by `dart:web_gl`. Use `void uniformMatrix3x2fv(UniformLocation? location, bool transpose, dynamic value, [ int? srcOffset, int? srcLength, ]);` on `RenderingContext2`.
  void uniformMatrix3x2fv(UniformLocation? location, bool transpose, dynamic value, [ int? srcOffset, int? srcLength, ]);

  /// Declared by `dart:web_gl`. Use `void uniformMatrix3x4fv(UniformLocation? location, bool transpose, dynamic value, [ int? srcOffset, int? srcLength, ]);` on `RenderingContext2`.
  void uniformMatrix3x4fv(UniformLocation? location, bool transpose, dynamic value, [ int? srcOffset, int? srcLength, ]);

  /// Declared by `dart:web_gl`. Use `void uniformMatrix4fv(UniformLocation? location, bool transpose, dynamic array);` on `RenderingContext2`.
  void uniformMatrix4fv(UniformLocation? location, bool transpose, dynamic array);

  /// Declared by `dart:web_gl`. Use `void uniformMatrix4fv2(UniformLocation? location, bool transpose, dynamic array, int srcOffset, [ int? srcLength, ]);` on `RenderingContext2`.
  void uniformMatrix4fv2(UniformLocation? location, bool transpose, dynamic array, int srcOffset, [ int? srcLength, ]);

  /// Declared by `dart:web_gl`. Use `void uniformMatrix4x2fv(UniformLocation? location, bool transpose, dynamic value, [ int? srcOffset, int? srcLength, ]);` on `RenderingContext2`.
  void uniformMatrix4x2fv(UniformLocation? location, bool transpose, dynamic value, [ int? srcOffset, int? srcLength, ]);

  /// Declared by `dart:web_gl`. Use `void uniformMatrix4x3fv(UniformLocation? location, bool transpose, dynamic value, [ int? srcOffset, int? srcLength, ]);` on `RenderingContext2`.
  void uniformMatrix4x3fv(UniformLocation? location, bool transpose, dynamic value, [ int? srcOffset, int? srcLength, ]);

  /// Declared by `dart:web_gl`. Use `void useProgram(Program? program);` on `RenderingContext2`.
  void useProgram(Program? program);

  /// Declared by `dart:web_gl`. Use `void validateProgram(Program program);` on `RenderingContext2`.
  void validateProgram(Program program);

  /// Declared by `dart:web_gl`. Use `void vertexAttrib1f(int indx, num x);` on `RenderingContext2`.
  void vertexAttrib1f(int indx, num x);

  /// Declared by `dart:web_gl`. Use `void vertexAttrib1fv(int indx, dynamic values);` on `RenderingContext2`.
  void vertexAttrib1fv(int indx, dynamic values);

  /// Declared by `dart:web_gl`. Use `void vertexAttrib2f(int indx, num x, num y);` on `RenderingContext2`.
  void vertexAttrib2f(int indx, num x, num y);

  /// Declared by `dart:web_gl`. Use `void vertexAttrib2fv(int indx, dynamic values);` on `RenderingContext2`.
  void vertexAttrib2fv(int indx, dynamic values);

  /// Declared by `dart:web_gl`. Use `void vertexAttrib3f(int indx, num x, num y, num z,);` on `RenderingContext2`.
  void vertexAttrib3f(int indx, num x, num y, num z,);

  /// Declared by `dart:web_gl`. Use `void vertexAttrib3fv(int indx, dynamic values);` on `RenderingContext2`.
  void vertexAttrib3fv(int indx, dynamic values);

  /// Declared by `dart:web_gl`. Use `void vertexAttrib4f(int indx, num x, num y, num z, num w,);` on `RenderingContext2`.
  void vertexAttrib4f(int indx, num x, num y, num z, num w,);

  /// Declared by `dart:web_gl`. Use `void vertexAttrib4fv(int indx, dynamic values);` on `RenderingContext2`.
  void vertexAttrib4fv(int indx, dynamic values);

  /// Declared by `dart:web_gl`. Use `void vertexAttribDivisor(int index, int divisor);` on `RenderingContext2`.
  void vertexAttribDivisor(int index, int divisor);

  /// Declared by `dart:web_gl`. Use `void vertexAttribI4i(int index, int x, int y, int z, int w,);` on `RenderingContext2`.
  void vertexAttribI4i(int index, int x, int y, int z, int w,);

  /// Declared by `dart:web_gl`. Use `void vertexAttribI4iv(int index, dynamic v);` on `RenderingContext2`.
  void vertexAttribI4iv(int index, dynamic v);

  /// Declared by `dart:web_gl`. Use `void vertexAttribI4ui(int index, int x, int y, int z, int w,);` on `RenderingContext2`.
  void vertexAttribI4ui(int index, int x, int y, int z, int w,);

  /// Declared by `dart:web_gl`. Use `void vertexAttribI4uiv(int index, dynamic v);` on `RenderingContext2`.
  void vertexAttribI4uiv(int index, dynamic v);

  /// Declared by `dart:web_gl`. Use `void vertexAttribIPointer(int index, int size, int type, int stride, int offset,);` on `RenderingContext2`.
  void vertexAttribIPointer(int index, int size, int type, int stride, int offset,);

  /// Declared by `dart:web_gl`. Use `void vertexAttribPointer(int indx, int size, int type, bool normalized, int stride, int offset,);` on `RenderingContext2`.
  void vertexAttribPointer(int indx, int size, int type, bool normalized, int stride, int offset,);

  /// Declared by `dart:web_gl`. Use `void viewport(int x, int y, int width, int height,);` on `RenderingContext2`.
  void viewport(int x, int y, int width, int height,);

  /// Declared by `dart:web_gl`. Use `void waitSync(Sync sync, int flags, int timeout);` on `RenderingContext2`.
  void waitSync(Sync sync, int flags, int timeout);

}
