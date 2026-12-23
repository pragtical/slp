import 'dart:web_gl';

/// Amalgamation of the WebGL constants from the IDL interfaces in WebGLRenderingContextBase, WebGL2RenderingContextBase, & WebGLDrawBuffers. Because the RenderingContextBase interfaces are hidden they would be replicated in more than one class (e.g., RenderingContext and RenderingContext2) to prevent that duplication these 600+ constants are defined in one abstract class (WebGL).
class WebGL {

  /// Declared by `dart:web_gl`. Use `static const int ACTIVE_ATTRIBUTES;` on `WebGL`.
  static const int ACTIVE_ATTRIBUTES;

  /// Declared by `dart:web_gl`. Use `static const int ACTIVE_TEXTURE;` on `WebGL`.
  static const int ACTIVE_TEXTURE;

  /// Declared by `dart:web_gl`. Use `static const int ACTIVE_UNIFORMS;` on `WebGL`.
  static const int ACTIVE_UNIFORMS;

  /// Declared by `dart:web_gl`. Use `static const int ACTIVE_UNIFORM_BLOCKS;` on `WebGL`.
  static const int ACTIVE_UNIFORM_BLOCKS;

  /// Declared by `dart:web_gl`. Use `static const int ALIASED_LINE_WIDTH_RANGE;` on `WebGL`.
  static const int ALIASED_LINE_WIDTH_RANGE;

  /// Declared by `dart:web_gl`. Use `static const int ALIASED_POINT_SIZE_RANGE;` on `WebGL`.
  static const int ALIASED_POINT_SIZE_RANGE;

  /// Declared by `dart:web_gl`. Use `static const int ALPHA;` on `WebGL`.
  static const int ALPHA;

  /// Declared by `dart:web_gl`. Use `static const int ALPHA_BITS;` on `WebGL`.
  static const int ALPHA_BITS;

  /// Declared by `dart:web_gl`. Use `static const int ALREADY_SIGNALED;` on `WebGL`.
  static const int ALREADY_SIGNALED;

  /// Declared by `dart:web_gl`. Use `static const int ALWAYS;` on `WebGL`.
  static const int ALWAYS;

  /// Declared by `dart:web_gl`. Use `static const int ANY_SAMPLES_PASSED;` on `WebGL`.
  static const int ANY_SAMPLES_PASSED;

  /// Declared by `dart:web_gl`. Use `static const int ANY_SAMPLES_PASSED_CONSERVATIVE;` on `WebGL`.
  static const int ANY_SAMPLES_PASSED_CONSERVATIVE;

  /// Declared by `dart:web_gl`. Use `static const int ARRAY_BUFFER;` on `WebGL`.
  static const int ARRAY_BUFFER;

  /// Declared by `dart:web_gl`. Use `static const int ARRAY_BUFFER_BINDING;` on `WebGL`.
  static const int ARRAY_BUFFER_BINDING;

  /// Declared by `dart:web_gl`. Use `static const int ATTACHED_SHADERS;` on `WebGL`.
  static const int ATTACHED_SHADERS;

  /// Declared by `dart:web_gl`. Use `static const int BACK;` on `WebGL`.
  static const int BACK;

  /// Declared by `dart:web_gl`. Use `static const int BLEND;` on `WebGL`.
  static const int BLEND;

  /// Declared by `dart:web_gl`. Use `static const int BLEND_COLOR;` on `WebGL`.
  static const int BLEND_COLOR;

  /// Declared by `dart:web_gl`. Use `static const int BLEND_DST_ALPHA;` on `WebGL`.
  static const int BLEND_DST_ALPHA;

  /// Declared by `dart:web_gl`. Use `static const int BLEND_DST_RGB;` on `WebGL`.
  static const int BLEND_DST_RGB;

  /// Declared by `dart:web_gl`. Use `static const int BLEND_EQUATION;` on `WebGL`.
  static const int BLEND_EQUATION;

  /// Declared by `dart:web_gl`. Use `static const int BLEND_EQUATION_ALPHA;` on `WebGL`.
  static const int BLEND_EQUATION_ALPHA;

  /// Declared by `dart:web_gl`. Use `static const int BLEND_EQUATION_RGB;` on `WebGL`.
  static const int BLEND_EQUATION_RGB;

  /// Declared by `dart:web_gl`. Use `static const int BLEND_SRC_ALPHA;` on `WebGL`.
  static const int BLEND_SRC_ALPHA;

  /// Declared by `dart:web_gl`. Use `static const int BLEND_SRC_RGB;` on `WebGL`.
  static const int BLEND_SRC_RGB;

  /// Declared by `dart:web_gl`. Use `static const int BLUE_BITS;` on `WebGL`.
  static const int BLUE_BITS;

  /// Declared by `dart:web_gl`. Use `static const int BOOL;` on `WebGL`.
  static const int BOOL;

  /// Declared by `dart:web_gl`. Use `static const int BOOL_VEC2;` on `WebGL`.
  static const int BOOL_VEC2;

  /// Declared by `dart:web_gl`. Use `static const int BOOL_VEC3;` on `WebGL`.
  static const int BOOL_VEC3;

  /// Declared by `dart:web_gl`. Use `static const int BOOL_VEC4;` on `WebGL`.
  static const int BOOL_VEC4;

  /// Declared by `dart:web_gl`. Use `static const int BROWSER_DEFAULT_WEBGL;` on `WebGL`.
  static const int BROWSER_DEFAULT_WEBGL;

  /// Declared by `dart:web_gl`. Use `static const int BUFFER_SIZE;` on `WebGL`.
  static const int BUFFER_SIZE;

  /// Declared by `dart:web_gl`. Use `static const int BUFFER_USAGE;` on `WebGL`.
  static const int BUFFER_USAGE;

  /// Declared by `dart:web_gl`. Use `static const int BYTE;` on `WebGL`.
  static const int BYTE;

  /// Declared by `dart:web_gl`. Use `static const int CCW;` on `WebGL`.
  static const int CCW;

  /// Declared by `dart:web_gl`. Use `static const int CLAMP_TO_EDGE;` on `WebGL`.
  static const int CLAMP_TO_EDGE;

  /// Declared by `dart:web_gl`. Use `static const int COLOR;` on `WebGL`.
  static const int COLOR;

  /// Declared by `dart:web_gl`. Use `static const int COLOR_ATTACHMENT0;` on `WebGL`.
  static const int COLOR_ATTACHMENT0;

  /// Declared by `dart:web_gl`. Use `static const int COLOR_ATTACHMENT0_WEBGL;` on `WebGL`.
  static const int COLOR_ATTACHMENT0_WEBGL;

  /// Declared by `dart:web_gl`. Use `static const int COLOR_ATTACHMENT1;` on `WebGL`.
  static const int COLOR_ATTACHMENT1;

  /// Declared by `dart:web_gl`. Use `static const int COLOR_ATTACHMENT1_WEBGL;` on `WebGL`.
  static const int COLOR_ATTACHMENT1_WEBGL;

  /// Declared by `dart:web_gl`. Use `static const int COLOR_ATTACHMENT2;` on `WebGL`.
  static const int COLOR_ATTACHMENT2;

  /// Declared by `dart:web_gl`. Use `static const int COLOR_ATTACHMENT2_WEBGL;` on `WebGL`.
  static const int COLOR_ATTACHMENT2_WEBGL;

  /// Declared by `dart:web_gl`. Use `static const int COLOR_ATTACHMENT3;` on `WebGL`.
  static const int COLOR_ATTACHMENT3;

  /// Declared by `dart:web_gl`. Use `static const int COLOR_ATTACHMENT3_WEBGL;` on `WebGL`.
  static const int COLOR_ATTACHMENT3_WEBGL;

  /// Declared by `dart:web_gl`. Use `static const int COLOR_ATTACHMENT4;` on `WebGL`.
  static const int COLOR_ATTACHMENT4;

  /// Declared by `dart:web_gl`. Use `static const int COLOR_ATTACHMENT4_WEBGL;` on `WebGL`.
  static const int COLOR_ATTACHMENT4_WEBGL;

  /// Declared by `dart:web_gl`. Use `static const int COLOR_ATTACHMENT5;` on `WebGL`.
  static const int COLOR_ATTACHMENT5;

  /// Declared by `dart:web_gl`. Use `static const int COLOR_ATTACHMENT5_WEBGL;` on `WebGL`.
  static const int COLOR_ATTACHMENT5_WEBGL;

  /// Declared by `dart:web_gl`. Use `static const int COLOR_ATTACHMENT6;` on `WebGL`.
  static const int COLOR_ATTACHMENT6;

  /// Declared by `dart:web_gl`. Use `static const int COLOR_ATTACHMENT6_WEBGL;` on `WebGL`.
  static const int COLOR_ATTACHMENT6_WEBGL;

  /// Declared by `dart:web_gl`. Use `static const int COLOR_ATTACHMENT7;` on `WebGL`.
  static const int COLOR_ATTACHMENT7;

  /// Declared by `dart:web_gl`. Use `static const int COLOR_ATTACHMENT7_WEBGL;` on `WebGL`.
  static const int COLOR_ATTACHMENT7_WEBGL;

  /// Declared by `dart:web_gl`. Use `static const int COLOR_ATTACHMENT8;` on `WebGL`.
  static const int COLOR_ATTACHMENT8;

  /// Declared by `dart:web_gl`. Use `static const int COLOR_ATTACHMENT8_WEBGL;` on `WebGL`.
  static const int COLOR_ATTACHMENT8_WEBGL;

  /// Declared by `dart:web_gl`. Use `static const int COLOR_ATTACHMENT9;` on `WebGL`.
  static const int COLOR_ATTACHMENT9;

  /// Declared by `dart:web_gl`. Use `static const int COLOR_ATTACHMENT9_WEBGL;` on `WebGL`.
  static const int COLOR_ATTACHMENT9_WEBGL;

  /// Declared by `dart:web_gl`. Use `static const int COLOR_ATTACHMENT10;` on `WebGL`.
  static const int COLOR_ATTACHMENT10;

  /// Declared by `dart:web_gl`. Use `static const int COLOR_ATTACHMENT10_WEBGL;` on `WebGL`.
  static const int COLOR_ATTACHMENT10_WEBGL;

  /// Declared by `dart:web_gl`. Use `static const int COLOR_ATTACHMENT11;` on `WebGL`.
  static const int COLOR_ATTACHMENT11;

  /// Declared by `dart:web_gl`. Use `static const int COLOR_ATTACHMENT11_WEBGL;` on `WebGL`.
  static const int COLOR_ATTACHMENT11_WEBGL;

  /// Declared by `dart:web_gl`. Use `static const int COLOR_ATTACHMENT12;` on `WebGL`.
  static const int COLOR_ATTACHMENT12;

  /// Declared by `dart:web_gl`. Use `static const int COLOR_ATTACHMENT12_WEBGL;` on `WebGL`.
  static const int COLOR_ATTACHMENT12_WEBGL;

  /// Declared by `dart:web_gl`. Use `static const int COLOR_ATTACHMENT13;` on `WebGL`.
  static const int COLOR_ATTACHMENT13;

  /// Declared by `dart:web_gl`. Use `static const int COLOR_ATTACHMENT13_WEBGL;` on `WebGL`.
  static const int COLOR_ATTACHMENT13_WEBGL;

  /// Declared by `dart:web_gl`. Use `static const int COLOR_ATTACHMENT14;` on `WebGL`.
  static const int COLOR_ATTACHMENT14;

  /// Declared by `dart:web_gl`. Use `static const int COLOR_ATTACHMENT14_WEBGL;` on `WebGL`.
  static const int COLOR_ATTACHMENT14_WEBGL;

  /// Declared by `dart:web_gl`. Use `static const int COLOR_ATTACHMENT15;` on `WebGL`.
  static const int COLOR_ATTACHMENT15;

  /// Declared by `dart:web_gl`. Use `static const int COLOR_ATTACHMENT15_WEBGL;` on `WebGL`.
  static const int COLOR_ATTACHMENT15_WEBGL;

  /// Declared by `dart:web_gl`. Use `static const int COLOR_BUFFER_BIT;` on `WebGL`.
  static const int COLOR_BUFFER_BIT;

  /// Declared by `dart:web_gl`. Use `static const int COLOR_CLEAR_VALUE;` on `WebGL`.
  static const int COLOR_CLEAR_VALUE;

  /// Declared by `dart:web_gl`. Use `static const int COLOR_WRITEMASK;` on `WebGL`.
  static const int COLOR_WRITEMASK;

  /// Declared by `dart:web_gl`. Use `static const int COMPARE_REF_TO_TEXTURE;` on `WebGL`.
  static const int COMPARE_REF_TO_TEXTURE;

  /// Declared by `dart:web_gl`. Use `static const int COMPILE_STATUS;` on `WebGL`.
  static const int COMPILE_STATUS;

  /// Declared by `dart:web_gl`. Use `static const int COMPRESSED_TEXTURE_FORMATS;` on `WebGL`.
  static const int COMPRESSED_TEXTURE_FORMATS;

  /// Declared by `dart:web_gl`. Use `static const int CONDITION_SATISFIED;` on `WebGL`.
  static const int CONDITION_SATISFIED;

  /// Declared by `dart:web_gl`. Use `static const int CONSTANT_ALPHA;` on `WebGL`.
  static const int CONSTANT_ALPHA;

  /// Declared by `dart:web_gl`. Use `static const int CONSTANT_COLOR;` on `WebGL`.
  static const int CONSTANT_COLOR;

  /// Declared by `dart:web_gl`. Use `static const int CONTEXT_LOST_WEBGL;` on `WebGL`.
  static const int CONTEXT_LOST_WEBGL;

  /// Declared by `dart:web_gl`. Use `static const int COPY_READ_BUFFER;` on `WebGL`.
  static const int COPY_READ_BUFFER;

  /// Declared by `dart:web_gl`. Use `static const int COPY_READ_BUFFER_BINDING;` on `WebGL`.
  static const int COPY_READ_BUFFER_BINDING;

  /// Declared by `dart:web_gl`. Use `static const int COPY_WRITE_BUFFER;` on `WebGL`.
  static const int COPY_WRITE_BUFFER;

  /// Declared by `dart:web_gl`. Use `static const int COPY_WRITE_BUFFER_BINDING;` on `WebGL`.
  static const int COPY_WRITE_BUFFER_BINDING;

  /// Declared by `dart:web_gl`. Use `static const int CULL_FACE;` on `WebGL`.
  static const int CULL_FACE;

  /// Declared by `dart:web_gl`. Use `static const int CULL_FACE_MODE;` on `WebGL`.
  static const int CULL_FACE_MODE;

  /// Declared by `dart:web_gl`. Use `static const int CURRENT_PROGRAM;` on `WebGL`.
  static const int CURRENT_PROGRAM;

  /// Declared by `dart:web_gl`. Use `static const int CURRENT_QUERY;` on `WebGL`.
  static const int CURRENT_QUERY;

  /// Declared by `dart:web_gl`. Use `static const int CURRENT_VERTEX_ATTRIB;` on `WebGL`.
  static const int CURRENT_VERTEX_ATTRIB;

  /// Declared by `dart:web_gl`. Use `static const int CW;` on `WebGL`.
  static const int CW;

  /// Declared by `dart:web_gl`. Use `static const int DECR;` on `WebGL`.
  static const int DECR;

  /// Declared by `dart:web_gl`. Use `static const int DECR_WRAP;` on `WebGL`.
  static const int DECR_WRAP;

  /// Declared by `dart:web_gl`. Use `static const int DELETE_STATUS;` on `WebGL`.
  static const int DELETE_STATUS;

  /// Declared by `dart:web_gl`. Use `static const int DEPTH;` on `WebGL`.
  static const int DEPTH;

  /// Declared by `dart:web_gl`. Use `static const int DEPTH24_STENCIL8;` on `WebGL`.
  static const int DEPTH24_STENCIL8;

  /// Declared by `dart:web_gl`. Use `static const int DEPTH32F_STENCIL8;` on `WebGL`.
  static const int DEPTH32F_STENCIL8;

  /// Declared by `dart:web_gl`. Use `static const int DEPTH_ATTACHMENT;` on `WebGL`.
  static const int DEPTH_ATTACHMENT;

  /// Declared by `dart:web_gl`. Use `static const int DEPTH_BITS;` on `WebGL`.
  static const int DEPTH_BITS;

  /// Declared by `dart:web_gl`. Use `static const int DEPTH_BUFFER_BIT;` on `WebGL`.
  static const int DEPTH_BUFFER_BIT;

  /// Declared by `dart:web_gl`. Use `static const int DEPTH_CLEAR_VALUE;` on `WebGL`.
  static const int DEPTH_CLEAR_VALUE;

  /// Declared by `dart:web_gl`. Use `static const int DEPTH_COMPONENT;` on `WebGL`.
  static const int DEPTH_COMPONENT;

  /// Declared by `dart:web_gl`. Use `static const int DEPTH_COMPONENT16;` on `WebGL`.
  static const int DEPTH_COMPONENT16;

  /// Declared by `dart:web_gl`. Use `static const int DEPTH_COMPONENT24;` on `WebGL`.
  static const int DEPTH_COMPONENT24;

  /// Declared by `dart:web_gl`. Use `static const int DEPTH_COMPONENT32F;` on `WebGL`.
  static const int DEPTH_COMPONENT32F;

  /// Declared by `dart:web_gl`. Use `static const int DEPTH_FUNC;` on `WebGL`.
  static const int DEPTH_FUNC;

  /// Declared by `dart:web_gl`. Use `static const int DEPTH_RANGE;` on `WebGL`.
  static const int DEPTH_RANGE;

  /// Declared by `dart:web_gl`. Use `static const int DEPTH_STENCIL;` on `WebGL`.
  static const int DEPTH_STENCIL;

  /// Declared by `dart:web_gl`. Use `static const int DEPTH_STENCIL_ATTACHMENT;` on `WebGL`.
  static const int DEPTH_STENCIL_ATTACHMENT;

  /// Declared by `dart:web_gl`. Use `static const int DEPTH_TEST;` on `WebGL`.
  static const int DEPTH_TEST;

  /// Declared by `dart:web_gl`. Use `static const int DEPTH_WRITEMASK;` on `WebGL`.
  static const int DEPTH_WRITEMASK;

  /// Declared by `dart:web_gl`. Use `static const int DITHER;` on `WebGL`.
  static const int DITHER;

  /// Declared by `dart:web_gl`. Use `static const int DONT_CARE;` on `WebGL`.
  static const int DONT_CARE;

  /// Declared by `dart:web_gl`. Use `static const int DRAW_BUFFER0;` on `WebGL`.
  static const int DRAW_BUFFER0;

  /// Declared by `dart:web_gl`. Use `static const int DRAW_BUFFER0_WEBGL;` on `WebGL`.
  static const int DRAW_BUFFER0_WEBGL;

  /// Declared by `dart:web_gl`. Use `static const int DRAW_BUFFER1;` on `WebGL`.
  static const int DRAW_BUFFER1;

  /// Declared by `dart:web_gl`. Use `static const int DRAW_BUFFER1_WEBGL;` on `WebGL`.
  static const int DRAW_BUFFER1_WEBGL;

  /// Declared by `dart:web_gl`. Use `static const int DRAW_BUFFER2;` on `WebGL`.
  static const int DRAW_BUFFER2;

  /// Declared by `dart:web_gl`. Use `static const int DRAW_BUFFER2_WEBGL;` on `WebGL`.
  static const int DRAW_BUFFER2_WEBGL;

  /// Declared by `dart:web_gl`. Use `static const int DRAW_BUFFER3;` on `WebGL`.
  static const int DRAW_BUFFER3;

  /// Declared by `dart:web_gl`. Use `static const int DRAW_BUFFER3_WEBGL;` on `WebGL`.
  static const int DRAW_BUFFER3_WEBGL;

  /// Declared by `dart:web_gl`. Use `static const int DRAW_BUFFER4;` on `WebGL`.
  static const int DRAW_BUFFER4;

  /// Declared by `dart:web_gl`. Use `static const int DRAW_BUFFER4_WEBGL;` on `WebGL`.
  static const int DRAW_BUFFER4_WEBGL;

  /// Declared by `dart:web_gl`. Use `static const int DRAW_BUFFER5;` on `WebGL`.
  static const int DRAW_BUFFER5;

  /// Declared by `dart:web_gl`. Use `static const int DRAW_BUFFER5_WEBGL;` on `WebGL`.
  static const int DRAW_BUFFER5_WEBGL;

  /// Declared by `dart:web_gl`. Use `static const int DRAW_BUFFER6;` on `WebGL`.
  static const int DRAW_BUFFER6;

  /// Declared by `dart:web_gl`. Use `static const int DRAW_BUFFER6_WEBGL;` on `WebGL`.
  static const int DRAW_BUFFER6_WEBGL;

  /// Declared by `dart:web_gl`. Use `static const int DRAW_BUFFER7;` on `WebGL`.
  static const int DRAW_BUFFER7;

  /// Declared by `dart:web_gl`. Use `static const int DRAW_BUFFER7_WEBGL;` on `WebGL`.
  static const int DRAW_BUFFER7_WEBGL;

  /// Declared by `dart:web_gl`. Use `static const int DRAW_BUFFER8;` on `WebGL`.
  static const int DRAW_BUFFER8;

  /// Declared by `dart:web_gl`. Use `static const int DRAW_BUFFER8_WEBGL;` on `WebGL`.
  static const int DRAW_BUFFER8_WEBGL;

  /// Declared by `dart:web_gl`. Use `static const int DRAW_BUFFER9;` on `WebGL`.
  static const int DRAW_BUFFER9;

  /// Declared by `dart:web_gl`. Use `static const int DRAW_BUFFER9_WEBGL;` on `WebGL`.
  static const int DRAW_BUFFER9_WEBGL;

  /// Declared by `dart:web_gl`. Use `static const int DRAW_BUFFER10;` on `WebGL`.
  static const int DRAW_BUFFER10;

  /// Declared by `dart:web_gl`. Use `static const int DRAW_BUFFER10_WEBGL;` on `WebGL`.
  static const int DRAW_BUFFER10_WEBGL;

  /// Declared by `dart:web_gl`. Use `static const int DRAW_BUFFER11;` on `WebGL`.
  static const int DRAW_BUFFER11;

  /// Declared by `dart:web_gl`. Use `static const int DRAW_BUFFER11_WEBGL;` on `WebGL`.
  static const int DRAW_BUFFER11_WEBGL;

  /// Declared by `dart:web_gl`. Use `static const int DRAW_BUFFER12;` on `WebGL`.
  static const int DRAW_BUFFER12;

  /// Declared by `dart:web_gl`. Use `static const int DRAW_BUFFER12_WEBGL;` on `WebGL`.
  static const int DRAW_BUFFER12_WEBGL;

  /// Declared by `dart:web_gl`. Use `static const int DRAW_BUFFER13;` on `WebGL`.
  static const int DRAW_BUFFER13;

  /// Declared by `dart:web_gl`. Use `static const int DRAW_BUFFER13_WEBGL;` on `WebGL`.
  static const int DRAW_BUFFER13_WEBGL;

  /// Declared by `dart:web_gl`. Use `static const int DRAW_BUFFER14;` on `WebGL`.
  static const int DRAW_BUFFER14;

  /// Declared by `dart:web_gl`. Use `static const int DRAW_BUFFER14_WEBGL;` on `WebGL`.
  static const int DRAW_BUFFER14_WEBGL;

  /// Declared by `dart:web_gl`. Use `static const int DRAW_BUFFER15;` on `WebGL`.
  static const int DRAW_BUFFER15;

  /// Declared by `dart:web_gl`. Use `static const int DRAW_BUFFER15_WEBGL;` on `WebGL`.
  static const int DRAW_BUFFER15_WEBGL;

  /// Declared by `dart:web_gl`. Use `static const int DRAW_FRAMEBUFFER;` on `WebGL`.
  static const int DRAW_FRAMEBUFFER;

  /// Declared by `dart:web_gl`. Use `static const int DRAW_FRAMEBUFFER_BINDING;` on `WebGL`.
  static const int DRAW_FRAMEBUFFER_BINDING;

  /// Declared by `dart:web_gl`. Use `static const int DST_ALPHA;` on `WebGL`.
  static const int DST_ALPHA;

  /// Declared by `dart:web_gl`. Use `static const int DST_COLOR;` on `WebGL`.
  static const int DST_COLOR;

  /// Declared by `dart:web_gl`. Use `static const int DYNAMIC_COPY;` on `WebGL`.
  static const int DYNAMIC_COPY;

  /// Declared by `dart:web_gl`. Use `static const int DYNAMIC_DRAW;` on `WebGL`.
  static const int DYNAMIC_DRAW;

  /// Declared by `dart:web_gl`. Use `static const int DYNAMIC_READ;` on `WebGL`.
  static const int DYNAMIC_READ;

  /// Declared by `dart:web_gl`. Use `static const int ELEMENT_ARRAY_BUFFER;` on `WebGL`.
  static const int ELEMENT_ARRAY_BUFFER;

  /// Declared by `dart:web_gl`. Use `static const int ELEMENT_ARRAY_BUFFER_BINDING;` on `WebGL`.
  static const int ELEMENT_ARRAY_BUFFER_BINDING;

  /// Declared by `dart:web_gl`. Use `static const int EQUAL;` on `WebGL`.
  static const int EQUAL;

  /// Declared by `dart:web_gl`. Use `static const int FASTEST;` on `WebGL`.
  static const int FASTEST;

  /// Declared by `dart:web_gl`. Use `static const int FLOAT;` on `WebGL`.
  static const int FLOAT;

  /// Declared by `dart:web_gl`. Use `static const int FLOAT_32_UNSIGNED_INT_24_8_REV;` on `WebGL`.
  static const int FLOAT_32_UNSIGNED_INT_24_8_REV;

  /// Declared by `dart:web_gl`. Use `static const int FLOAT_MAT2;` on `WebGL`.
  static const int FLOAT_MAT2;

  /// Declared by `dart:web_gl`. Use `static const int FLOAT_MAT2x3;` on `WebGL`.
  static const int FLOAT_MAT2x3;

  /// Declared by `dart:web_gl`. Use `static const int FLOAT_MAT2x4;` on `WebGL`.
  static const int FLOAT_MAT2x4;

  /// Declared by `dart:web_gl`. Use `static const int FLOAT_MAT3;` on `WebGL`.
  static const int FLOAT_MAT3;

  /// Declared by `dart:web_gl`. Use `static const int FLOAT_MAT3x2;` on `WebGL`.
  static const int FLOAT_MAT3x2;

  /// Declared by `dart:web_gl`. Use `static const int FLOAT_MAT3x4;` on `WebGL`.
  static const int FLOAT_MAT3x4;

  /// Declared by `dart:web_gl`. Use `static const int FLOAT_MAT4;` on `WebGL`.
  static const int FLOAT_MAT4;

  /// Declared by `dart:web_gl`. Use `static const int FLOAT_MAT4x2;` on `WebGL`.
  static const int FLOAT_MAT4x2;

  /// Declared by `dart:web_gl`. Use `static const int FLOAT_MAT4x3;` on `WebGL`.
  static const int FLOAT_MAT4x3;

  /// Declared by `dart:web_gl`. Use `static const int FLOAT_VEC2;` on `WebGL`.
  static const int FLOAT_VEC2;

  /// Declared by `dart:web_gl`. Use `static const int FLOAT_VEC3;` on `WebGL`.
  static const int FLOAT_VEC3;

  /// Declared by `dart:web_gl`. Use `static const int FLOAT_VEC4;` on `WebGL`.
  static const int FLOAT_VEC4;

  /// Declared by `dart:web_gl`. Use `static const int FRAGMENT_SHADER;` on `WebGL`.
  static const int FRAGMENT_SHADER;

  /// Declared by `dart:web_gl`. Use `static const int FRAGMENT_SHADER_DERIVATIVE_HINT;` on `WebGL`.
  static const int FRAGMENT_SHADER_DERIVATIVE_HINT;

  /// Declared by `dart:web_gl`. Use `static const int FRAMEBUFFER;` on `WebGL`.
  static const int FRAMEBUFFER;

  /// Declared by `dart:web_gl`. Use `static const int FRAMEBUFFER_ATTACHMENT_ALPHA_SIZE;` on `WebGL`.
  static const int FRAMEBUFFER_ATTACHMENT_ALPHA_SIZE;

  /// Declared by `dart:web_gl`. Use `static const int FRAMEBUFFER_ATTACHMENT_BLUE_SIZE;` on `WebGL`.
  static const int FRAMEBUFFER_ATTACHMENT_BLUE_SIZE;

  /// Declared by `dart:web_gl`. Use `static const int FRAMEBUFFER_ATTACHMENT_COLOR_ENCODING;` on `WebGL`.
  static const int FRAMEBUFFER_ATTACHMENT_COLOR_ENCODING;

  /// Declared by `dart:web_gl`. Use `static const int FRAMEBUFFER_ATTACHMENT_COMPONENT_TYPE;` on `WebGL`.
  static const int FRAMEBUFFER_ATTACHMENT_COMPONENT_TYPE;

  /// Declared by `dart:web_gl`. Use `static const int FRAMEBUFFER_ATTACHMENT_DEPTH_SIZE;` on `WebGL`.
  static const int FRAMEBUFFER_ATTACHMENT_DEPTH_SIZE;

  /// Declared by `dart:web_gl`. Use `static const int FRAMEBUFFER_ATTACHMENT_GREEN_SIZE;` on `WebGL`.
  static const int FRAMEBUFFER_ATTACHMENT_GREEN_SIZE;

  /// Declared by `dart:web_gl`. Use `static const int FRAMEBUFFER_ATTACHMENT_OBJECT_NAME;` on `WebGL`.
  static const int FRAMEBUFFER_ATTACHMENT_OBJECT_NAME;

  /// Declared by `dart:web_gl`. Use `static const int FRAMEBUFFER_ATTACHMENT_OBJECT_TYPE;` on `WebGL`.
  static const int FRAMEBUFFER_ATTACHMENT_OBJECT_TYPE;

  /// Declared by `dart:web_gl`. Use `static const int FRAMEBUFFER_ATTACHMENT_RED_SIZE;` on `WebGL`.
  static const int FRAMEBUFFER_ATTACHMENT_RED_SIZE;

  /// Declared by `dart:web_gl`. Use `static const int FRAMEBUFFER_ATTACHMENT_STENCIL_SIZE;` on `WebGL`.
  static const int FRAMEBUFFER_ATTACHMENT_STENCIL_SIZE;

  /// Declared by `dart:web_gl`. Use `static const int FRAMEBUFFER_ATTACHMENT_TEXTURE_CUBE_MAP_FACE;` on `WebGL`.
  static const int FRAMEBUFFER_ATTACHMENT_TEXTURE_CUBE_MAP_FACE;

  /// Declared by `dart:web_gl`. Use `static const int FRAMEBUFFER_ATTACHMENT_TEXTURE_LAYER;` on `WebGL`.
  static const int FRAMEBUFFER_ATTACHMENT_TEXTURE_LAYER;

  /// Declared by `dart:web_gl`. Use `static const int FRAMEBUFFER_ATTACHMENT_TEXTURE_LEVEL;` on `WebGL`.
  static const int FRAMEBUFFER_ATTACHMENT_TEXTURE_LEVEL;

  /// Declared by `dart:web_gl`. Use `static const int FRAMEBUFFER_BINDING;` on `WebGL`.
  static const int FRAMEBUFFER_BINDING;

  /// Declared by `dart:web_gl`. Use `static const int FRAMEBUFFER_COMPLETE;` on `WebGL`.
  static const int FRAMEBUFFER_COMPLETE;

  /// Declared by `dart:web_gl`. Use `static const int FRAMEBUFFER_DEFAULT;` on `WebGL`.
  static const int FRAMEBUFFER_DEFAULT;

  /// Declared by `dart:web_gl`. Use `static const int FRAMEBUFFER_INCOMPLETE_ATTACHMENT;` on `WebGL`.
  static const int FRAMEBUFFER_INCOMPLETE_ATTACHMENT;

  /// Declared by `dart:web_gl`. Use `static const int FRAMEBUFFER_INCOMPLETE_DIMENSIONS;` on `WebGL`.
  static const int FRAMEBUFFER_INCOMPLETE_DIMENSIONS;

  /// Declared by `dart:web_gl`. Use `static const int FRAMEBUFFER_INCOMPLETE_MISSING_ATTACHMENT;` on `WebGL`.
  static const int FRAMEBUFFER_INCOMPLETE_MISSING_ATTACHMENT;

  /// Declared by `dart:web_gl`. Use `static const int FRAMEBUFFER_INCOMPLETE_MULTISAMPLE;` on `WebGL`.
  static const int FRAMEBUFFER_INCOMPLETE_MULTISAMPLE;

  /// Declared by `dart:web_gl`. Use `static const int FRAMEBUFFER_UNSUPPORTED;` on `WebGL`.
  static const int FRAMEBUFFER_UNSUPPORTED;

  /// Declared by `dart:web_gl`. Use `static const int FRONT;` on `WebGL`.
  static const int FRONT;

  /// Declared by `dart:web_gl`. Use `static const int FRONT_AND_BACK;` on `WebGL`.
  static const int FRONT_AND_BACK;

  /// Declared by `dart:web_gl`. Use `static const int FRONT_FACE;` on `WebGL`.
  static const int FRONT_FACE;

  /// Declared by `dart:web_gl`. Use `static const int FUNC_ADD;` on `WebGL`.
  static const int FUNC_ADD;

  /// Declared by `dart:web_gl`. Use `static const int FUNC_REVERSE_SUBTRACT;` on `WebGL`.
  static const int FUNC_REVERSE_SUBTRACT;

  /// Declared by `dart:web_gl`. Use `static const int FUNC_SUBTRACT;` on `WebGL`.
  static const int FUNC_SUBTRACT;

  /// Declared by `dart:web_gl`. Use `static const int GENERATE_MIPMAP_HINT;` on `WebGL`.
  static const int GENERATE_MIPMAP_HINT;

  /// Declared by `dart:web_gl`. Use `static const int GEQUAL;` on `WebGL`.
  static const int GEQUAL;

  /// Declared by `dart:web_gl`. Use `static const int GREATER;` on `WebGL`.
  static const int GREATER;

  /// Declared by `dart:web_gl`. Use `static const int GREEN_BITS;` on `WebGL`.
  static const int GREEN_BITS;

  /// Declared by `dart:web_gl`. Use `static const int HALF_FLOAT;` on `WebGL`.
  static const int HALF_FLOAT;

  /// Declared by `dart:web_gl`. Use `static const int HIGH_FLOAT;` on `WebGL`.
  static const int HIGH_FLOAT;

  /// Declared by `dart:web_gl`. Use `static const int HIGH_INT;` on `WebGL`.
  static const int HIGH_INT;

  /// Declared by `dart:web_gl`. Use `static const int IMPLEMENTATION_COLOR_READ_FORMAT;` on `WebGL`.
  static const int IMPLEMENTATION_COLOR_READ_FORMAT;

  /// Declared by `dart:web_gl`. Use `static const int IMPLEMENTATION_COLOR_READ_TYPE;` on `WebGL`.
  static const int IMPLEMENTATION_COLOR_READ_TYPE;

  /// Declared by `dart:web_gl`. Use `static const int INCR;` on `WebGL`.
  static const int INCR;

  /// Declared by `dart:web_gl`. Use `static const int INCR_WRAP;` on `WebGL`.
  static const int INCR_WRAP;

  /// Declared by `dart:web_gl`. Use `static const int INT;` on `WebGL`.
  static const int INT;

  /// Declared by `dart:web_gl`. Use `static const int INTERLEAVED_ATTRIBS;` on `WebGL`.
  static const int INTERLEAVED_ATTRIBS;

  /// Declared by `dart:web_gl`. Use `static const int INT_2_10_10_10_REV;` on `WebGL`.
  static const int INT_2_10_10_10_REV;

  /// Declared by `dart:web_gl`. Use `static const int INT_SAMPLER_2D;` on `WebGL`.
  static const int INT_SAMPLER_2D;

  /// Declared by `dart:web_gl`. Use `static const int INT_SAMPLER_2D_ARRAY;` on `WebGL`.
  static const int INT_SAMPLER_2D_ARRAY;

  /// Declared by `dart:web_gl`. Use `static const int INT_SAMPLER_3D;` on `WebGL`.
  static const int INT_SAMPLER_3D;

  /// Declared by `dart:web_gl`. Use `static const int INT_SAMPLER_CUBE;` on `WebGL`.
  static const int INT_SAMPLER_CUBE;

  /// Declared by `dart:web_gl`. Use `static const int INT_VEC2;` on `WebGL`.
  static const int INT_VEC2;

  /// Declared by `dart:web_gl`. Use `static const int INT_VEC3;` on `WebGL`.
  static const int INT_VEC3;

  /// Declared by `dart:web_gl`. Use `static const int INT_VEC4;` on `WebGL`.
  static const int INT_VEC4;

  /// Declared by `dart:web_gl`. Use `static const int INVALID_ENUM;` on `WebGL`.
  static const int INVALID_ENUM;

  /// Declared by `dart:web_gl`. Use `static const int INVALID_FRAMEBUFFER_OPERATION;` on `WebGL`.
  static const int INVALID_FRAMEBUFFER_OPERATION;

  /// Declared by `dart:web_gl`. Use `static const int INVALID_INDEX;` on `WebGL`.
  static const int INVALID_INDEX;

  /// Declared by `dart:web_gl`. Use `static const int INVALID_OPERATION;` on `WebGL`.
  static const int INVALID_OPERATION;

  /// Declared by `dart:web_gl`. Use `static const int INVALID_VALUE;` on `WebGL`.
  static const int INVALID_VALUE;

  /// Declared by `dart:web_gl`. Use `static const int INVERT;` on `WebGL`.
  static const int INVERT;

  /// Declared by `dart:web_gl`. Use `static const int KEEP;` on `WebGL`.
  static const int KEEP;

  /// Declared by `dart:web_gl`. Use `static const int LEQUAL;` on `WebGL`.
  static const int LEQUAL;

  /// Declared by `dart:web_gl`. Use `static const int LESS;` on `WebGL`.
  static const int LESS;

  /// Declared by `dart:web_gl`. Use `static const int LINEAR;` on `WebGL`.
  static const int LINEAR;

  /// Declared by `dart:web_gl`. Use `static const int LINEAR_MIPMAP_LINEAR;` on `WebGL`.
  static const int LINEAR_MIPMAP_LINEAR;

  /// Declared by `dart:web_gl`. Use `static const int LINEAR_MIPMAP_NEAREST;` on `WebGL`.
  static const int LINEAR_MIPMAP_NEAREST;

  /// Declared by `dart:web_gl`. Use `static const int LINES;` on `WebGL`.
  static const int LINES;

  /// Declared by `dart:web_gl`. Use `static const int LINE_LOOP;` on `WebGL`.
  static const int LINE_LOOP;

  /// Declared by `dart:web_gl`. Use `static const int LINE_STRIP;` on `WebGL`.
  static const int LINE_STRIP;

  /// Declared by `dart:web_gl`. Use `static const int LINE_WIDTH;` on `WebGL`.
  static const int LINE_WIDTH;

  /// Declared by `dart:web_gl`. Use `static const int LINK_STATUS;` on `WebGL`.
  static const int LINK_STATUS;

  /// Declared by `dart:web_gl`. Use `static const int LOW_FLOAT;` on `WebGL`.
  static const int LOW_FLOAT;

  /// Declared by `dart:web_gl`. Use `static const int LOW_INT;` on `WebGL`.
  static const int LOW_INT;

  /// Declared by `dart:web_gl`. Use `static const int LUMINANCE;` on `WebGL`.
  static const int LUMINANCE;

  /// Declared by `dart:web_gl`. Use `static const int LUMINANCE_ALPHA;` on `WebGL`.
  static const int LUMINANCE_ALPHA;

  /// Declared by `dart:web_gl`. Use `static const int MAX;` on `WebGL`.
  static const int MAX;

  /// Declared by `dart:web_gl`. Use `static const int MAX_3D_TEXTURE_SIZE;` on `WebGL`.
  static const int MAX_3D_TEXTURE_SIZE;

  /// Declared by `dart:web_gl`. Use `static const int MAX_ARRAY_TEXTURE_LAYERS;` on `WebGL`.
  static const int MAX_ARRAY_TEXTURE_LAYERS;

  /// Declared by `dart:web_gl`. Use `static const int MAX_CLIENT_WAIT_TIMEOUT_WEBGL;` on `WebGL`.
  static const int MAX_CLIENT_WAIT_TIMEOUT_WEBGL;

  /// Declared by `dart:web_gl`. Use `static const int MAX_COLOR_ATTACHMENTS;` on `WebGL`.
  static const int MAX_COLOR_ATTACHMENTS;

  /// Declared by `dart:web_gl`. Use `static const int MAX_COLOR_ATTACHMENTS_WEBGL;` on `WebGL`.
  static const int MAX_COLOR_ATTACHMENTS_WEBGL;

  /// Declared by `dart:web_gl`. Use `static const int MAX_COMBINED_FRAGMENT_UNIFORM_COMPONENTS;` on `WebGL`.
  static const int MAX_COMBINED_FRAGMENT_UNIFORM_COMPONENTS;

  /// Declared by `dart:web_gl`. Use `static const int MAX_COMBINED_TEXTURE_IMAGE_UNITS;` on `WebGL`.
  static const int MAX_COMBINED_TEXTURE_IMAGE_UNITS;

  /// Declared by `dart:web_gl`. Use `static const int MAX_COMBINED_UNIFORM_BLOCKS;` on `WebGL`.
  static const int MAX_COMBINED_UNIFORM_BLOCKS;

  /// Declared by `dart:web_gl`. Use `static const int MAX_COMBINED_VERTEX_UNIFORM_COMPONENTS;` on `WebGL`.
  static const int MAX_COMBINED_VERTEX_UNIFORM_COMPONENTS;

  /// Declared by `dart:web_gl`. Use `static const int MAX_CUBE_MAP_TEXTURE_SIZE;` on `WebGL`.
  static const int MAX_CUBE_MAP_TEXTURE_SIZE;

  /// Declared by `dart:web_gl`. Use `static const int MAX_DRAW_BUFFERS;` on `WebGL`.
  static const int MAX_DRAW_BUFFERS;

  /// Declared by `dart:web_gl`. Use `static const int MAX_DRAW_BUFFERS_WEBGL;` on `WebGL`.
  static const int MAX_DRAW_BUFFERS_WEBGL;

  /// Declared by `dart:web_gl`. Use `static const int MAX_ELEMENTS_INDICES;` on `WebGL`.
  static const int MAX_ELEMENTS_INDICES;

  /// Declared by `dart:web_gl`. Use `static const int MAX_ELEMENTS_VERTICES;` on `WebGL`.
  static const int MAX_ELEMENTS_VERTICES;

  /// Declared by `dart:web_gl`. Use `static const int MAX_ELEMENT_INDEX;` on `WebGL`.
  static const int MAX_ELEMENT_INDEX;

  /// Declared by `dart:web_gl`. Use `static const int MAX_FRAGMENT_INPUT_COMPONENTS;` on `WebGL`.
  static const int MAX_FRAGMENT_INPUT_COMPONENTS;

  /// Declared by `dart:web_gl`. Use `static const int MAX_FRAGMENT_UNIFORM_BLOCKS;` on `WebGL`.
  static const int MAX_FRAGMENT_UNIFORM_BLOCKS;

  /// Declared by `dart:web_gl`. Use `static const int MAX_FRAGMENT_UNIFORM_COMPONENTS;` on `WebGL`.
  static const int MAX_FRAGMENT_UNIFORM_COMPONENTS;

  /// Declared by `dart:web_gl`. Use `static const int MAX_FRAGMENT_UNIFORM_VECTORS;` on `WebGL`.
  static const int MAX_FRAGMENT_UNIFORM_VECTORS;

  /// Declared by `dart:web_gl`. Use `static const int MAX_PROGRAM_TEXEL_OFFSET;` on `WebGL`.
  static const int MAX_PROGRAM_TEXEL_OFFSET;

  /// Declared by `dart:web_gl`. Use `static const int MAX_RENDERBUFFER_SIZE;` on `WebGL`.
  static const int MAX_RENDERBUFFER_SIZE;

  /// Declared by `dart:web_gl`. Use `static const int MAX_SAMPLES;` on `WebGL`.
  static const int MAX_SAMPLES;

  /// Declared by `dart:web_gl`. Use `static const int MAX_SERVER_WAIT_TIMEOUT;` on `WebGL`.
  static const int MAX_SERVER_WAIT_TIMEOUT;

  /// Declared by `dart:web_gl`. Use `static const int MAX_TEXTURE_IMAGE_UNITS;` on `WebGL`.
  static const int MAX_TEXTURE_IMAGE_UNITS;

  /// Declared by `dart:web_gl`. Use `static const int MAX_TEXTURE_LOD_BIAS;` on `WebGL`.
  static const int MAX_TEXTURE_LOD_BIAS;

  /// Declared by `dart:web_gl`. Use `static const int MAX_TEXTURE_SIZE;` on `WebGL`.
  static const int MAX_TEXTURE_SIZE;

  /// Declared by `dart:web_gl`. Use `static const int MAX_TRANSFORM_FEEDBACK_INTERLEAVED_COMPONENTS;` on `WebGL`.
  static const int MAX_TRANSFORM_FEEDBACK_INTERLEAVED_COMPONENTS;

  /// Declared by `dart:web_gl`. Use `static const int MAX_TRANSFORM_FEEDBACK_SEPARATE_ATTRIBS;` on `WebGL`.
  static const int MAX_TRANSFORM_FEEDBACK_SEPARATE_ATTRIBS;

  /// Declared by `dart:web_gl`. Use `static const int MAX_TRANSFORM_FEEDBACK_SEPARATE_COMPONENTS;` on `WebGL`.
  static const int MAX_TRANSFORM_FEEDBACK_SEPARATE_COMPONENTS;

  /// Declared by `dart:web_gl`. Use `static const int MAX_UNIFORM_BLOCK_SIZE;` on `WebGL`.
  static const int MAX_UNIFORM_BLOCK_SIZE;

  /// Declared by `dart:web_gl`. Use `static const int MAX_UNIFORM_BUFFER_BINDINGS;` on `WebGL`.
  static const int MAX_UNIFORM_BUFFER_BINDINGS;

  /// Declared by `dart:web_gl`. Use `static const int MAX_VARYING_COMPONENTS;` on `WebGL`.
  static const int MAX_VARYING_COMPONENTS;

  /// Declared by `dart:web_gl`. Use `static const int MAX_VARYING_VECTORS;` on `WebGL`.
  static const int MAX_VARYING_VECTORS;

  /// Declared by `dart:web_gl`. Use `static const int MAX_VERTEX_ATTRIBS;` on `WebGL`.
  static const int MAX_VERTEX_ATTRIBS;

  /// Declared by `dart:web_gl`. Use `static const int MAX_VERTEX_OUTPUT_COMPONENTS;` on `WebGL`.
  static const int MAX_VERTEX_OUTPUT_COMPONENTS;

  /// Declared by `dart:web_gl`. Use `static const int MAX_VERTEX_TEXTURE_IMAGE_UNITS;` on `WebGL`.
  static const int MAX_VERTEX_TEXTURE_IMAGE_UNITS;

  /// Declared by `dart:web_gl`. Use `static const int MAX_VERTEX_UNIFORM_BLOCKS;` on `WebGL`.
  static const int MAX_VERTEX_UNIFORM_BLOCKS;

  /// Declared by `dart:web_gl`. Use `static const int MAX_VERTEX_UNIFORM_COMPONENTS;` on `WebGL`.
  static const int MAX_VERTEX_UNIFORM_COMPONENTS;

  /// Declared by `dart:web_gl`. Use `static const int MAX_VERTEX_UNIFORM_VECTORS;` on `WebGL`.
  static const int MAX_VERTEX_UNIFORM_VECTORS;

  /// Declared by `dart:web_gl`. Use `static const int MAX_VIEWPORT_DIMS;` on `WebGL`.
  static const int MAX_VIEWPORT_DIMS;

  /// Declared by `dart:web_gl`. Use `static const int MEDIUM_FLOAT;` on `WebGL`.
  static const int MEDIUM_FLOAT;

  /// Declared by `dart:web_gl`. Use `static const int MEDIUM_INT;` on `WebGL`.
  static const int MEDIUM_INT;

  /// Declared by `dart:web_gl`. Use `static const int MIN;` on `WebGL`.
  static const int MIN;

  /// Declared by `dart:web_gl`. Use `static const int MIN_PROGRAM_TEXEL_OFFSET;` on `WebGL`.
  static const int MIN_PROGRAM_TEXEL_OFFSET;

  /// Declared by `dart:web_gl`. Use `static const int MIRRORED_REPEAT;` on `WebGL`.
  static const int MIRRORED_REPEAT;

  /// Declared by `dart:web_gl`. Use `static const int NEAREST;` on `WebGL`.
  static const int NEAREST;

  /// Declared by `dart:web_gl`. Use `static const int NEAREST_MIPMAP_LINEAR;` on `WebGL`.
  static const int NEAREST_MIPMAP_LINEAR;

  /// Declared by `dart:web_gl`. Use `static const int NEAREST_MIPMAP_NEAREST;` on `WebGL`.
  static const int NEAREST_MIPMAP_NEAREST;

  /// Declared by `dart:web_gl`. Use `static const int NEVER;` on `WebGL`.
  static const int NEVER;

  /// Declared by `dart:web_gl`. Use `static const int NICEST;` on `WebGL`.
  static const int NICEST;

  /// Declared by `dart:web_gl`. Use `static const int NONE;` on `WebGL`.
  static const int NONE;

  /// Declared by `dart:web_gl`. Use `static const int NOTEQUAL;` on `WebGL`.
  static const int NOTEQUAL;

  /// Declared by `dart:web_gl`. Use `static const int NO_ERROR;` on `WebGL`.
  static const int NO_ERROR;

  /// Declared by `dart:web_gl`. Use `static const int OBJECT_TYPE;` on `WebGL`.
  static const int OBJECT_TYPE;

  /// Declared by `dart:web_gl`. Use `static const int ONE;` on `WebGL`.
  static const int ONE;

  /// Declared by `dart:web_gl`. Use `static const int ONE_MINUS_CONSTANT_ALPHA;` on `WebGL`.
  static const int ONE_MINUS_CONSTANT_ALPHA;

  /// Declared by `dart:web_gl`. Use `static const int ONE_MINUS_CONSTANT_COLOR;` on `WebGL`.
  static const int ONE_MINUS_CONSTANT_COLOR;

  /// Declared by `dart:web_gl`. Use `static const int ONE_MINUS_DST_ALPHA;` on `WebGL`.
  static const int ONE_MINUS_DST_ALPHA;

  /// Declared by `dart:web_gl`. Use `static const int ONE_MINUS_DST_COLOR;` on `WebGL`.
  static const int ONE_MINUS_DST_COLOR;

  /// Declared by `dart:web_gl`. Use `static const int ONE_MINUS_SRC_ALPHA;` on `WebGL`.
  static const int ONE_MINUS_SRC_ALPHA;

  /// Declared by `dart:web_gl`. Use `static const int ONE_MINUS_SRC_COLOR;` on `WebGL`.
  static const int ONE_MINUS_SRC_COLOR;

  /// Declared by `dart:web_gl`. Use `static const int OUT_OF_MEMORY;` on `WebGL`.
  static const int OUT_OF_MEMORY;

  /// Declared by `dart:web_gl`. Use `static const int PACK_ALIGNMENT;` on `WebGL`.
  static const int PACK_ALIGNMENT;

  /// Declared by `dart:web_gl`. Use `static const int PACK_ROW_LENGTH;` on `WebGL`.
  static const int PACK_ROW_LENGTH;

  /// Declared by `dart:web_gl`. Use `static const int PACK_SKIP_PIXELS;` on `WebGL`.
  static const int PACK_SKIP_PIXELS;

  /// Declared by `dart:web_gl`. Use `static const int PACK_SKIP_ROWS;` on `WebGL`.
  static const int PACK_SKIP_ROWS;

  /// Declared by `dart:web_gl`. Use `static const int PIXEL_PACK_BUFFER;` on `WebGL`.
  static const int PIXEL_PACK_BUFFER;

  /// Declared by `dart:web_gl`. Use `static const int PIXEL_PACK_BUFFER_BINDING;` on `WebGL`.
  static const int PIXEL_PACK_BUFFER_BINDING;

  /// Declared by `dart:web_gl`. Use `static const int PIXEL_UNPACK_BUFFER;` on `WebGL`.
  static const int PIXEL_UNPACK_BUFFER;

  /// Declared by `dart:web_gl`. Use `static const int PIXEL_UNPACK_BUFFER_BINDING;` on `WebGL`.
  static const int PIXEL_UNPACK_BUFFER_BINDING;

  /// Declared by `dart:web_gl`. Use `static const int POINTS;` on `WebGL`.
  static const int POINTS;

  /// Declared by `dart:web_gl`. Use `static const int POLYGON_OFFSET_FACTOR;` on `WebGL`.
  static const int POLYGON_OFFSET_FACTOR;

  /// Declared by `dart:web_gl`. Use `static const int POLYGON_OFFSET_FILL;` on `WebGL`.
  static const int POLYGON_OFFSET_FILL;

  /// Declared by `dart:web_gl`. Use `static const int POLYGON_OFFSET_UNITS;` on `WebGL`.
  static const int POLYGON_OFFSET_UNITS;

  /// Declared by `dart:web_gl`. Use `static const int QUERY_RESULT;` on `WebGL`.
  static const int QUERY_RESULT;

  /// Declared by `dart:web_gl`. Use `static const int QUERY_RESULT_AVAILABLE;` on `WebGL`.
  static const int QUERY_RESULT_AVAILABLE;

  /// Declared by `dart:web_gl`. Use `static const int R8;` on `WebGL`.
  static const int R8;

  /// Declared by `dart:web_gl`. Use `static const int R8I;` on `WebGL`.
  static const int R8I;

  /// Declared by `dart:web_gl`. Use `static const int R8UI;` on `WebGL`.
  static const int R8UI;

  /// Declared by `dart:web_gl`. Use `static const int R8_SNORM;` on `WebGL`.
  static const int R8_SNORM;

  /// Declared by `dart:web_gl`. Use `static const int R11F_G11F_B10F;` on `WebGL`.
  static const int R11F_G11F_B10F;

  /// Declared by `dart:web_gl`. Use `static const int R16F;` on `WebGL`.
  static const int R16F;

  /// Declared by `dart:web_gl`. Use `static const int R16I;` on `WebGL`.
  static const int R16I;

  /// Declared by `dart:web_gl`. Use `static const int R16UI;` on `WebGL`.
  static const int R16UI;

  /// Declared by `dart:web_gl`. Use `static const int R32F;` on `WebGL`.
  static const int R32F;

  /// Declared by `dart:web_gl`. Use `static const int R32I;` on `WebGL`.
  static const int R32I;

  /// Declared by `dart:web_gl`. Use `static const int R32UI;` on `WebGL`.
  static const int R32UI;

  /// Declared by `dart:web_gl`. Use `static const int RASTERIZER_DISCARD;` on `WebGL`.
  static const int RASTERIZER_DISCARD;

  /// Declared by `dart:web_gl`. Use `static const int READ_BUFFER;` on `WebGL`.
  static const int READ_BUFFER;

  /// Declared by `dart:web_gl`. Use `static const int READ_FRAMEBUFFER;` on `WebGL`.
  static const int READ_FRAMEBUFFER;

  /// Declared by `dart:web_gl`. Use `static const int READ_FRAMEBUFFER_BINDING;` on `WebGL`.
  static const int READ_FRAMEBUFFER_BINDING;

  /// Declared by `dart:web_gl`. Use `static const int RED;` on `WebGL`.
  static const int RED;

  /// Declared by `dart:web_gl`. Use `static const int RED_BITS;` on `WebGL`.
  static const int RED_BITS;

  /// Declared by `dart:web_gl`. Use `static const int RED_INTEGER;` on `WebGL`.
  static const int RED_INTEGER;

  /// Declared by `dart:web_gl`. Use `static const int RENDERBUFFER;` on `WebGL`.
  static const int RENDERBUFFER;

  /// Declared by `dart:web_gl`. Use `static const int RENDERBUFFER_ALPHA_SIZE;` on `WebGL`.
  static const int RENDERBUFFER_ALPHA_SIZE;

  /// Declared by `dart:web_gl`. Use `static const int RENDERBUFFER_BINDING;` on `WebGL`.
  static const int RENDERBUFFER_BINDING;

  /// Declared by `dart:web_gl`. Use `static const int RENDERBUFFER_BLUE_SIZE;` on `WebGL`.
  static const int RENDERBUFFER_BLUE_SIZE;

  /// Declared by `dart:web_gl`. Use `static const int RENDERBUFFER_DEPTH_SIZE;` on `WebGL`.
  static const int RENDERBUFFER_DEPTH_SIZE;

  /// Declared by `dart:web_gl`. Use `static const int RENDERBUFFER_GREEN_SIZE;` on `WebGL`.
  static const int RENDERBUFFER_GREEN_SIZE;

  /// Declared by `dart:web_gl`. Use `static const int RENDERBUFFER_HEIGHT;` on `WebGL`.
  static const int RENDERBUFFER_HEIGHT;

  /// Declared by `dart:web_gl`. Use `static const int RENDERBUFFER_INTERNAL_FORMAT;` on `WebGL`.
  static const int RENDERBUFFER_INTERNAL_FORMAT;

  /// Declared by `dart:web_gl`. Use `static const int RENDERBUFFER_RED_SIZE;` on `WebGL`.
  static const int RENDERBUFFER_RED_SIZE;

  /// Declared by `dart:web_gl`. Use `static const int RENDERBUFFER_SAMPLES;` on `WebGL`.
  static const int RENDERBUFFER_SAMPLES;

  /// Declared by `dart:web_gl`. Use `static const int RENDERBUFFER_STENCIL_SIZE;` on `WebGL`.
  static const int RENDERBUFFER_STENCIL_SIZE;

  /// Declared by `dart:web_gl`. Use `static const int RENDERBUFFER_WIDTH;` on `WebGL`.
  static const int RENDERBUFFER_WIDTH;

  /// Declared by `dart:web_gl`. Use `static const int RENDERER;` on `WebGL`.
  static const int RENDERER;

  /// Declared by `dart:web_gl`. Use `static const int REPEAT;` on `WebGL`.
  static const int REPEAT;

  /// Declared by `dart:web_gl`. Use `static const int REPLACE;` on `WebGL`.
  static const int REPLACE;

  /// Declared by `dart:web_gl`. Use `static const int RG;` on `WebGL`.
  static const int RG;

  /// Declared by `dart:web_gl`. Use `static const int RG8;` on `WebGL`.
  static const int RG8;

  /// Declared by `dart:web_gl`. Use `static const int RG8I;` on `WebGL`.
  static const int RG8I;

  /// Declared by `dart:web_gl`. Use `static const int RG8UI;` on `WebGL`.
  static const int RG8UI;

  /// Declared by `dart:web_gl`. Use `static const int RG8_SNORM;` on `WebGL`.
  static const int RG8_SNORM;

  /// Declared by `dart:web_gl`. Use `static const int RG16F;` on `WebGL`.
  static const int RG16F;

  /// Declared by `dart:web_gl`. Use `static const int RG16I;` on `WebGL`.
  static const int RG16I;

  /// Declared by `dart:web_gl`. Use `static const int RG16UI;` on `WebGL`.
  static const int RG16UI;

  /// Declared by `dart:web_gl`. Use `static const int RG32F;` on `WebGL`.
  static const int RG32F;

  /// Declared by `dart:web_gl`. Use `static const int RG32I;` on `WebGL`.
  static const int RG32I;

  /// Declared by `dart:web_gl`. Use `static const int RG32UI;` on `WebGL`.
  static const int RG32UI;

  /// Declared by `dart:web_gl`. Use `static const int RGB;` on `WebGL`.
  static const int RGB;

  /// Declared by `dart:web_gl`. Use `static const int RGB5_A1;` on `WebGL`.
  static const int RGB5_A1;

  /// Declared by `dart:web_gl`. Use `static const int RGB8;` on `WebGL`.
  static const int RGB8;

  /// Declared by `dart:web_gl`. Use `static const int RGB8I;` on `WebGL`.
  static const int RGB8I;

  /// Declared by `dart:web_gl`. Use `static const int RGB8UI;` on `WebGL`.
  static const int RGB8UI;

  /// Declared by `dart:web_gl`. Use `static const int RGB8_SNORM;` on `WebGL`.
  static const int RGB8_SNORM;

  /// Declared by `dart:web_gl`. Use `static const int RGB9_E5;` on `WebGL`.
  static const int RGB9_E5;

  /// Declared by `dart:web_gl`. Use `static const int RGB10_A2;` on `WebGL`.
  static const int RGB10_A2;

  /// Declared by `dart:web_gl`. Use `static const int RGB10_A2UI;` on `WebGL`.
  static const int RGB10_A2UI;

  /// Declared by `dart:web_gl`. Use `static const int RGB16F;` on `WebGL`.
  static const int RGB16F;

  /// Declared by `dart:web_gl`. Use `static const int RGB16I;` on `WebGL`.
  static const int RGB16I;

  /// Declared by `dart:web_gl`. Use `static const int RGB16UI;` on `WebGL`.
  static const int RGB16UI;

  /// Declared by `dart:web_gl`. Use `static const int RGB32F;` on `WebGL`.
  static const int RGB32F;

  /// Declared by `dart:web_gl`. Use `static const int RGB32I;` on `WebGL`.
  static const int RGB32I;

  /// Declared by `dart:web_gl`. Use `static const int RGB32UI;` on `WebGL`.
  static const int RGB32UI;

  /// Declared by `dart:web_gl`. Use `static const int RGB565;` on `WebGL`.
  static const int RGB565;

  /// Declared by `dart:web_gl`. Use `static const int RGBA;` on `WebGL`.
  static const int RGBA;

  /// Declared by `dart:web_gl`. Use `static const int RGBA4;` on `WebGL`.
  static const int RGBA4;

  /// Declared by `dart:web_gl`. Use `static const int RGBA8;` on `WebGL`.
  static const int RGBA8;

  /// Declared by `dart:web_gl`. Use `static const int RGBA8I;` on `WebGL`.
  static const int RGBA8I;

  /// Declared by `dart:web_gl`. Use `static const int RGBA8UI;` on `WebGL`.
  static const int RGBA8UI;

  /// Declared by `dart:web_gl`. Use `static const int RGBA8_SNORM;` on `WebGL`.
  static const int RGBA8_SNORM;

  /// Declared by `dart:web_gl`. Use `static const int RGBA16F;` on `WebGL`.
  static const int RGBA16F;

  /// Declared by `dart:web_gl`. Use `static const int RGBA16I;` on `WebGL`.
  static const int RGBA16I;

  /// Declared by `dart:web_gl`. Use `static const int RGBA16UI;` on `WebGL`.
  static const int RGBA16UI;

  /// Declared by `dart:web_gl`. Use `static const int RGBA32F;` on `WebGL`.
  static const int RGBA32F;

  /// Declared by `dart:web_gl`. Use `static const int RGBA32I;` on `WebGL`.
  static const int RGBA32I;

  /// Declared by `dart:web_gl`. Use `static const int RGBA32UI;` on `WebGL`.
  static const int RGBA32UI;

  /// Declared by `dart:web_gl`. Use `static const int RGBA_INTEGER;` on `WebGL`.
  static const int RGBA_INTEGER;

  /// Declared by `dart:web_gl`. Use `static const int RGB_INTEGER;` on `WebGL`.
  static const int RGB_INTEGER;

  /// Declared by `dart:web_gl`. Use `static const int RG_INTEGER;` on `WebGL`.
  static const int RG_INTEGER;

  /// Declared by `dart:web_gl`. Use `static const int SAMPLER_2D;` on `WebGL`.
  static const int SAMPLER_2D;

  /// Declared by `dart:web_gl`. Use `static const int SAMPLER_2D_ARRAY;` on `WebGL`.
  static const int SAMPLER_2D_ARRAY;

  /// Declared by `dart:web_gl`. Use `static const int SAMPLER_2D_ARRAY_SHADOW;` on `WebGL`.
  static const int SAMPLER_2D_ARRAY_SHADOW;

  /// Declared by `dart:web_gl`. Use `static const int SAMPLER_2D_SHADOW;` on `WebGL`.
  static const int SAMPLER_2D_SHADOW;

  /// Declared by `dart:web_gl`. Use `static const int SAMPLER_3D;` on `WebGL`.
  static const int SAMPLER_3D;

  /// Declared by `dart:web_gl`. Use `static const int SAMPLER_BINDING;` on `WebGL`.
  static const int SAMPLER_BINDING;

  /// Declared by `dart:web_gl`. Use `static const int SAMPLER_CUBE;` on `WebGL`.
  static const int SAMPLER_CUBE;

  /// Declared by `dart:web_gl`. Use `static const int SAMPLER_CUBE_SHADOW;` on `WebGL`.
  static const int SAMPLER_CUBE_SHADOW;

  /// Declared by `dart:web_gl`. Use `static const int SAMPLES;` on `WebGL`.
  static const int SAMPLES;

  /// Declared by `dart:web_gl`. Use `static const int SAMPLE_ALPHA_TO_COVERAGE;` on `WebGL`.
  static const int SAMPLE_ALPHA_TO_COVERAGE;

  /// Declared by `dart:web_gl`. Use `static const int SAMPLE_BUFFERS;` on `WebGL`.
  static const int SAMPLE_BUFFERS;

  /// Declared by `dart:web_gl`. Use `static const int SAMPLE_COVERAGE;` on `WebGL`.
  static const int SAMPLE_COVERAGE;

  /// Declared by `dart:web_gl`. Use `static const int SAMPLE_COVERAGE_INVERT;` on `WebGL`.
  static const int SAMPLE_COVERAGE_INVERT;

  /// Declared by `dart:web_gl`. Use `static const int SAMPLE_COVERAGE_VALUE;` on `WebGL`.
  static const int SAMPLE_COVERAGE_VALUE;

  /// Declared by `dart:web_gl`. Use `static const int SCISSOR_BOX;` on `WebGL`.
  static const int SCISSOR_BOX;

  /// Declared by `dart:web_gl`. Use `static const int SCISSOR_TEST;` on `WebGL`.
  static const int SCISSOR_TEST;

  /// Declared by `dart:web_gl`. Use `static const int SEPARATE_ATTRIBS;` on `WebGL`.
  static const int SEPARATE_ATTRIBS;

  /// Declared by `dart:web_gl`. Use `static const int SHADER_TYPE;` on `WebGL`.
  static const int SHADER_TYPE;

  /// Declared by `dart:web_gl`. Use `static const int SHADING_LANGUAGE_VERSION;` on `WebGL`.
  static const int SHADING_LANGUAGE_VERSION;

  /// Declared by `dart:web_gl`. Use `static const int SHORT;` on `WebGL`.
  static const int SHORT;

  /// Declared by `dart:web_gl`. Use `static const int SIGNALED;` on `WebGL`.
  static const int SIGNALED;

  /// Declared by `dart:web_gl`. Use `static const int SIGNED_NORMALIZED;` on `WebGL`.
  static const int SIGNED_NORMALIZED;

  /// Declared by `dart:web_gl`. Use `static const int SRC_ALPHA;` on `WebGL`.
  static const int SRC_ALPHA;

  /// Declared by `dart:web_gl`. Use `static const int SRC_ALPHA_SATURATE;` on `WebGL`.
  static const int SRC_ALPHA_SATURATE;

  /// Declared by `dart:web_gl`. Use `static const int SRC_COLOR;` on `WebGL`.
  static const int SRC_COLOR;

  /// Declared by `dart:web_gl`. Use `static const int SRGB;` on `WebGL`.
  static const int SRGB;

  /// Declared by `dart:web_gl`. Use `static const int SRGB8;` on `WebGL`.
  static const int SRGB8;

  /// Declared by `dart:web_gl`. Use `static const int SRGB8_ALPHA8;` on `WebGL`.
  static const int SRGB8_ALPHA8;

  /// Declared by `dart:web_gl`. Use `static const int STATIC_COPY;` on `WebGL`.
  static const int STATIC_COPY;

  /// Declared by `dart:web_gl`. Use `static const int STATIC_DRAW;` on `WebGL`.
  static const int STATIC_DRAW;

  /// Declared by `dart:web_gl`. Use `static const int STATIC_READ;` on `WebGL`.
  static const int STATIC_READ;

  /// Declared by `dart:web_gl`. Use `static const int STENCIL;` on `WebGL`.
  static const int STENCIL;

  /// Declared by `dart:web_gl`. Use `static const int STENCIL_ATTACHMENT;` on `WebGL`.
  static const int STENCIL_ATTACHMENT;

  /// Declared by `dart:web_gl`. Use `static const int STENCIL_BACK_FAIL;` on `WebGL`.
  static const int STENCIL_BACK_FAIL;

  /// Declared by `dart:web_gl`. Use `static const int STENCIL_BACK_FUNC;` on `WebGL`.
  static const int STENCIL_BACK_FUNC;

  /// Declared by `dart:web_gl`. Use `static const int STENCIL_BACK_PASS_DEPTH_FAIL;` on `WebGL`.
  static const int STENCIL_BACK_PASS_DEPTH_FAIL;

  /// Declared by `dart:web_gl`. Use `static const int STENCIL_BACK_PASS_DEPTH_PASS;` on `WebGL`.
  static const int STENCIL_BACK_PASS_DEPTH_PASS;

  /// Declared by `dart:web_gl`. Use `static const int STENCIL_BACK_REF;` on `WebGL`.
  static const int STENCIL_BACK_REF;

  /// Declared by `dart:web_gl`. Use `static const int STENCIL_BACK_VALUE_MASK;` on `WebGL`.
  static const int STENCIL_BACK_VALUE_MASK;

  /// Declared by `dart:web_gl`. Use `static const int STENCIL_BACK_WRITEMASK;` on `WebGL`.
  static const int STENCIL_BACK_WRITEMASK;

  /// Declared by `dart:web_gl`. Use `static const int STENCIL_BITS;` on `WebGL`.
  static const int STENCIL_BITS;

  /// Declared by `dart:web_gl`. Use `static const int STENCIL_BUFFER_BIT;` on `WebGL`.
  static const int STENCIL_BUFFER_BIT;

  /// Declared by `dart:web_gl`. Use `static const int STENCIL_CLEAR_VALUE;` on `WebGL`.
  static const int STENCIL_CLEAR_VALUE;

  /// Declared by `dart:web_gl`. Use `static const int STENCIL_FAIL;` on `WebGL`.
  static const int STENCIL_FAIL;

  /// Declared by `dart:web_gl`. Use `static const int STENCIL_FUNC;` on `WebGL`.
  static const int STENCIL_FUNC;

  /// Declared by `dart:web_gl`. Use `static const int STENCIL_INDEX8;` on `WebGL`.
  static const int STENCIL_INDEX8;

  /// Declared by `dart:web_gl`. Use `static const int STENCIL_PASS_DEPTH_FAIL;` on `WebGL`.
  static const int STENCIL_PASS_DEPTH_FAIL;

  /// Declared by `dart:web_gl`. Use `static const int STENCIL_PASS_DEPTH_PASS;` on `WebGL`.
  static const int STENCIL_PASS_DEPTH_PASS;

  /// Declared by `dart:web_gl`. Use `static const int STENCIL_REF;` on `WebGL`.
  static const int STENCIL_REF;

  /// Declared by `dart:web_gl`. Use `static const int STENCIL_TEST;` on `WebGL`.
  static const int STENCIL_TEST;

  /// Declared by `dart:web_gl`. Use `static const int STENCIL_VALUE_MASK;` on `WebGL`.
  static const int STENCIL_VALUE_MASK;

  /// Declared by `dart:web_gl`. Use `static const int STENCIL_WRITEMASK;` on `WebGL`.
  static const int STENCIL_WRITEMASK;

  /// Declared by `dart:web_gl`. Use `static const int STREAM_COPY;` on `WebGL`.
  static const int STREAM_COPY;

  /// Declared by `dart:web_gl`. Use `static const int STREAM_DRAW;` on `WebGL`.
  static const int STREAM_DRAW;

  /// Declared by `dart:web_gl`. Use `static const int STREAM_READ;` on `WebGL`.
  static const int STREAM_READ;

  /// Declared by `dart:web_gl`. Use `static const int SUBPIXEL_BITS;` on `WebGL`.
  static const int SUBPIXEL_BITS;

  /// Declared by `dart:web_gl`. Use `static const int SYNC_CONDITION;` on `WebGL`.
  static const int SYNC_CONDITION;

  /// Declared by `dart:web_gl`. Use `static const int SYNC_FENCE;` on `WebGL`.
  static const int SYNC_FENCE;

  /// Declared by `dart:web_gl`. Use `static const int SYNC_FLAGS;` on `WebGL`.
  static const int SYNC_FLAGS;

  /// Declared by `dart:web_gl`. Use `static const int SYNC_FLUSH_COMMANDS_BIT;` on `WebGL`.
  static const int SYNC_FLUSH_COMMANDS_BIT;

  /// Declared by `dart:web_gl`. Use `static const int SYNC_GPU_COMMANDS_COMPLETE;` on `WebGL`.
  static const int SYNC_GPU_COMMANDS_COMPLETE;

  /// Declared by `dart:web_gl`. Use `static const int SYNC_STATUS;` on `WebGL`.
  static const int SYNC_STATUS;

  /// Declared by `dart:web_gl`. Use `static const int TEXTURE;` on `WebGL`.
  static const int TEXTURE;

  /// Declared by `dart:web_gl`. Use `static const int TEXTURE0;` on `WebGL`.
  static const int TEXTURE0;

  /// Declared by `dart:web_gl`. Use `static const int TEXTURE1;` on `WebGL`.
  static const int TEXTURE1;

  /// Declared by `dart:web_gl`. Use `static const int TEXTURE2;` on `WebGL`.
  static const int TEXTURE2;

  /// Declared by `dart:web_gl`. Use `static const int TEXTURE3;` on `WebGL`.
  static const int TEXTURE3;

  /// Declared by `dart:web_gl`. Use `static const int TEXTURE4;` on `WebGL`.
  static const int TEXTURE4;

  /// Declared by `dart:web_gl`. Use `static const int TEXTURE5;` on `WebGL`.
  static const int TEXTURE5;

  /// Declared by `dart:web_gl`. Use `static const int TEXTURE6;` on `WebGL`.
  static const int TEXTURE6;

  /// Declared by `dart:web_gl`. Use `static const int TEXTURE7;` on `WebGL`.
  static const int TEXTURE7;

  /// Declared by `dart:web_gl`. Use `static const int TEXTURE8;` on `WebGL`.
  static const int TEXTURE8;

  /// Declared by `dart:web_gl`. Use `static const int TEXTURE9;` on `WebGL`.
  static const int TEXTURE9;

  /// Declared by `dart:web_gl`. Use `static const int TEXTURE10;` on `WebGL`.
  static const int TEXTURE10;

  /// Declared by `dart:web_gl`. Use `static const int TEXTURE11;` on `WebGL`.
  static const int TEXTURE11;

  /// Declared by `dart:web_gl`. Use `static const int TEXTURE12;` on `WebGL`.
  static const int TEXTURE12;

  /// Declared by `dart:web_gl`. Use `static const int TEXTURE13;` on `WebGL`.
  static const int TEXTURE13;

  /// Declared by `dart:web_gl`. Use `static const int TEXTURE14;` on `WebGL`.
  static const int TEXTURE14;

  /// Declared by `dart:web_gl`. Use `static const int TEXTURE15;` on `WebGL`.
  static const int TEXTURE15;

  /// Declared by `dart:web_gl`. Use `static const int TEXTURE16;` on `WebGL`.
  static const int TEXTURE16;

  /// Declared by `dart:web_gl`. Use `static const int TEXTURE17;` on `WebGL`.
  static const int TEXTURE17;

  /// Declared by `dart:web_gl`. Use `static const int TEXTURE18;` on `WebGL`.
  static const int TEXTURE18;

  /// Declared by `dart:web_gl`. Use `static const int TEXTURE19;` on `WebGL`.
  static const int TEXTURE19;

  /// Declared by `dart:web_gl`. Use `static const int TEXTURE20;` on `WebGL`.
  static const int TEXTURE20;

  /// Declared by `dart:web_gl`. Use `static const int TEXTURE21;` on `WebGL`.
  static const int TEXTURE21;

  /// Declared by `dart:web_gl`. Use `static const int TEXTURE22;` on `WebGL`.
  static const int TEXTURE22;

  /// Declared by `dart:web_gl`. Use `static const int TEXTURE23;` on `WebGL`.
  static const int TEXTURE23;

  /// Declared by `dart:web_gl`. Use `static const int TEXTURE24;` on `WebGL`.
  static const int TEXTURE24;

  /// Declared by `dart:web_gl`. Use `static const int TEXTURE25;` on `WebGL`.
  static const int TEXTURE25;

  /// Declared by `dart:web_gl`. Use `static const int TEXTURE26;` on `WebGL`.
  static const int TEXTURE26;

  /// Declared by `dart:web_gl`. Use `static const int TEXTURE27;` on `WebGL`.
  static const int TEXTURE27;

  /// Declared by `dart:web_gl`. Use `static const int TEXTURE28;` on `WebGL`.
  static const int TEXTURE28;

  /// Declared by `dart:web_gl`. Use `static const int TEXTURE29;` on `WebGL`.
  static const int TEXTURE29;

  /// Declared by `dart:web_gl`. Use `static const int TEXTURE30;` on `WebGL`.
  static const int TEXTURE30;

  /// Declared by `dart:web_gl`. Use `static const int TEXTURE31;` on `WebGL`.
  static const int TEXTURE31;

  /// Declared by `dart:web_gl`. Use `static const int TEXTURE_2D;` on `WebGL`.
  static const int TEXTURE_2D;

  /// Declared by `dart:web_gl`. Use `static const int TEXTURE_2D_ARRAY;` on `WebGL`.
  static const int TEXTURE_2D_ARRAY;

  /// Declared by `dart:web_gl`. Use `static const int TEXTURE_3D;` on `WebGL`.
  static const int TEXTURE_3D;

  /// Declared by `dart:web_gl`. Use `static const int TEXTURE_BASE_LEVEL;` on `WebGL`.
  static const int TEXTURE_BASE_LEVEL;

  /// Declared by `dart:web_gl`. Use `static const int TEXTURE_BINDING_2D;` on `WebGL`.
  static const int TEXTURE_BINDING_2D;

  /// Declared by `dart:web_gl`. Use `static const int TEXTURE_BINDING_2D_ARRAY;` on `WebGL`.
  static const int TEXTURE_BINDING_2D_ARRAY;

  /// Declared by `dart:web_gl`. Use `static const int TEXTURE_BINDING_3D;` on `WebGL`.
  static const int TEXTURE_BINDING_3D;

  /// Declared by `dart:web_gl`. Use `static const int TEXTURE_BINDING_CUBE_MAP;` on `WebGL`.
  static const int TEXTURE_BINDING_CUBE_MAP;

  /// Declared by `dart:web_gl`. Use `static const int TEXTURE_COMPARE_FUNC;` on `WebGL`.
  static const int TEXTURE_COMPARE_FUNC;

  /// Declared by `dart:web_gl`. Use `static const int TEXTURE_COMPARE_MODE;` on `WebGL`.
  static const int TEXTURE_COMPARE_MODE;

  /// Declared by `dart:web_gl`. Use `static const int TEXTURE_CUBE_MAP;` on `WebGL`.
  static const int TEXTURE_CUBE_MAP;

  /// Declared by `dart:web_gl`. Use `static const int TEXTURE_CUBE_MAP_NEGATIVE_X;` on `WebGL`.
  static const int TEXTURE_CUBE_MAP_NEGATIVE_X;

  /// Declared by `dart:web_gl`. Use `static const int TEXTURE_CUBE_MAP_NEGATIVE_Y;` on `WebGL`.
  static const int TEXTURE_CUBE_MAP_NEGATIVE_Y;

  /// Declared by `dart:web_gl`. Use `static const int TEXTURE_CUBE_MAP_NEGATIVE_Z;` on `WebGL`.
  static const int TEXTURE_CUBE_MAP_NEGATIVE_Z;

  /// Declared by `dart:web_gl`. Use `static const int TEXTURE_CUBE_MAP_POSITIVE_X;` on `WebGL`.
  static const int TEXTURE_CUBE_MAP_POSITIVE_X;

  /// Declared by `dart:web_gl`. Use `static const int TEXTURE_CUBE_MAP_POSITIVE_Y;` on `WebGL`.
  static const int TEXTURE_CUBE_MAP_POSITIVE_Y;

  /// Declared by `dart:web_gl`. Use `static const int TEXTURE_CUBE_MAP_POSITIVE_Z;` on `WebGL`.
  static const int TEXTURE_CUBE_MAP_POSITIVE_Z;

  /// Declared by `dart:web_gl`. Use `static const int TEXTURE_IMMUTABLE_FORMAT;` on `WebGL`.
  static const int TEXTURE_IMMUTABLE_FORMAT;

  /// Declared by `dart:web_gl`. Use `static const int TEXTURE_IMMUTABLE_LEVELS;` on `WebGL`.
  static const int TEXTURE_IMMUTABLE_LEVELS;

  /// Declared by `dart:web_gl`. Use `static const int TEXTURE_MAG_FILTER;` on `WebGL`.
  static const int TEXTURE_MAG_FILTER;

  /// Declared by `dart:web_gl`. Use `static const int TEXTURE_MAX_LEVEL;` on `WebGL`.
  static const int TEXTURE_MAX_LEVEL;

  /// Declared by `dart:web_gl`. Use `static const int TEXTURE_MAX_LOD;` on `WebGL`.
  static const int TEXTURE_MAX_LOD;

  /// Declared by `dart:web_gl`. Use `static const int TEXTURE_MIN_FILTER;` on `WebGL`.
  static const int TEXTURE_MIN_FILTER;

  /// Declared by `dart:web_gl`. Use `static const int TEXTURE_MIN_LOD;` on `WebGL`.
  static const int TEXTURE_MIN_LOD;

  /// Declared by `dart:web_gl`. Use `static const int TEXTURE_WRAP_R;` on `WebGL`.
  static const int TEXTURE_WRAP_R;

  /// Declared by `dart:web_gl`. Use `static const int TEXTURE_WRAP_S;` on `WebGL`.
  static const int TEXTURE_WRAP_S;

  /// Declared by `dart:web_gl`. Use `static const int TEXTURE_WRAP_T;` on `WebGL`.
  static const int TEXTURE_WRAP_T;

  /// Declared by `dart:web_gl`. Use `static const int TIMEOUT_EXPIRED;` on `WebGL`.
  static const int TIMEOUT_EXPIRED;

  /// Declared by `dart:web_gl`. Use `static const int TIMEOUT_IGNORED;` on `WebGL`.
  static const int TIMEOUT_IGNORED;

  /// Declared by `dart:web_gl`. Use `static const int TRANSFORM_FEEDBACK;` on `WebGL`.
  static const int TRANSFORM_FEEDBACK;

  /// Declared by `dart:web_gl`. Use `static const int TRANSFORM_FEEDBACK_ACTIVE;` on `WebGL`.
  static const int TRANSFORM_FEEDBACK_ACTIVE;

  /// Declared by `dart:web_gl`. Use `static const int TRANSFORM_FEEDBACK_BINDING;` on `WebGL`.
  static const int TRANSFORM_FEEDBACK_BINDING;

  /// Declared by `dart:web_gl`. Use `static const int TRANSFORM_FEEDBACK_BUFFER;` on `WebGL`.
  static const int TRANSFORM_FEEDBACK_BUFFER;

  /// Declared by `dart:web_gl`. Use `static const int TRANSFORM_FEEDBACK_BUFFER_BINDING;` on `WebGL`.
  static const int TRANSFORM_FEEDBACK_BUFFER_BINDING;

  /// Declared by `dart:web_gl`. Use `static const int TRANSFORM_FEEDBACK_BUFFER_MODE;` on `WebGL`.
  static const int TRANSFORM_FEEDBACK_BUFFER_MODE;

  /// Declared by `dart:web_gl`. Use `static const int TRANSFORM_FEEDBACK_BUFFER_SIZE;` on `WebGL`.
  static const int TRANSFORM_FEEDBACK_BUFFER_SIZE;

  /// Declared by `dart:web_gl`. Use `static const int TRANSFORM_FEEDBACK_BUFFER_START;` on `WebGL`.
  static const int TRANSFORM_FEEDBACK_BUFFER_START;

  /// Declared by `dart:web_gl`. Use `static const int TRANSFORM_FEEDBACK_PAUSED;` on `WebGL`.
  static const int TRANSFORM_FEEDBACK_PAUSED;

  /// Declared by `dart:web_gl`. Use `static const int TRANSFORM_FEEDBACK_PRIMITIVES_WRITTEN;` on `WebGL`.
  static const int TRANSFORM_FEEDBACK_PRIMITIVES_WRITTEN;

  /// Declared by `dart:web_gl`. Use `static const int TRANSFORM_FEEDBACK_VARYINGS;` on `WebGL`.
  static const int TRANSFORM_FEEDBACK_VARYINGS;

  /// Declared by `dart:web_gl`. Use `static const int TRIANGLES;` on `WebGL`.
  static const int TRIANGLES;

  /// Declared by `dart:web_gl`. Use `static const int TRIANGLE_FAN;` on `WebGL`.
  static const int TRIANGLE_FAN;

  /// Declared by `dart:web_gl`. Use `static const int TRIANGLE_STRIP;` on `WebGL`.
  static const int TRIANGLE_STRIP;

  /// Declared by `dart:web_gl`. Use `static const int UNIFORM_ARRAY_STRIDE;` on `WebGL`.
  static const int UNIFORM_ARRAY_STRIDE;

  /// Declared by `dart:web_gl`. Use `static const int UNIFORM_BLOCK_ACTIVE_UNIFORMS;` on `WebGL`.
  static const int UNIFORM_BLOCK_ACTIVE_UNIFORMS;

  /// Declared by `dart:web_gl`. Use `static const int UNIFORM_BLOCK_ACTIVE_UNIFORM_INDICES;` on `WebGL`.
  static const int UNIFORM_BLOCK_ACTIVE_UNIFORM_INDICES;

  /// Declared by `dart:web_gl`. Use `static const int UNIFORM_BLOCK_BINDING;` on `WebGL`.
  static const int UNIFORM_BLOCK_BINDING;

  /// Declared by `dart:web_gl`. Use `static const int UNIFORM_BLOCK_DATA_SIZE;` on `WebGL`.
  static const int UNIFORM_BLOCK_DATA_SIZE;

  /// Declared by `dart:web_gl`. Use `static const int UNIFORM_BLOCK_INDEX;` on `WebGL`.
  static const int UNIFORM_BLOCK_INDEX;

  /// Declared by `dart:web_gl`. Use `static const int UNIFORM_BLOCK_REFERENCED_BY_FRAGMENT_SHADER;` on `WebGL`.
  static const int UNIFORM_BLOCK_REFERENCED_BY_FRAGMENT_SHADER;

  /// Declared by `dart:web_gl`. Use `static const int UNIFORM_BLOCK_REFERENCED_BY_VERTEX_SHADER;` on `WebGL`.
  static const int UNIFORM_BLOCK_REFERENCED_BY_VERTEX_SHADER;

  /// Declared by `dart:web_gl`. Use `static const int UNIFORM_BUFFER;` on `WebGL`.
  static const int UNIFORM_BUFFER;

  /// Declared by `dart:web_gl`. Use `static const int UNIFORM_BUFFER_BINDING;` on `WebGL`.
  static const int UNIFORM_BUFFER_BINDING;

  /// Declared by `dart:web_gl`. Use `static const int UNIFORM_BUFFER_OFFSET_ALIGNMENT;` on `WebGL`.
  static const int UNIFORM_BUFFER_OFFSET_ALIGNMENT;

  /// Declared by `dart:web_gl`. Use `static const int UNIFORM_BUFFER_SIZE;` on `WebGL`.
  static const int UNIFORM_BUFFER_SIZE;

  /// Declared by `dart:web_gl`. Use `static const int UNIFORM_BUFFER_START;` on `WebGL`.
  static const int UNIFORM_BUFFER_START;

  /// Declared by `dart:web_gl`. Use `static const int UNIFORM_IS_ROW_MAJOR;` on `WebGL`.
  static const int UNIFORM_IS_ROW_MAJOR;

  /// Declared by `dart:web_gl`. Use `static const int UNIFORM_MATRIX_STRIDE;` on `WebGL`.
  static const int UNIFORM_MATRIX_STRIDE;

  /// Declared by `dart:web_gl`. Use `static const int UNIFORM_OFFSET;` on `WebGL`.
  static const int UNIFORM_OFFSET;

  /// Declared by `dart:web_gl`. Use `static const int UNIFORM_SIZE;` on `WebGL`.
  static const int UNIFORM_SIZE;

  /// Declared by `dart:web_gl`. Use `static const int UNIFORM_TYPE;` on `WebGL`.
  static const int UNIFORM_TYPE;

  /// Declared by `dart:web_gl`. Use `static const int UNPACK_ALIGNMENT;` on `WebGL`.
  static const int UNPACK_ALIGNMENT;

  /// Declared by `dart:web_gl`. Use `static const int UNPACK_COLORSPACE_CONVERSION_WEBGL;` on `WebGL`.
  static const int UNPACK_COLORSPACE_CONVERSION_WEBGL;

  /// Declared by `dart:web_gl`. Use `static const int UNPACK_FLIP_Y_WEBGL;` on `WebGL`.
  static const int UNPACK_FLIP_Y_WEBGL;

  /// Declared by `dart:web_gl`. Use `static const int UNPACK_IMAGE_HEIGHT;` on `WebGL`.
  static const int UNPACK_IMAGE_HEIGHT;

  /// Declared by `dart:web_gl`. Use `static const int UNPACK_PREMULTIPLY_ALPHA_WEBGL;` on `WebGL`.
  static const int UNPACK_PREMULTIPLY_ALPHA_WEBGL;

  /// Declared by `dart:web_gl`. Use `static const int UNPACK_ROW_LENGTH;` on `WebGL`.
  static const int UNPACK_ROW_LENGTH;

  /// Declared by `dart:web_gl`. Use `static const int UNPACK_SKIP_IMAGES;` on `WebGL`.
  static const int UNPACK_SKIP_IMAGES;

  /// Declared by `dart:web_gl`. Use `static const int UNPACK_SKIP_PIXELS;` on `WebGL`.
  static const int UNPACK_SKIP_PIXELS;

  /// Declared by `dart:web_gl`. Use `static const int UNPACK_SKIP_ROWS;` on `WebGL`.
  static const int UNPACK_SKIP_ROWS;

  /// Declared by `dart:web_gl`. Use `static const int UNSIGNALED;` on `WebGL`.
  static const int UNSIGNALED;

  /// Declared by `dart:web_gl`. Use `static const int UNSIGNED_BYTE;` on `WebGL`.
  static const int UNSIGNED_BYTE;

  /// Declared by `dart:web_gl`. Use `static const int UNSIGNED_INT;` on `WebGL`.
  static const int UNSIGNED_INT;

  /// Declared by `dart:web_gl`. Use `static const int UNSIGNED_INT_2_10_10_10_REV;` on `WebGL`.
  static const int UNSIGNED_INT_2_10_10_10_REV;

  /// Declared by `dart:web_gl`. Use `static const int UNSIGNED_INT_5_9_9_9_REV;` on `WebGL`.
  static const int UNSIGNED_INT_5_9_9_9_REV;

  /// Declared by `dart:web_gl`. Use `static const int UNSIGNED_INT_10F_11F_11F_REV;` on `WebGL`.
  static const int UNSIGNED_INT_10F_11F_11F_REV;

  /// Declared by `dart:web_gl`. Use `static const int UNSIGNED_INT_24_8;` on `WebGL`.
  static const int UNSIGNED_INT_24_8;

  /// Declared by `dart:web_gl`. Use `static const int UNSIGNED_INT_SAMPLER_2D;` on `WebGL`.
  static const int UNSIGNED_INT_SAMPLER_2D;

  /// Declared by `dart:web_gl`. Use `static const int UNSIGNED_INT_SAMPLER_2D_ARRAY;` on `WebGL`.
  static const int UNSIGNED_INT_SAMPLER_2D_ARRAY;

  /// Declared by `dart:web_gl`. Use `static const int UNSIGNED_INT_SAMPLER_3D;` on `WebGL`.
  static const int UNSIGNED_INT_SAMPLER_3D;

  /// Declared by `dart:web_gl`. Use `static const int UNSIGNED_INT_SAMPLER_CUBE;` on `WebGL`.
  static const int UNSIGNED_INT_SAMPLER_CUBE;

  /// Declared by `dart:web_gl`. Use `static const int UNSIGNED_INT_VEC2;` on `WebGL`.
  static const int UNSIGNED_INT_VEC2;

  /// Declared by `dart:web_gl`. Use `static const int UNSIGNED_INT_VEC3;` on `WebGL`.
  static const int UNSIGNED_INT_VEC3;

  /// Declared by `dart:web_gl`. Use `static const int UNSIGNED_INT_VEC4;` on `WebGL`.
  static const int UNSIGNED_INT_VEC4;

  /// Declared by `dart:web_gl`. Use `static const int UNSIGNED_NORMALIZED;` on `WebGL`.
  static const int UNSIGNED_NORMALIZED;

  /// Declared by `dart:web_gl`. Use `static const int UNSIGNED_SHORT;` on `WebGL`.
  static const int UNSIGNED_SHORT;

  /// Declared by `dart:web_gl`. Use `static const int UNSIGNED_SHORT_4_4_4_4;` on `WebGL`.
  static const int UNSIGNED_SHORT_4_4_4_4;

  /// Declared by `dart:web_gl`. Use `static const int UNSIGNED_SHORT_5_5_5_1;` on `WebGL`.
  static const int UNSIGNED_SHORT_5_5_5_1;

  /// Declared by `dart:web_gl`. Use `static const int UNSIGNED_SHORT_5_6_5;` on `WebGL`.
  static const int UNSIGNED_SHORT_5_6_5;

  /// Declared by `dart:web_gl`. Use `static const int VALIDATE_STATUS;` on `WebGL`.
  static const int VALIDATE_STATUS;

  /// Declared by `dart:web_gl`. Use `static const int VENDOR;` on `WebGL`.
  static const int VENDOR;

  /// Declared by `dart:web_gl`. Use `static const int VERSION;` on `WebGL`.
  static const int VERSION;

  /// Declared by `dart:web_gl`. Use `static const int VERTEX_ARRAY_BINDING;` on `WebGL`.
  static const int VERTEX_ARRAY_BINDING;

  /// Declared by `dart:web_gl`. Use `static const int VERTEX_ATTRIB_ARRAY_BUFFER_BINDING;` on `WebGL`.
  static const int VERTEX_ATTRIB_ARRAY_BUFFER_BINDING;

  /// Declared by `dart:web_gl`. Use `static const int VERTEX_ATTRIB_ARRAY_DIVISOR;` on `WebGL`.
  static const int VERTEX_ATTRIB_ARRAY_DIVISOR;

  /// Declared by `dart:web_gl`. Use `static const int VERTEX_ATTRIB_ARRAY_ENABLED;` on `WebGL`.
  static const int VERTEX_ATTRIB_ARRAY_ENABLED;

  /// Declared by `dart:web_gl`. Use `static const int VERTEX_ATTRIB_ARRAY_INTEGER;` on `WebGL`.
  static const int VERTEX_ATTRIB_ARRAY_INTEGER;

  /// Declared by `dart:web_gl`. Use `static const int VERTEX_ATTRIB_ARRAY_NORMALIZED;` on `WebGL`.
  static const int VERTEX_ATTRIB_ARRAY_NORMALIZED;

  /// Declared by `dart:web_gl`. Use `static const int VERTEX_ATTRIB_ARRAY_POINTER;` on `WebGL`.
  static const int VERTEX_ATTRIB_ARRAY_POINTER;

  /// Declared by `dart:web_gl`. Use `static const int VERTEX_ATTRIB_ARRAY_SIZE;` on `WebGL`.
  static const int VERTEX_ATTRIB_ARRAY_SIZE;

  /// Declared by `dart:web_gl`. Use `static const int VERTEX_ATTRIB_ARRAY_STRIDE;` on `WebGL`.
  static const int VERTEX_ATTRIB_ARRAY_STRIDE;

  /// Declared by `dart:web_gl`. Use `static const int VERTEX_ATTRIB_ARRAY_TYPE;` on `WebGL`.
  static const int VERTEX_ATTRIB_ARRAY_TYPE;

  /// Declared by `dart:web_gl`. Use `static const int VERTEX_SHADER;` on `WebGL`.
  static const int VERTEX_SHADER;

  /// Declared by `dart:web_gl`. Use `static const int VIEWPORT;` on `WebGL`.
  static const int VIEWPORT;

  /// Declared by `dart:web_gl`. Use `static const int WAIT_FAILED;` on `WebGL`.
  static const int WAIT_FAILED;

  /// Declared by `dart:web_gl`. Use `static const int ZERO;` on `WebGL`.
  static const int ZERO;

}
