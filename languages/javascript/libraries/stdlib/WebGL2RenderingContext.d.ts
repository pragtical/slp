/**
 * The **`WebGL2RenderingContext`** interface provides the OpenGL ES 3.0 rendering context for the drawing surface of an HTML <canvas> element.
 */
declare class WebGL2RenderingContext extends WebGL2RenderingContextBase,WebGL2RenderingContextOverloads,WebGLRenderingContextBase {

  /**
   * Prototype shared by instances of `WebGL2RenderingContext`. Use it to inspect the instance API.
   */
  static prototype: WebGL2RenderingContext;

  /**
   * Construct an instance with `new WebGL2RenderingContext()`.
   *
   * The **`WebGL2RenderingContext`** interface provides the OpenGL ES 3.0 rendering context for the drawing surface of an HTML <canvas> element.
   */
  constructor();

  /**
   * Query with `gl.getParameter(gl.READ_BUFFER)`.
   */
  static READ_BUFFER: 0x0C02;

  /**
   * Query with `gl.getParameter(gl.UNPACK_ROW_LENGTH)`.
   */
  static UNPACK_ROW_LENGTH: 0x0CF2;

  /**
   * Query with `gl.getParameter(gl.UNPACK_SKIP_ROWS)`.
   */
  static UNPACK_SKIP_ROWS: 0x0CF3;

  /**
   * Query with `gl.getParameter(gl.UNPACK_SKIP_PIXELS)`.
   */
  static UNPACK_SKIP_PIXELS: 0x0CF4;

  /**
   * Query with `gl.getParameter(gl.PACK_ROW_LENGTH)`.
   */
  static PACK_ROW_LENGTH: 0x0D02;

  /**
   * Query with `gl.getParameter(gl.PACK_SKIP_ROWS)`.
   */
  static PACK_SKIP_ROWS: 0x0D03;

  /**
   * Query with `gl.getParameter(gl.PACK_SKIP_PIXELS)`.
   */
  static PACK_SKIP_PIXELS: 0x0D04;

  /**
   * WebGL token `0x1800`. Use the named constant `gl.COLOR` on a compatible rendering context.
   */
  static COLOR: 0x1800;

  /**
   * WebGL token `0x1801`. Use the named constant `gl.DEPTH` on a compatible rendering context.
   */
  static DEPTH: 0x1801;

  /**
   * WebGL token `0x1802`. Use the named constant `gl.STENCIL` on a compatible rendering context.
   */
  static STENCIL: 0x1802;

  /**
   * WebGL token `0x1903`. Use the named constant `gl.RED` on a compatible rendering context.
   */
  static RED: 0x1903;

  /**
   * WebGL token `0x8051`. Use the named constant `gl.RGB8` on a compatible rendering context.
   */
  static RGB8: 0x8051;

  /**
   * WebGL token `0x8059`. Use the named constant `gl.RGB10_A2` on a compatible rendering context.
   */
  static RGB10_A2: 0x8059;

  /**
   * Query with `gl.getParameter(gl.TEXTURE_BINDING_3D)`.
   */
  static TEXTURE_BINDING_3D: 0x806A;

  /**
   * Query with `gl.getParameter(gl.UNPACK_SKIP_IMAGES)`.
   */
  static UNPACK_SKIP_IMAGES: 0x806D;

  /**
   * Query with `gl.getParameter(gl.UNPACK_IMAGE_HEIGHT)`.
   */
  static UNPACK_IMAGE_HEIGHT: 0x806E;

  /**
   * WebGL token `0x806F`. Use the named constant `gl.TEXTURE_3D` on a compatible rendering context.
   */
  static TEXTURE_3D: 0x806F;

  /**
   * WebGL token `0x8072`. Use the named constant `gl.TEXTURE_WRAP_R` on a compatible rendering context.
   */
  static TEXTURE_WRAP_R: 0x8072;

  /**
   * Query with `gl.getParameter(gl.MAX_3D_TEXTURE_SIZE)`.
   */
  static MAX_3D_TEXTURE_SIZE: 0x8073;

  /**
   * WebGL token `0x8368`. Use the named constant `gl.UNSIGNED_INT_2_10_10_10_REV` on a compatible rendering context.
   */
  static UNSIGNED_INT_2_10_10_10_REV: 0x8368;

  /**
   * Query with `gl.getParameter(gl.MAX_ELEMENTS_VERTICES)`.
   */
  static MAX_ELEMENTS_VERTICES: 0x80E8;

  /**
   * Query with `gl.getParameter(gl.MAX_ELEMENTS_INDICES)`.
   */
  static MAX_ELEMENTS_INDICES: 0x80E9;

  /**
   * WebGL token `0x813A`. Use the named constant `gl.TEXTURE_MIN_LOD` on a compatible rendering context.
   */
  static TEXTURE_MIN_LOD: 0x813A;

  /**
   * WebGL token `0x813B`. Use the named constant `gl.TEXTURE_MAX_LOD` on a compatible rendering context.
   */
  static TEXTURE_MAX_LOD: 0x813B;

  /**
   * WebGL token `0x813C`. Use the named constant `gl.TEXTURE_BASE_LEVEL` on a compatible rendering context.
   */
  static TEXTURE_BASE_LEVEL: 0x813C;

  /**
   * WebGL token `0x813D`. Use the named constant `gl.TEXTURE_MAX_LEVEL` on a compatible rendering context.
   */
  static TEXTURE_MAX_LEVEL: 0x813D;

  /**
   * WebGL token `0x8007`. Use the named constant `gl.MIN` on a compatible rendering context.
   */
  static MIN: 0x8007;

  /**
   * WebGL token `0x8008`. Use the named constant `gl.MAX` on a compatible rendering context.
   */
  static MAX: 0x8008;

  /**
   * WebGL token `0x81A6`. Use the named constant `gl.DEPTH_COMPONENT24` on a compatible rendering context.
   */
  static DEPTH_COMPONENT24: 0x81A6;

  /**
   * Query with `gl.getParameter(gl.MAX_TEXTURE_LOD_BIAS)`.
   */
  static MAX_TEXTURE_LOD_BIAS: 0x84FD;

  /**
   * WebGL token `0x884C`. Use the named constant `gl.TEXTURE_COMPARE_MODE` on a compatible rendering context.
   */
  static TEXTURE_COMPARE_MODE: 0x884C;

  /**
   * WebGL token `0x884D`. Use the named constant `gl.TEXTURE_COMPARE_FUNC` on a compatible rendering context.
   */
  static TEXTURE_COMPARE_FUNC: 0x884D;

  /**
   * WebGL token `0x8865`. Use the named constant `gl.CURRENT_QUERY` on a compatible rendering context.
   */
  static CURRENT_QUERY: 0x8865;

  /**
   * WebGL token `0x8866`. Use the named constant `gl.QUERY_RESULT` on a compatible rendering context.
   */
  static QUERY_RESULT: 0x8866;

  /**
   * WebGL token `0x8867`. Use the named constant `gl.QUERY_RESULT_AVAILABLE` on a compatible rendering context.
   */
  static QUERY_RESULT_AVAILABLE: 0x8867;

  /**
   * WebGL token `0x88E1`. Use the named constant `gl.STREAM_READ` on a compatible rendering context.
   */
  static STREAM_READ: 0x88E1;

  /**
   * WebGL token `0x88E2`. Use the named constant `gl.STREAM_COPY` on a compatible rendering context.
   */
  static STREAM_COPY: 0x88E2;

  /**
   * WebGL token `0x88E5`. Use the named constant `gl.STATIC_READ` on a compatible rendering context.
   */
  static STATIC_READ: 0x88E5;

  /**
   * WebGL token `0x88E6`. Use the named constant `gl.STATIC_COPY` on a compatible rendering context.
   */
  static STATIC_COPY: 0x88E6;

  /**
   * WebGL token `0x88E9`. Use the named constant `gl.DYNAMIC_READ` on a compatible rendering context.
   */
  static DYNAMIC_READ: 0x88E9;

  /**
   * WebGL token `0x88EA`. Use the named constant `gl.DYNAMIC_COPY` on a compatible rendering context.
   */
  static DYNAMIC_COPY: 0x88EA;

  /**
   * WebGL token `0x8824`. Use the named constant `gl.MAX_DRAW_BUFFERS` on a compatible rendering context.
   */
  static MAX_DRAW_BUFFERS: 0x8824;

  /**
   * WebGL token `0x8825`. Use the named constant `gl.DRAW_BUFFER0` on a compatible rendering context.
   */
  static DRAW_BUFFER0: 0x8825;

  /**
   * WebGL token `0x8826`. Use the named constant `gl.DRAW_BUFFER1` on a compatible rendering context.
   */
  static DRAW_BUFFER1: 0x8826;

  /**
   * WebGL token `0x8827`. Use the named constant `gl.DRAW_BUFFER2` on a compatible rendering context.
   */
  static DRAW_BUFFER2: 0x8827;

  /**
   * WebGL token `0x8828`. Use the named constant `gl.DRAW_BUFFER3` on a compatible rendering context.
   */
  static DRAW_BUFFER3: 0x8828;

  /**
   * WebGL token `0x8829`. Use the named constant `gl.DRAW_BUFFER4` on a compatible rendering context.
   */
  static DRAW_BUFFER4: 0x8829;

  /**
   * WebGL token `0x882A`. Use the named constant `gl.DRAW_BUFFER5` on a compatible rendering context.
   */
  static DRAW_BUFFER5: 0x882A;

  /**
   * WebGL token `0x882B`. Use the named constant `gl.DRAW_BUFFER6` on a compatible rendering context.
   */
  static DRAW_BUFFER6: 0x882B;

  /**
   * WebGL token `0x882C`. Use the named constant `gl.DRAW_BUFFER7` on a compatible rendering context.
   */
  static DRAW_BUFFER7: 0x882C;

  /**
   * WebGL token `0x882D`. Use the named constant `gl.DRAW_BUFFER8` on a compatible rendering context.
   */
  static DRAW_BUFFER8: 0x882D;

  /**
   * WebGL token `0x882E`. Use the named constant `gl.DRAW_BUFFER9` on a compatible rendering context.
   */
  static DRAW_BUFFER9: 0x882E;

  /**
   * WebGL token `0x882F`. Use the named constant `gl.DRAW_BUFFER10` on a compatible rendering context.
   */
  static DRAW_BUFFER10: 0x882F;

  /**
   * WebGL token `0x8830`. Use the named constant `gl.DRAW_BUFFER11` on a compatible rendering context.
   */
  static DRAW_BUFFER11: 0x8830;

  /**
   * WebGL token `0x8831`. Use the named constant `gl.DRAW_BUFFER12` on a compatible rendering context.
   */
  static DRAW_BUFFER12: 0x8831;

  /**
   * WebGL token `0x8832`. Use the named constant `gl.DRAW_BUFFER13` on a compatible rendering context.
   */
  static DRAW_BUFFER13: 0x8832;

  /**
   * WebGL token `0x8833`. Use the named constant `gl.DRAW_BUFFER14` on a compatible rendering context.
   */
  static DRAW_BUFFER14: 0x8833;

  /**
   * WebGL token `0x8834`. Use the named constant `gl.DRAW_BUFFER15` on a compatible rendering context.
   */
  static DRAW_BUFFER15: 0x8834;

  /**
   * Query with `gl.getParameter(gl.MAX_FRAGMENT_UNIFORM_COMPONENTS)`.
   */
  static MAX_FRAGMENT_UNIFORM_COMPONENTS: 0x8B49;

  /**
   * Query with `gl.getParameter(gl.MAX_VERTEX_UNIFORM_COMPONENTS)`.
   */
  static MAX_VERTEX_UNIFORM_COMPONENTS: 0x8B4A;

  /**
   * WebGL token `0x8B5F`. Use the named constant `gl.SAMPLER_3D` on a compatible rendering context.
   */
  static SAMPLER_3D: 0x8B5F;

  /**
   * WebGL token `0x8B62`. Use the named constant `gl.SAMPLER_2D_SHADOW` on a compatible rendering context.
   */
  static SAMPLER_2D_SHADOW: 0x8B62;

  /**
   * Query with `gl.getParameter(gl.FRAGMENT_SHADER_DERIVATIVE_HINT)`.
   */
  static FRAGMENT_SHADER_DERIVATIVE_HINT: 0x8B8B;

  /**
   * WebGL token `0x88EB`. Use the named constant `gl.PIXEL_PACK_BUFFER` on a compatible rendering context.
   */
  static PIXEL_PACK_BUFFER: 0x88EB;

  /**
   * WebGL token `0x88EC`. Use the named constant `gl.PIXEL_UNPACK_BUFFER` on a compatible rendering context.
   */
  static PIXEL_UNPACK_BUFFER: 0x88EC;

  /**
   * WebGL token `0x88ED`. Use the named constant `gl.PIXEL_PACK_BUFFER_BINDING` on a compatible rendering context.
   */
  static PIXEL_PACK_BUFFER_BINDING: 0x88ED;

  /**
   * WebGL token `0x88EF`. Use the named constant `gl.PIXEL_UNPACK_BUFFER_BINDING` on a compatible rendering context.
   */
  static PIXEL_UNPACK_BUFFER_BINDING: 0x88EF;

  /**
   * WebGL token `0x8B65`. Use the named constant `gl.FLOAT_MAT2x3` on a compatible rendering context.
   */
  static FLOAT_MAT2x3: 0x8B65;

  /**
   * WebGL token `0x8B66`. Use the named constant `gl.FLOAT_MAT2x4` on a compatible rendering context.
   */
  static FLOAT_MAT2x4: 0x8B66;

  /**
   * WebGL token `0x8B67`. Use the named constant `gl.FLOAT_MAT3x2` on a compatible rendering context.
   */
  static FLOAT_MAT3x2: 0x8B67;

  /**
   * WebGL token `0x8B68`. Use the named constant `gl.FLOAT_MAT3x4` on a compatible rendering context.
   */
  static FLOAT_MAT3x4: 0x8B68;

  /**
   * WebGL token `0x8B69`. Use the named constant `gl.FLOAT_MAT4x2` on a compatible rendering context.
   */
  static FLOAT_MAT4x2: 0x8B69;

  /**
   * WebGL token `0x8B6A`. Use the named constant `gl.FLOAT_MAT4x3` on a compatible rendering context.
   */
  static FLOAT_MAT4x3: 0x8B6A;

  /**
   * WebGL token `0x8C40`. Use the named constant `gl.SRGB` on a compatible rendering context.
   */
  static SRGB: 0x8C40;

  /**
   * WebGL token `0x8C41`. Use the named constant `gl.SRGB8` on a compatible rendering context.
   */
  static SRGB8: 0x8C41;

  /**
   * WebGL token `0x8C43`. Use the named constant `gl.SRGB8_ALPHA8` on a compatible rendering context.
   */
  static SRGB8_ALPHA8: 0x8C43;

  /**
   * WebGL token `0x884E`. Use the named constant `gl.COMPARE_REF_TO_TEXTURE` on a compatible rendering context.
   */
  static COMPARE_REF_TO_TEXTURE: 0x884E;

  /**
   * WebGL token `0x8814`. Use the named constant `gl.RGBA32F` on a compatible rendering context.
   */
  static RGBA32F: 0x8814;

  /**
   * WebGL token `0x8815`. Use the named constant `gl.RGB32F` on a compatible rendering context.
   */
  static RGB32F: 0x8815;

  /**
   * WebGL token `0x881A`. Use the named constant `gl.RGBA16F` on a compatible rendering context.
   */
  static RGBA16F: 0x881A;

  /**
   * WebGL token `0x881B`. Use the named constant `gl.RGB16F` on a compatible rendering context.
   */
  static RGB16F: 0x881B;

  /**
   * WebGL token `0x88FD`. Use the named constant `gl.VERTEX_ATTRIB_ARRAY_INTEGER` on a compatible rendering context.
   */
  static VERTEX_ATTRIB_ARRAY_INTEGER: 0x88FD;

  /**
   * Query with `gl.getParameter(gl.MAX_ARRAY_TEXTURE_LAYERS)`.
   */
  static MAX_ARRAY_TEXTURE_LAYERS: 0x88FF;

  /**
   * Query with `gl.getParameter(gl.MIN_PROGRAM_TEXEL_OFFSET)`.
   */
  static MIN_PROGRAM_TEXEL_OFFSET: 0x8904;

  /**
   * Query with `gl.getParameter(gl.MAX_PROGRAM_TEXEL_OFFSET)`.
   */
  static MAX_PROGRAM_TEXEL_OFFSET: 0x8905;

  /**
   * Query with `gl.getParameter(gl.MAX_VARYING_COMPONENTS)`.
   */
  static MAX_VARYING_COMPONENTS: 0x8B4B;

  /**
   * WebGL token `0x8C1A`. Use the named constant `gl.TEXTURE_2D_ARRAY` on a compatible rendering context.
   */
  static TEXTURE_2D_ARRAY: 0x8C1A;

  /**
   * WebGL token `0x8C1D`. Use the named constant `gl.TEXTURE_BINDING_2D_ARRAY` on a compatible rendering context.
   */
  static TEXTURE_BINDING_2D_ARRAY: 0x8C1D;

  /**
   * WebGL token `0x8C3A`. Use the named constant `gl.R11F_G11F_B10F` on a compatible rendering context.
   */
  static R11F_G11F_B10F: 0x8C3A;

  /**
   * WebGL token `0x8C3B`. Use the named constant `gl.UNSIGNED_INT_10F_11F_11F_REV` on a compatible rendering context.
   */
  static UNSIGNED_INT_10F_11F_11F_REV: 0x8C3B;

  /**
   * WebGL token `0x8C3D`. Use the named constant `gl.RGB9_E5` on a compatible rendering context.
   */
  static RGB9_E5: 0x8C3D;

  /**
   * WebGL token `0x8C3E`. Use the named constant `gl.UNSIGNED_INT_5_9_9_9_REV` on a compatible rendering context.
   */
  static UNSIGNED_INT_5_9_9_9_REV: 0x8C3E;

  /**
   * WebGL token `0x8C7F`. Use the named constant `gl.TRANSFORM_FEEDBACK_BUFFER_MODE` on a compatible rendering context.
   */
  static TRANSFORM_FEEDBACK_BUFFER_MODE: 0x8C7F;

  /**
   * WebGL token `0x8C80`. Use the named constant `gl.MAX_TRANSFORM_FEEDBACK_SEPARATE_COMPONENTS` on a compatible rendering context.
   */
  static MAX_TRANSFORM_FEEDBACK_SEPARATE_COMPONENTS: 0x8C80;

  /**
   * WebGL token `0x8C83`. Use the named constant `gl.TRANSFORM_FEEDBACK_VARYINGS` on a compatible rendering context.
   */
  static TRANSFORM_FEEDBACK_VARYINGS: 0x8C83;

  /**
   * WebGL token `0x8C84`. Use the named constant `gl.TRANSFORM_FEEDBACK_BUFFER_START` on a compatible rendering context.
   */
  static TRANSFORM_FEEDBACK_BUFFER_START: 0x8C84;

  /**
   * WebGL token `0x8C85`. Use the named constant `gl.TRANSFORM_FEEDBACK_BUFFER_SIZE` on a compatible rendering context.
   */
  static TRANSFORM_FEEDBACK_BUFFER_SIZE: 0x8C85;

  /**
   * WebGL token `0x8C88`. Use the named constant `gl.TRANSFORM_FEEDBACK_PRIMITIVES_WRITTEN` on a compatible rendering context.
   */
  static TRANSFORM_FEEDBACK_PRIMITIVES_WRITTEN: 0x8C88;

  /**
   * Query with `gl.getParameter(gl.RASTERIZER_DISCARD)`.
   */
  static RASTERIZER_DISCARD: 0x8C89;

  /**
   * WebGL token `0x8C8A`. Use the named constant `gl.MAX_TRANSFORM_FEEDBACK_INTERLEAVED_COMPONENTS` on a compatible rendering context.
   */
  static MAX_TRANSFORM_FEEDBACK_INTERLEAVED_COMPONENTS: 0x8C8A;

  /**
   * WebGL token `0x8C8B`. Use the named constant `gl.MAX_TRANSFORM_FEEDBACK_SEPARATE_ATTRIBS` on a compatible rendering context.
   */
  static MAX_TRANSFORM_FEEDBACK_SEPARATE_ATTRIBS: 0x8C8B;

  /**
   * WebGL token `0x8C8C`. Use the named constant `gl.INTERLEAVED_ATTRIBS` on a compatible rendering context.
   */
  static INTERLEAVED_ATTRIBS: 0x8C8C;

  /**
   * WebGL token `0x8C8D`. Use the named constant `gl.SEPARATE_ATTRIBS` on a compatible rendering context.
   */
  static SEPARATE_ATTRIBS: 0x8C8D;

  /**
   * WebGL token `0x8C8E`. Use the named constant `gl.TRANSFORM_FEEDBACK_BUFFER` on a compatible rendering context.
   */
  static TRANSFORM_FEEDBACK_BUFFER: 0x8C8E;

  /**
   * WebGL token `0x8C8F`. Use the named constant `gl.TRANSFORM_FEEDBACK_BUFFER_BINDING` on a compatible rendering context.
   */
  static TRANSFORM_FEEDBACK_BUFFER_BINDING: 0x8C8F;

  /**
   * WebGL token `0x8D70`. Use the named constant `gl.RGBA32UI` on a compatible rendering context.
   */
  static RGBA32UI: 0x8D70;

  /**
   * WebGL token `0x8D71`. Use the named constant `gl.RGB32UI` on a compatible rendering context.
   */
  static RGB32UI: 0x8D71;

  /**
   * WebGL token `0x8D76`. Use the named constant `gl.RGBA16UI` on a compatible rendering context.
   */
  static RGBA16UI: 0x8D76;

  /**
   * WebGL token `0x8D77`. Use the named constant `gl.RGB16UI` on a compatible rendering context.
   */
  static RGB16UI: 0x8D77;

  /**
   * WebGL token `0x8D7C`. Use the named constant `gl.RGBA8UI` on a compatible rendering context.
   */
  static RGBA8UI: 0x8D7C;

  /**
   * WebGL token `0x8D7D`. Use the named constant `gl.RGB8UI` on a compatible rendering context.
   */
  static RGB8UI: 0x8D7D;

  /**
   * WebGL token `0x8D82`. Use the named constant `gl.RGBA32I` on a compatible rendering context.
   */
  static RGBA32I: 0x8D82;

  /**
   * WebGL token `0x8D83`. Use the named constant `gl.RGB32I` on a compatible rendering context.
   */
  static RGB32I: 0x8D83;

  /**
   * WebGL token `0x8D88`. Use the named constant `gl.RGBA16I` on a compatible rendering context.
   */
  static RGBA16I: 0x8D88;

  /**
   * WebGL token `0x8D89`. Use the named constant `gl.RGB16I` on a compatible rendering context.
   */
  static RGB16I: 0x8D89;

  /**
   * WebGL token `0x8D8E`. Use the named constant `gl.RGBA8I` on a compatible rendering context.
   */
  static RGBA8I: 0x8D8E;

  /**
   * WebGL token `0x8D8F`. Use the named constant `gl.RGB8I` on a compatible rendering context.
   */
  static RGB8I: 0x8D8F;

  /**
   * WebGL token `0x8D94`. Use the named constant `gl.RED_INTEGER` on a compatible rendering context.
   */
  static RED_INTEGER: 0x8D94;

  /**
   * WebGL token `0x8D98`. Use the named constant `gl.RGB_INTEGER` on a compatible rendering context.
   */
  static RGB_INTEGER: 0x8D98;

  /**
   * WebGL token `0x8D99`. Use the named constant `gl.RGBA_INTEGER` on a compatible rendering context.
   */
  static RGBA_INTEGER: 0x8D99;

  /**
   * WebGL token `0x8DC1`. Use the named constant `gl.SAMPLER_2D_ARRAY` on a compatible rendering context.
   */
  static SAMPLER_2D_ARRAY: 0x8DC1;

  /**
   * WebGL token `0x8DC4`. Use the named constant `gl.SAMPLER_2D_ARRAY_SHADOW` on a compatible rendering context.
   */
  static SAMPLER_2D_ARRAY_SHADOW: 0x8DC4;

  /**
   * WebGL token `0x8DC5`. Use the named constant `gl.SAMPLER_CUBE_SHADOW` on a compatible rendering context.
   */
  static SAMPLER_CUBE_SHADOW: 0x8DC5;

  /**
   * WebGL token `0x8DC6`. Use the named constant `gl.UNSIGNED_INT_VEC2` on a compatible rendering context.
   */
  static UNSIGNED_INT_VEC2: 0x8DC6;

  /**
   * WebGL token `0x8DC7`. Use the named constant `gl.UNSIGNED_INT_VEC3` on a compatible rendering context.
   */
  static UNSIGNED_INT_VEC3: 0x8DC7;

  /**
   * WebGL token `0x8DC8`. Use the named constant `gl.UNSIGNED_INT_VEC4` on a compatible rendering context.
   */
  static UNSIGNED_INT_VEC4: 0x8DC8;

  /**
   * WebGL token `0x8DCA`. Use the named constant `gl.INT_SAMPLER_2D` on a compatible rendering context.
   */
  static INT_SAMPLER_2D: 0x8DCA;

  /**
   * WebGL token `0x8DCB`. Use the named constant `gl.INT_SAMPLER_3D` on a compatible rendering context.
   */
  static INT_SAMPLER_3D: 0x8DCB;

  /**
   * WebGL token `0x8DCC`. Use the named constant `gl.INT_SAMPLER_CUBE` on a compatible rendering context.
   */
  static INT_SAMPLER_CUBE: 0x8DCC;

  /**
   * WebGL token `0x8DCF`. Use the named constant `gl.INT_SAMPLER_2D_ARRAY` on a compatible rendering context.
   */
  static INT_SAMPLER_2D_ARRAY: 0x8DCF;

  /**
   * WebGL token `0x8DD2`. Use the named constant `gl.UNSIGNED_INT_SAMPLER_2D` on a compatible rendering context.
   */
  static UNSIGNED_INT_SAMPLER_2D: 0x8DD2;

  /**
   * WebGL token `0x8DD3`. Use the named constant `gl.UNSIGNED_INT_SAMPLER_3D` on a compatible rendering context.
   */
  static UNSIGNED_INT_SAMPLER_3D: 0x8DD3;

  /**
   * WebGL token `0x8DD4`. Use the named constant `gl.UNSIGNED_INT_SAMPLER_CUBE` on a compatible rendering context.
   */
  static UNSIGNED_INT_SAMPLER_CUBE: 0x8DD4;

  /**
   * WebGL token `0x8DD7`. Use the named constant `gl.UNSIGNED_INT_SAMPLER_2D_ARRAY` on a compatible rendering context.
   */
  static UNSIGNED_INT_SAMPLER_2D_ARRAY: 0x8DD7;

  /**
   * WebGL token `0x8CAC`. Use the named constant `gl.DEPTH_COMPONENT32F` on a compatible rendering context.
   */
  static DEPTH_COMPONENT32F: 0x8CAC;

  /**
   * WebGL token `0x8CAD`. Use the named constant `gl.DEPTH32F_STENCIL8` on a compatible rendering context.
   */
  static DEPTH32F_STENCIL8: 0x8CAD;

  /**
   * WebGL token `0x8DAD`. Use the named constant `gl.FLOAT_32_UNSIGNED_INT_24_8_REV` on a compatible rendering context.
   */
  static FLOAT_32_UNSIGNED_INT_24_8_REV: 0x8DAD;

  /**
   * WebGL token `0x8210`. Use the named constant `gl.FRAMEBUFFER_ATTACHMENT_COLOR_ENCODING` on a compatible rendering context.
   */
  static FRAMEBUFFER_ATTACHMENT_COLOR_ENCODING: 0x8210;

  /**
   * WebGL token `0x8211`. Use the named constant `gl.FRAMEBUFFER_ATTACHMENT_COMPONENT_TYPE` on a compatible rendering context.
   */
  static FRAMEBUFFER_ATTACHMENT_COMPONENT_TYPE: 0x8211;

  /**
   * WebGL token `0x8212`. Use the named constant `gl.FRAMEBUFFER_ATTACHMENT_RED_SIZE` on a compatible rendering context.
   */
  static FRAMEBUFFER_ATTACHMENT_RED_SIZE: 0x8212;

  /**
   * WebGL token `0x8213`. Use the named constant `gl.FRAMEBUFFER_ATTACHMENT_GREEN_SIZE` on a compatible rendering context.
   */
  static FRAMEBUFFER_ATTACHMENT_GREEN_SIZE: 0x8213;

  /**
   * WebGL token `0x8214`. Use the named constant `gl.FRAMEBUFFER_ATTACHMENT_BLUE_SIZE` on a compatible rendering context.
   */
  static FRAMEBUFFER_ATTACHMENT_BLUE_SIZE: 0x8214;

  /**
   * WebGL token `0x8215`. Use the named constant `gl.FRAMEBUFFER_ATTACHMENT_ALPHA_SIZE` on a compatible rendering context.
   */
  static FRAMEBUFFER_ATTACHMENT_ALPHA_SIZE: 0x8215;

  /**
   * WebGL token `0x8216`. Use the named constant `gl.FRAMEBUFFER_ATTACHMENT_DEPTH_SIZE` on a compatible rendering context.
   */
  static FRAMEBUFFER_ATTACHMENT_DEPTH_SIZE: 0x8216;

  /**
   * WebGL token `0x8217`. Use the named constant `gl.FRAMEBUFFER_ATTACHMENT_STENCIL_SIZE` on a compatible rendering context.
   */
  static FRAMEBUFFER_ATTACHMENT_STENCIL_SIZE: 0x8217;

  /**
   * WebGL token `0x8218`. Use the named constant `gl.FRAMEBUFFER_DEFAULT` on a compatible rendering context.
   */
  static FRAMEBUFFER_DEFAULT: 0x8218;

  /**
   * WebGL token `0x84FA`. Use the named constant `gl.UNSIGNED_INT_24_8` on a compatible rendering context.
   */
  static UNSIGNED_INT_24_8: 0x84FA;

  /**
   * WebGL token `0x88F0`. Use the named constant `gl.DEPTH24_STENCIL8` on a compatible rendering context.
   */
  static DEPTH24_STENCIL8: 0x88F0;

  /**
   * WebGL token `0x8C17`. Use the named constant `gl.UNSIGNED_NORMALIZED` on a compatible rendering context.
   */
  static UNSIGNED_NORMALIZED: 0x8C17;

  /**
   * WebGL token `0x8CA6`. Use the named constant `gl.DRAW_FRAMEBUFFER_BINDING` on a compatible rendering context.
   */
  static DRAW_FRAMEBUFFER_BINDING: 0x8CA6;

  /**
   * WebGL token `0x8CA8`. Use the named constant `gl.READ_FRAMEBUFFER` on a compatible rendering context.
   */
  static READ_FRAMEBUFFER: 0x8CA8;

  /**
   * WebGL token `0x8CA9`. Use the named constant `gl.DRAW_FRAMEBUFFER` on a compatible rendering context.
   */
  static DRAW_FRAMEBUFFER: 0x8CA9;

  /**
   * WebGL token `0x8CAA`. Use the named constant `gl.READ_FRAMEBUFFER_BINDING` on a compatible rendering context.
   */
  static READ_FRAMEBUFFER_BINDING: 0x8CAA;

  /**
   * WebGL token `0x8CAB`. Use the named constant `gl.RENDERBUFFER_SAMPLES` on a compatible rendering context.
   */
  static RENDERBUFFER_SAMPLES: 0x8CAB;

  /**
   * WebGL token `0x8CD4`. Use the named constant `gl.FRAMEBUFFER_ATTACHMENT_TEXTURE_LAYER` on a compatible rendering context.
   */
  static FRAMEBUFFER_ATTACHMENT_TEXTURE_LAYER: 0x8CD4;

  /**
   * WebGL token `0x8CDF`. Use the named constant `gl.MAX_COLOR_ATTACHMENTS` on a compatible rendering context.
   */
  static MAX_COLOR_ATTACHMENTS: 0x8CDF;

  /**
   * WebGL token `0x8CE1`. Use the named constant `gl.COLOR_ATTACHMENT1` on a compatible rendering context.
   */
  static COLOR_ATTACHMENT1: 0x8CE1;

  /**
   * WebGL token `0x8CE2`. Use the named constant `gl.COLOR_ATTACHMENT2` on a compatible rendering context.
   */
  static COLOR_ATTACHMENT2: 0x8CE2;

  /**
   * WebGL token `0x8CE3`. Use the named constant `gl.COLOR_ATTACHMENT3` on a compatible rendering context.
   */
  static COLOR_ATTACHMENT3: 0x8CE3;

  /**
   * WebGL token `0x8CE4`. Use the named constant `gl.COLOR_ATTACHMENT4` on a compatible rendering context.
   */
  static COLOR_ATTACHMENT4: 0x8CE4;

  /**
   * WebGL token `0x8CE5`. Use the named constant `gl.COLOR_ATTACHMENT5` on a compatible rendering context.
   */
  static COLOR_ATTACHMENT5: 0x8CE5;

  /**
   * WebGL token `0x8CE6`. Use the named constant `gl.COLOR_ATTACHMENT6` on a compatible rendering context.
   */
  static COLOR_ATTACHMENT6: 0x8CE6;

  /**
   * WebGL token `0x8CE7`. Use the named constant `gl.COLOR_ATTACHMENT7` on a compatible rendering context.
   */
  static COLOR_ATTACHMENT7: 0x8CE7;

  /**
   * WebGL token `0x8CE8`. Use the named constant `gl.COLOR_ATTACHMENT8` on a compatible rendering context.
   */
  static COLOR_ATTACHMENT8: 0x8CE8;

  /**
   * WebGL token `0x8CE9`. Use the named constant `gl.COLOR_ATTACHMENT9` on a compatible rendering context.
   */
  static COLOR_ATTACHMENT9: 0x8CE9;

  /**
   * WebGL token `0x8CEA`. Use the named constant `gl.COLOR_ATTACHMENT10` on a compatible rendering context.
   */
  static COLOR_ATTACHMENT10: 0x8CEA;

  /**
   * WebGL token `0x8CEB`. Use the named constant `gl.COLOR_ATTACHMENT11` on a compatible rendering context.
   */
  static COLOR_ATTACHMENT11: 0x8CEB;

  /**
   * WebGL token `0x8CEC`. Use the named constant `gl.COLOR_ATTACHMENT12` on a compatible rendering context.
   */
  static COLOR_ATTACHMENT12: 0x8CEC;

  /**
   * WebGL token `0x8CED`. Use the named constant `gl.COLOR_ATTACHMENT13` on a compatible rendering context.
   */
  static COLOR_ATTACHMENT13: 0x8CED;

  /**
   * WebGL token `0x8CEE`. Use the named constant `gl.COLOR_ATTACHMENT14` on a compatible rendering context.
   */
  static COLOR_ATTACHMENT14: 0x8CEE;

  /**
   * WebGL token `0x8CEF`. Use the named constant `gl.COLOR_ATTACHMENT15` on a compatible rendering context.
   */
  static COLOR_ATTACHMENT15: 0x8CEF;

  /**
   * WebGL token `0x8D56`. Use the named constant `gl.FRAMEBUFFER_INCOMPLETE_MULTISAMPLE` on a compatible rendering context.
   */
  static FRAMEBUFFER_INCOMPLETE_MULTISAMPLE: 0x8D56;

  /**
   * WebGL token `0x8D57`. Use the named constant `gl.MAX_SAMPLES` on a compatible rendering context.
   */
  static MAX_SAMPLES: 0x8D57;

  /**
   * WebGL token `0x140B`. Use the named constant `gl.HALF_FLOAT` on a compatible rendering context.
   */
  static HALF_FLOAT: 0x140B;

  /**
   * WebGL token `0x8227`. Use the named constant `gl.RG` on a compatible rendering context.
   */
  static RG: 0x8227;

  /**
   * WebGL token `0x8228`. Use the named constant `gl.RG_INTEGER` on a compatible rendering context.
   */
  static RG_INTEGER: 0x8228;

  /**
   * WebGL token `0x8229`. Use the named constant `gl.R8` on a compatible rendering context.
   */
  static R8: 0x8229;

  /**
   * WebGL token `0x822B`. Use the named constant `gl.RG8` on a compatible rendering context.
   */
  static RG8: 0x822B;

  /**
   * WebGL token `0x822D`. Use the named constant `gl.R16F` on a compatible rendering context.
   */
  static R16F: 0x822D;

  /**
   * WebGL token `0x822E`. Use the named constant `gl.R32F` on a compatible rendering context.
   */
  static R32F: 0x822E;

  /**
   * WebGL token `0x822F`. Use the named constant `gl.RG16F` on a compatible rendering context.
   */
  static RG16F: 0x822F;

  /**
   * WebGL token `0x8230`. Use the named constant `gl.RG32F` on a compatible rendering context.
   */
  static RG32F: 0x8230;

  /**
   * WebGL token `0x8231`. Use the named constant `gl.R8I` on a compatible rendering context.
   */
  static R8I: 0x8231;

  /**
   * WebGL token `0x8232`. Use the named constant `gl.R8UI` on a compatible rendering context.
   */
  static R8UI: 0x8232;

  /**
   * WebGL token `0x8233`. Use the named constant `gl.R16I` on a compatible rendering context.
   */
  static R16I: 0x8233;

  /**
   * WebGL token `0x8234`. Use the named constant `gl.R16UI` on a compatible rendering context.
   */
  static R16UI: 0x8234;

  /**
   * WebGL token `0x8235`. Use the named constant `gl.R32I` on a compatible rendering context.
   */
  static R32I: 0x8235;

  /**
   * WebGL token `0x8236`. Use the named constant `gl.R32UI` on a compatible rendering context.
   */
  static R32UI: 0x8236;

  /**
   * WebGL token `0x8237`. Use the named constant `gl.RG8I` on a compatible rendering context.
   */
  static RG8I: 0x8237;

  /**
   * WebGL token `0x8238`. Use the named constant `gl.RG8UI` on a compatible rendering context.
   */
  static RG8UI: 0x8238;

  /**
   * WebGL token `0x8239`. Use the named constant `gl.RG16I` on a compatible rendering context.
   */
  static RG16I: 0x8239;

  /**
   * WebGL token `0x823A`. Use the named constant `gl.RG16UI` on a compatible rendering context.
   */
  static RG16UI: 0x823A;

  /**
   * WebGL token `0x823B`. Use the named constant `gl.RG32I` on a compatible rendering context.
   */
  static RG32I: 0x823B;

  /**
   * WebGL token `0x823C`. Use the named constant `gl.RG32UI` on a compatible rendering context.
   */
  static RG32UI: 0x823C;

  /**
   * Query with `gl.getParameter(gl.VERTEX_ARRAY_BINDING)`.
   */
  static VERTEX_ARRAY_BINDING: 0x85B5;

  /**
   * WebGL token `0x8F94`. Use the named constant `gl.R8_SNORM` on a compatible rendering context.
   */
  static R8_SNORM: 0x8F94;

  /**
   * WebGL token `0x8F95`. Use the named constant `gl.RG8_SNORM` on a compatible rendering context.
   */
  static RG8_SNORM: 0x8F95;

  /**
   * WebGL token `0x8F96`. Use the named constant `gl.RGB8_SNORM` on a compatible rendering context.
   */
  static RGB8_SNORM: 0x8F96;

  /**
   * WebGL token `0x8F97`. Use the named constant `gl.RGBA8_SNORM` on a compatible rendering context.
   */
  static RGBA8_SNORM: 0x8F97;

  /**
   * WebGL token `0x8F9C`. Use the named constant `gl.SIGNED_NORMALIZED` on a compatible rendering context.
   */
  static SIGNED_NORMALIZED: 0x8F9C;

  /**
   * WebGL token `0x8F36`. Use the named constant `gl.COPY_READ_BUFFER` on a compatible rendering context.
   */
  static COPY_READ_BUFFER: 0x8F36;

  /**
   * WebGL token `0x8F37`. Use the named constant `gl.COPY_WRITE_BUFFER` on a compatible rendering context.
   */
  static COPY_WRITE_BUFFER: 0x8F37;

  /**
   * WebGL token `0x8F36`. Use the named constant `gl.COPY_READ_BUFFER_BINDING` on a compatible rendering context.
   */
  static COPY_READ_BUFFER_BINDING: 0x8F36;

  /**
   * WebGL token `0x8F37`. Use the named constant `gl.COPY_WRITE_BUFFER_BINDING` on a compatible rendering context.
   */
  static COPY_WRITE_BUFFER_BINDING: 0x8F37;

  /**
   * WebGL token `0x8A11`. Use the named constant `gl.UNIFORM_BUFFER` on a compatible rendering context.
   */
  static UNIFORM_BUFFER: 0x8A11;

  /**
   * WebGL token `0x8A28`. Use the named constant `gl.UNIFORM_BUFFER_BINDING` on a compatible rendering context.
   */
  static UNIFORM_BUFFER_BINDING: 0x8A28;

  /**
   * WebGL token `0x8A29`. Use the named constant `gl.UNIFORM_BUFFER_START` on a compatible rendering context.
   */
  static UNIFORM_BUFFER_START: 0x8A29;

  /**
   * WebGL token `0x8A2A`. Use the named constant `gl.UNIFORM_BUFFER_SIZE` on a compatible rendering context.
   */
  static UNIFORM_BUFFER_SIZE: 0x8A2A;

  /**
   * WebGL token `0x8A2B`. Use the named constant `gl.MAX_VERTEX_UNIFORM_BLOCKS` on a compatible rendering context.
   */
  static MAX_VERTEX_UNIFORM_BLOCKS: 0x8A2B;

  /**
   * WebGL token `0x8A2D`. Use the named constant `gl.MAX_FRAGMENT_UNIFORM_BLOCKS` on a compatible rendering context.
   */
  static MAX_FRAGMENT_UNIFORM_BLOCKS: 0x8A2D;

  /**
   * WebGL token `0x8A2E`. Use the named constant `gl.MAX_COMBINED_UNIFORM_BLOCKS` on a compatible rendering context.
   */
  static MAX_COMBINED_UNIFORM_BLOCKS: 0x8A2E;

  /**
   * WebGL token `0x8A2F`. Use the named constant `gl.MAX_UNIFORM_BUFFER_BINDINGS` on a compatible rendering context.
   */
  static MAX_UNIFORM_BUFFER_BINDINGS: 0x8A2F;

  /**
   * WebGL token `0x8A30`. Use the named constant `gl.MAX_UNIFORM_BLOCK_SIZE` on a compatible rendering context.
   */
  static MAX_UNIFORM_BLOCK_SIZE: 0x8A30;

  /**
   * WebGL token `0x8A31`. Use the named constant `gl.MAX_COMBINED_VERTEX_UNIFORM_COMPONENTS` on a compatible rendering context.
   */
  static MAX_COMBINED_VERTEX_UNIFORM_COMPONENTS: 0x8A31;

  /**
   * WebGL token `0x8A33`. Use the named constant `gl.MAX_COMBINED_FRAGMENT_UNIFORM_COMPONENTS` on a compatible rendering context.
   */
  static MAX_COMBINED_FRAGMENT_UNIFORM_COMPONENTS: 0x8A33;

  /**
   * WebGL token `0x8A34`. Use the named constant `gl.UNIFORM_BUFFER_OFFSET_ALIGNMENT` on a compatible rendering context.
   */
  static UNIFORM_BUFFER_OFFSET_ALIGNMENT: 0x8A34;

  /**
   * WebGL token `0x8A36`. Use the named constant `gl.ACTIVE_UNIFORM_BLOCKS` on a compatible rendering context.
   */
  static ACTIVE_UNIFORM_BLOCKS: 0x8A36;

  /**
   * WebGL token `0x8A37`. Use the named constant `gl.UNIFORM_TYPE` on a compatible rendering context.
   */
  static UNIFORM_TYPE: 0x8A37;

  /**
   * WebGL token `0x8A38`. Use the named constant `gl.UNIFORM_SIZE` on a compatible rendering context.
   */
  static UNIFORM_SIZE: 0x8A38;

  /**
   * WebGL token `0x8A3A`. Use the named constant `gl.UNIFORM_BLOCK_INDEX` on a compatible rendering context.
   */
  static UNIFORM_BLOCK_INDEX: 0x8A3A;

  /**
   * WebGL token `0x8A3B`. Use the named constant `gl.UNIFORM_OFFSET` on a compatible rendering context.
   */
  static UNIFORM_OFFSET: 0x8A3B;

  /**
   * WebGL token `0x8A3C`. Use the named constant `gl.UNIFORM_ARRAY_STRIDE` on a compatible rendering context.
   */
  static UNIFORM_ARRAY_STRIDE: 0x8A3C;

  /**
   * WebGL token `0x8A3D`. Use the named constant `gl.UNIFORM_MATRIX_STRIDE` on a compatible rendering context.
   */
  static UNIFORM_MATRIX_STRIDE: 0x8A3D;

  /**
   * WebGL token `0x8A3E`. Use the named constant `gl.UNIFORM_IS_ROW_MAJOR` on a compatible rendering context.
   */
  static UNIFORM_IS_ROW_MAJOR: 0x8A3E;

  /**
   * WebGL token `0x8A3F`. Use the named constant `gl.UNIFORM_BLOCK_BINDING` on a compatible rendering context.
   */
  static UNIFORM_BLOCK_BINDING: 0x8A3F;

  /**
   * WebGL token `0x8A40`. Use the named constant `gl.UNIFORM_BLOCK_DATA_SIZE` on a compatible rendering context.
   */
  static UNIFORM_BLOCK_DATA_SIZE: 0x8A40;

  /**
   * WebGL token `0x8A42`. Use the named constant `gl.UNIFORM_BLOCK_ACTIVE_UNIFORMS` on a compatible rendering context.
   */
  static UNIFORM_BLOCK_ACTIVE_UNIFORMS: 0x8A42;

  /**
   * WebGL token `0x8A43`. Use the named constant `gl.UNIFORM_BLOCK_ACTIVE_UNIFORM_INDICES` on a compatible rendering context.
   */
  static UNIFORM_BLOCK_ACTIVE_UNIFORM_INDICES: 0x8A43;

  /**
   * WebGL token `0x8A44`. Use the named constant `gl.UNIFORM_BLOCK_REFERENCED_BY_VERTEX_SHADER` on a compatible rendering context.
   */
  static UNIFORM_BLOCK_REFERENCED_BY_VERTEX_SHADER: 0x8A44;

  /**
   * WebGL token `0x8A46`. Use the named constant `gl.UNIFORM_BLOCK_REFERENCED_BY_FRAGMENT_SHADER` on a compatible rendering context.
   */
  static UNIFORM_BLOCK_REFERENCED_BY_FRAGMENT_SHADER: 0x8A46;

  /**
   * WebGL token `0xFFFFFFFF`. Use the named constant `gl.INVALID_INDEX` on a compatible rendering context.
   */
  static INVALID_INDEX: 0xFFFFFFFF;

  /**
   * Query with `gl.getParameter(gl.MAX_VERTEX_OUTPUT_COMPONENTS)`.
   */
  static MAX_VERTEX_OUTPUT_COMPONENTS: 0x9122;

  /**
   * Query with `gl.getParameter(gl.MAX_FRAGMENT_INPUT_COMPONENTS)`.
   */
  static MAX_FRAGMENT_INPUT_COMPONENTS: 0x9125;

  /**
   * Query with `gl.getParameter(gl.MAX_SERVER_WAIT_TIMEOUT)`.
   */
  static MAX_SERVER_WAIT_TIMEOUT: 0x9111;

  /**
   * WebGL token `0x9112`. Use the named constant `gl.OBJECT_TYPE` on a compatible rendering context.
   */
  static OBJECT_TYPE: 0x9112;

  /**
   * WebGL token `0x9113`. Use the named constant `gl.SYNC_CONDITION` on a compatible rendering context.
   */
  static SYNC_CONDITION: 0x9113;

  /**
   * WebGL token `0x9114`. Use the named constant `gl.SYNC_STATUS` on a compatible rendering context.
   */
  static SYNC_STATUS: 0x9114;

  /**
   * WebGL token `0x9115`. Use the named constant `gl.SYNC_FLAGS` on a compatible rendering context.
   */
  static SYNC_FLAGS: 0x9115;

  /**
   * WebGL token `0x9116`. Use the named constant `gl.SYNC_FENCE` on a compatible rendering context.
   */
  static SYNC_FENCE: 0x9116;

  /**
   * WebGL token `0x9117`. Use the named constant `gl.SYNC_GPU_COMMANDS_COMPLETE` on a compatible rendering context.
   */
  static SYNC_GPU_COMMANDS_COMPLETE: 0x9117;

  /**
   * WebGL token `0x9118`. Use the named constant `gl.UNSIGNALED` on a compatible rendering context.
   */
  static UNSIGNALED: 0x9118;

  /**
   * WebGL token `0x9119`. Use the named constant `gl.SIGNALED` on a compatible rendering context.
   */
  static SIGNALED: 0x9119;

  /**
   * WebGL token `0x911A`. Use the named constant `gl.ALREADY_SIGNALED` on a compatible rendering context.
   */
  static ALREADY_SIGNALED: 0x911A;

  /**
   * WebGL token `0x911B`. Use the named constant `gl.TIMEOUT_EXPIRED` on a compatible rendering context.
   */
  static TIMEOUT_EXPIRED: 0x911B;

  /**
   * WebGL token `0x911C`. Use the named constant `gl.CONDITION_SATISFIED` on a compatible rendering context.
   */
  static CONDITION_SATISFIED: 0x911C;

  /**
   * WebGL token `0x911D`. Use the named constant `gl.WAIT_FAILED` on a compatible rendering context.
   */
  static WAIT_FAILED: 0x911D;

  /**
   * WebGL token `0x00000001`. Use the named constant `gl.SYNC_FLUSH_COMMANDS_BIT` on a compatible rendering context.
   */
  static SYNC_FLUSH_COMMANDS_BIT: 0x00000001;

  /**
   * WebGL token `0x88FE`. Use the named constant `gl.VERTEX_ATTRIB_ARRAY_DIVISOR` on a compatible rendering context.
   */
  static VERTEX_ATTRIB_ARRAY_DIVISOR: 0x88FE;

  /**
   * WebGL token `0x8C2F`. Use the named constant `gl.ANY_SAMPLES_PASSED` on a compatible rendering context.
   */
  static ANY_SAMPLES_PASSED: 0x8C2F;

  /**
   * WebGL token `0x8D6A`. Use the named constant `gl.ANY_SAMPLES_PASSED_CONSERVATIVE` on a compatible rendering context.
   */
  static ANY_SAMPLES_PASSED_CONSERVATIVE: 0x8D6A;

  /**
   * WebGL token `0x8919`. Use the named constant `gl.SAMPLER_BINDING` on a compatible rendering context.
   */
  static SAMPLER_BINDING: 0x8919;

  /**
   * WebGL token `0x906F`. Use the named constant `gl.RGB10_A2UI` on a compatible rendering context.
   */
  static RGB10_A2UI: 0x906F;

  /**
   * WebGL token `0x8D9F`. Use the named constant `gl.INT_2_10_10_10_REV` on a compatible rendering context.
   */
  static INT_2_10_10_10_REV: 0x8D9F;

  /**
   * WebGL token `0x8E22`. Use the named constant `gl.TRANSFORM_FEEDBACK` on a compatible rendering context.
   */
  static TRANSFORM_FEEDBACK: 0x8E22;

  /**
   * WebGL token `0x8E23`. Use the named constant `gl.TRANSFORM_FEEDBACK_PAUSED` on a compatible rendering context.
   */
  static TRANSFORM_FEEDBACK_PAUSED: 0x8E23;

  /**
   * WebGL token `0x8E24`. Use the named constant `gl.TRANSFORM_FEEDBACK_ACTIVE` on a compatible rendering context.
   */
  static TRANSFORM_FEEDBACK_ACTIVE: 0x8E24;

  /**
   * WebGL token `0x8E25`. Use the named constant `gl.TRANSFORM_FEEDBACK_BINDING` on a compatible rendering context.
   */
  static TRANSFORM_FEEDBACK_BINDING: 0x8E25;

  /**
   * WebGL token `0x912F`. Use the named constant `gl.TEXTURE_IMMUTABLE_FORMAT` on a compatible rendering context.
   */
  static TEXTURE_IMMUTABLE_FORMAT: 0x912F;

  /**
   * Query with `gl.getParameter(gl.MAX_ELEMENT_INDEX)`.
   */
  static MAX_ELEMENT_INDEX: 0x8D6B;

  /**
   * WebGL token `0x82DF`. Use the named constant `gl.TEXTURE_IMMUTABLE_LEVELS` on a compatible rendering context.
   */
  static TEXTURE_IMMUTABLE_LEVELS: 0x82DF;

  /**
   * WebGL token `-1`. Use the named constant `gl.TIMEOUT_IGNORED` on a compatible rendering context.
   */
  static TIMEOUT_IGNORED: -1;

  /**
   * WebGL token `0x9247`. Use the named constant `gl.MAX_CLIENT_WAIT_TIMEOUT_WEBGL` on a compatible rendering context.
   */
  static MAX_CLIENT_WAIT_TIMEOUT_WEBGL: 0x9247;

  /**
   * Passed to `clear` to clear the current depth buffer.
   */
  static DEPTH_BUFFER_BIT: 0x00000100;

  /**
   * Passed to `clear` to clear the current stencil buffer.
   */
  static STENCIL_BUFFER_BIT: 0x00000400;

  /**
   * Passed to `clear` to clear the current color buffer.
   */
  static COLOR_BUFFER_BIT: 0x00004000;

  /**
   * Passed to `drawElements` or `drawArrays` to draw single points.
   */
  static POINTS: 0x0000;

  /**
   * Passed to `drawElements` or `drawArrays` to draw lines. Each vertex connects to the one after it.
   */
  static LINES: 0x0001;

  /**
   * Passed to `drawElements` or `drawArrays` to draw lines. Each set of two vertices is treated as a separate line segment.
   */
  static LINE_LOOP: 0x0002;

  /**
   * Passed to `drawElements` or `drawArrays` to draw a connected group of line segments from the first vertex to the last.
   */
  static LINE_STRIP: 0x0003;

  /**
   * Passed to `drawElements` or `drawArrays` to draw triangles. Each set of three vertices creates a separate triangle.
   */
  static TRIANGLES: 0x0004;

  /**
   * Passed to `drawElements` or `drawArrays` to draw a connected group of triangles.
   */
  static TRIANGLE_STRIP: 0x0005;

  /**
   * Passed to `drawElements` or `drawArrays` to draw a connected group of triangles. Each vertex connects to the previous and the first vertex in the fan.
   */
  static TRIANGLE_FAN: 0x0006;

  /**
   * WebGL token `0`. Use the named constant `gl.ZERO` on a compatible rendering context.
   */
  static ZERO: 0;

  /**
   * WebGL token `1`. Use the named constant `gl.ONE` on a compatible rendering context.
   */
  static ONE: 1;

  /**
   * Passed to `blendFunc` or `blendFuncSeparate` to multiply a component by the source element's color.
   */
  static SRC_COLOR: 0x0300;

  /**
   * Passed to `blendFunc` or `blendFuncSeparate` to multiply a component by one minus the source element's color.
   */
  static ONE_MINUS_SRC_COLOR: 0x0301;

  /**
   * Passed to `blendFunc` or `blendFuncSeparate` to multiply a component by the source's alpha.
   */
  static SRC_ALPHA: 0x0302;

  /**
   * Passed to `blendFunc` or `blendFuncSeparate` to multiply a component by one minus the source's alpha.
   */
  static ONE_MINUS_SRC_ALPHA: 0x0303;

  /**
   * Passed to `blendFunc` or `blendFuncSeparate` to multiply a component by the destination's alpha.
   */
  static DST_ALPHA: 0x0304;

  /**
   * Passed to `blendFunc` or `blendFuncSeparate` to multiply a component by one minus the destination's alpha.
   */
  static ONE_MINUS_DST_ALPHA: 0x0305;

  /**
   * Passed to `blendFunc` or `blendFuncSeparate` to multiply a component by the destination's color.
   */
  static DST_COLOR: 0x0306;

  /**
   * Passed to `blendFunc` or `blendFuncSeparate` to multiply a component by one minus the destination's color.
   */
  static ONE_MINUS_DST_COLOR: 0x0307;

  /**
   * Passed to `blendFunc` or `blendFuncSeparate` to multiply a component by the minimum of source's alpha or one minus the destination's alpha.
   */
  static SRC_ALPHA_SATURATE: 0x0308;

  /**
   * Passed to `blendEquation` or `blendEquationSeparate` to set an addition blend function.
   */
  static FUNC_ADD: 0x8006;

  /**
   * Query with `gl.getParameter(gl.BLEND_EQUATION)`. Passed to `getParameter` to get the current RGB blend function.
   */
  static BLEND_EQUATION: 0x8009;

  /**
   * Query with `gl.getParameter(gl.BLEND_EQUATION_RGB)`. Passed to `getParameter` to get the current RGB blend function. Same as `BLEND_EQUATION`
   */
  static BLEND_EQUATION_RGB: 0x8009;

  /**
   * Query with `gl.getParameter(gl.BLEND_EQUATION_ALPHA)`. Passed to `getParameter` to get the current alpha blend function.
   */
  static BLEND_EQUATION_ALPHA: 0x883D;

  /**
   * Passed to `blendEquation` or `blendEquationSeparate` to specify a subtraction blend function (source - destination).
   */
  static FUNC_SUBTRACT: 0x800A;

  /**
   * Passed to `blendEquation` or `blendEquationSeparate` to specify a reverse subtraction blend function (destination - source).
   */
  static FUNC_REVERSE_SUBTRACT: 0x800B;

  /**
   * Query with `gl.getParameter(gl.BLEND_DST_RGB)`. Passed to `getParameter` to get the current destination RGB blend function.
   */
  static BLEND_DST_RGB: 0x80C8;

  /**
   * Query with `gl.getParameter(gl.BLEND_SRC_RGB)`. Passed to `getParameter` to get the current source RGB blend function.
   */
  static BLEND_SRC_RGB: 0x80C9;

  /**
   * Query with `gl.getParameter(gl.BLEND_DST_ALPHA)`. Passed to `getParameter` to get the current destination alpha blend function.
   */
  static BLEND_DST_ALPHA: 0x80CA;

  /**
   * Query with `gl.getParameter(gl.BLEND_SRC_ALPHA)`. Passed to `getParameter` to get the current source alpha blend function.
   */
  static BLEND_SRC_ALPHA: 0x80CB;

  /**
   * Passed to `blendFunc` or `blendFuncSeparate` to specify a constant color blend function.
   */
  static CONSTANT_COLOR: 0x8001;

  /**
   * Passed to `blendFunc` or `blendFuncSeparate` to specify one minus a constant color blend function.
   */
  static ONE_MINUS_CONSTANT_COLOR: 0x8002;

  /**
   * Passed to `blendFunc` or `blendFuncSeparate` to specify a constant alpha blend function.
   */
  static CONSTANT_ALPHA: 0x8003;

  /**
   * Passed to `blendFunc` or `blendFuncSeparate` to specify one minus a constant alpha blend function.
   */
  static ONE_MINUS_CONSTANT_ALPHA: 0x8004;

  /**
   * Query with `gl.getParameter(gl.BLEND_COLOR)`. Passed to `getParameter` to return the current blend color.
   */
  static BLEND_COLOR: 0x8005;

  /**
   * Passed to `bindBuffer` or `bufferData` to specify the type of buffer being used.
   */
  static ARRAY_BUFFER: 0x8892;

  /**
   * Passed to `bindBuffer` or `bufferData` to specify the type of buffer being used.
   */
  static ELEMENT_ARRAY_BUFFER: 0x8893;

  /**
   * Query with `gl.getParameter(gl.ARRAY_BUFFER_BINDING)`. Passed to `getParameter` to get the array buffer binding.
   */
  static ARRAY_BUFFER_BINDING: 0x8894;

  /**
   * Query with `gl.getParameter(gl.ELEMENT_ARRAY_BUFFER_BINDING)`. Passed to `getParameter` to get the current element array buffer.
   */
  static ELEMENT_ARRAY_BUFFER_BINDING: 0x8895;

  /**
   * Passed to `bufferData` as a hint about whether the contents of the buffer are likely to not be used often.
   */
  static STREAM_DRAW: 0x88E0;

  /**
   * Passed to `bufferData` as a hint about whether the contents of the buffer are likely to be used often and not change often.
   */
  static STATIC_DRAW: 0x88E4;

  /**
   * Passed to `bufferData` as a hint about whether the contents of the buffer are likely to be used often and change often.
   */
  static DYNAMIC_DRAW: 0x88E8;

  /**
   * Passed to `getBufferParameter` to get a buffer's size.
   */
  static BUFFER_SIZE: 0x8764;

  /**
   * Passed to `getBufferParameter` to get the hint for the buffer passed in when it was created.
   */
  static BUFFER_USAGE: 0x8765;

  /**
   * Passed to `getVertexAttrib` to read back the current vertex attribute.
   */
  static CURRENT_VERTEX_ATTRIB: 0x8626;

  /**
   * Passed to `cullFace` to specify that only front faces should be culled.
   */
  static FRONT: 0x0404;

  /**
   * Passed to `cullFace` to specify that only back faces should be culled.
   */
  static BACK: 0x0405;

  /**
   * Passed to `cullFace` to specify that front and back faces should be culled.
   */
  static FRONT_AND_BACK: 0x0408;

  /**
   * Passed to `enable`/`disable` to turn on/off culling. Can also be used with `getParameter` to find the current culling method.
   */
  static CULL_FACE: 0x0B44;

  /**
   * Passed to `enable`/`disable` to turn on/off blending. Can also be used with `getParameter` to find the current blending method.
   */
  static BLEND: 0x0BE2;

  /**
   * Passed to `enable`/`disable` to turn on/off dithering. Can also be used with `getParameter` to find the current dithering method.
   */
  static DITHER: 0x0BD0;

  /**
   * Passed to `enable`/`disable` to turn on/off the stencil test. Can also be used with `getParameter` to query the stencil test.
   */
  static STENCIL_TEST: 0x0B90;

  /**
   * Passed to `enable`/`disable` to turn on/off the depth test. Can also be used with `getParameter` to query the depth test.
   */
  static DEPTH_TEST: 0x0B71;

  /**
   * Passed to `enable`/`disable` to turn on/off the scissor test. Can also be used with `getParameter` to query the scissor test.
   */
  static SCISSOR_TEST: 0x0C11;

  /**
   * Passed to `enable`/`disable` to turn on/off the polygon offset. Useful for rendering hidden-line images, decals, and solids with highlighted edges. Can also be used with `getParameter` to query the scissor test.
   */
  static POLYGON_OFFSET_FILL: 0x8037;

  /**
   * Passed to `enable`/`disable` to turn on/off the alpha to coverage. Used in multi-sampling alpha channels.
   */
  static SAMPLE_ALPHA_TO_COVERAGE: 0x809E;

  /**
   * Passed to `enable`/`disable` to turn on/off the sample coverage. Used in multi-sampling.
   */
  static SAMPLE_COVERAGE: 0x80A0;

  /**
   * WebGL token `0`. Use the named constant `gl.NO_ERROR` on a compatible rendering context.
   */
  static NO_ERROR: 0;

  /**
   * Returned from `getError`.
   */
  static INVALID_ENUM: 0x0500;

  /**
   * Returned from `getError`.
   */
  static INVALID_VALUE: 0x0501;

  /**
   * Returned from `getError`.
   */
  static INVALID_OPERATION: 0x0502;

  /**
   * Returned from `getError`.
   */
  static OUT_OF_MEMORY: 0x0505;

  /**
   * Passed to `frontFace` to specify the front face of a polygon is drawn in the clockwise direction
   */
  static CW: 0x0900;

  /**
   * Passed to `frontFace` to specify the front face of a polygon is drawn in the counter clockwise direction
   */
  static CCW: 0x0901;

  /**
   * Query with `gl.getParameter(gl.LINE_WIDTH)`. Passed to `getParameter` to get the current `lineWidth` (set by the `lineWidth` method).
   */
  static LINE_WIDTH: 0x0B21;

  /**
   * Query with `gl.getParameter(gl.ALIASED_POINT_SIZE_RANGE)`. Passed to `getParameter` to get the current size of a point drawn with `gl.POINTS`
   */
  static ALIASED_POINT_SIZE_RANGE: 0x846D;

  /**
   * Query with `gl.getParameter(gl.ALIASED_LINE_WIDTH_RANGE)`. Passed to `getParameter` to get the range of available widths for a line. The `getParameter` method then returns an array with two elements: the first element is the minimum width value and the second element is the maximum width value.
   */
  static ALIASED_LINE_WIDTH_RANGE: 0x846E;

  /**
   * Query with `gl.getParameter(gl.CULL_FACE_MODE)`. Passed to `getParameter` to get the current value of `cullFace`. Should return `FRONT`, `BACK`, or `FRONT_AND_BACK`
   */
  static CULL_FACE_MODE: 0x0B45;

  /**
   * Query with `gl.getParameter(gl.FRONT_FACE)`. Passed to `getParameter` to determine the current value of `frontFace`. Should return `CW` or `CCW`.
   */
  static FRONT_FACE: 0x0B46;

  /**
   * Query with `gl.getParameter(gl.DEPTH_RANGE)`. Passed to `getParameter` to return a length-2 array of floats giving the current depth range.
   */
  static DEPTH_RANGE: 0x0B70;

  /**
   * Query with `gl.getParameter(gl.DEPTH_WRITEMASK)`. Passed to `getParameter` to determine if the depth write mask is enabled.
   */
  static DEPTH_WRITEMASK: 0x0B72;

  /**
   * Query with `gl.getParameter(gl.DEPTH_CLEAR_VALUE)`. Passed to `getParameter` to determine the current depth clear value.
   */
  static DEPTH_CLEAR_VALUE: 0x0B73;

  /**
   * Query with `gl.getParameter(gl.DEPTH_FUNC)`. Passed to `getParameter` to get the current depth function. Returns `NEVER`, `ALWAYS`, `LESS`, `EQUAL`, `LEQUAL`, `GREATER`, `GEQUAL`, or `NOTEQUAL`.
   */
  static DEPTH_FUNC: 0x0B74;

  /**
   * Query with `gl.getParameter(gl.STENCIL_CLEAR_VALUE)`. Passed to `getParameter` to get the value the stencil will be cleared to.
   */
  static STENCIL_CLEAR_VALUE: 0x0B91;

  /**
   * Query with `gl.getParameter(gl.STENCIL_FUNC)`. Passed to `getParameter` to get the current stencil function. Returns `NEVER`, `ALWAYS`, `LESS`, `EQUAL`, `LEQUAL`, `GREATER`, `GEQUAL`, or `NOTEQUAL`.
   */
  static STENCIL_FUNC: 0x0B92;

  /**
   * Query with `gl.getParameter(gl.STENCIL_FAIL)`. Passed to `getParameter` to get the current stencil fail function. Should return `KEEP`, `REPLACE`, `INCR`, `DECR`, `INVERT`, `INCR_WRAP`, or `DECR_WRAP`.
   */
  static STENCIL_FAIL: 0x0B94;

  /**
   * Query with `gl.getParameter(gl.STENCIL_PASS_DEPTH_FAIL)`. Passed to `getParameter` to get the current stencil fail function should the depth buffer test fail. Should return `KEEP`, `REPLACE`, `INCR`, `DECR`, `INVERT`, `INCR_WRAP`, or `DECR_WRAP`.
   */
  static STENCIL_PASS_DEPTH_FAIL: 0x0B95;

  /**
   * Query with `gl.getParameter(gl.STENCIL_PASS_DEPTH_PASS)`. Passed to `getParameter` to get the current stencil fail function should the depth buffer test pass. Should return `KEEP`, `REPLACE`, `INCR`, `DECR`, `INVERT`, `INCR_WRAP`, or `DECR_WRAP`.
   */
  static STENCIL_PASS_DEPTH_PASS: 0x0B96;

  /**
   * Query with `gl.getParameter(gl.STENCIL_REF)`. Passed to `getParameter` to get the reference value used for stencil tests.
   */
  static STENCIL_REF: 0x0B97;

  /**
   * Query with `gl.getParameter(gl.STENCIL_VALUE_MASK)`.
   */
  static STENCIL_VALUE_MASK: 0x0B93;

  /**
   * Query with `gl.getParameter(gl.STENCIL_WRITEMASK)`.
   */
  static STENCIL_WRITEMASK: 0x0B98;

  /**
   * Query with `gl.getParameter(gl.STENCIL_BACK_FUNC)`.
   */
  static STENCIL_BACK_FUNC: 0x8800;

  /**
   * Query with `gl.getParameter(gl.STENCIL_BACK_FAIL)`.
   */
  static STENCIL_BACK_FAIL: 0x8801;

  /**
   * Query with `gl.getParameter(gl.STENCIL_BACK_PASS_DEPTH_FAIL)`.
   */
  static STENCIL_BACK_PASS_DEPTH_FAIL: 0x8802;

  /**
   * Query with `gl.getParameter(gl.STENCIL_BACK_PASS_DEPTH_PASS)`.
   */
  static STENCIL_BACK_PASS_DEPTH_PASS: 0x8803;

  /**
   * Query with `gl.getParameter(gl.STENCIL_BACK_REF)`.
   */
  static STENCIL_BACK_REF: 0x8CA3;

  /**
   * Query with `gl.getParameter(gl.STENCIL_BACK_VALUE_MASK)`.
   */
  static STENCIL_BACK_VALUE_MASK: 0x8CA4;

  /**
   * Query with `gl.getParameter(gl.STENCIL_BACK_WRITEMASK)`.
   */
  static STENCIL_BACK_WRITEMASK: 0x8CA5;

  /**
   * Query with `gl.getParameter(gl.VIEWPORT)`. Returns an `Int32Array` with four elements for the current viewport dimensions.
   */
  static VIEWPORT: 0x0BA2;

  /**
   * Query with `gl.getParameter(gl.SCISSOR_BOX)`. Returns an `Int32Array` with four elements for the current scissor box dimensions.
   */
  static SCISSOR_BOX: 0x0C10;

  /**
   * Query with `gl.getParameter(gl.COLOR_CLEAR_VALUE)`.
   */
  static COLOR_CLEAR_VALUE: 0x0C22;

  /**
   * Query with `gl.getParameter(gl.COLOR_WRITEMASK)`.
   */
  static COLOR_WRITEMASK: 0x0C23;

  /**
   * Query with `gl.getParameter(gl.UNPACK_ALIGNMENT)`.
   */
  static UNPACK_ALIGNMENT: 0x0CF5;

  /**
   * Query with `gl.getParameter(gl.PACK_ALIGNMENT)`.
   */
  static PACK_ALIGNMENT: 0x0D05;

  /**
   * Query with `gl.getParameter(gl.MAX_TEXTURE_SIZE)`.
   */
  static MAX_TEXTURE_SIZE: 0x0D33;

  /**
   * Query with `gl.getParameter(gl.MAX_VIEWPORT_DIMS)`.
   */
  static MAX_VIEWPORT_DIMS: 0x0D3A;

  /**
   * Query with `gl.getParameter(gl.SUBPIXEL_BITS)`.
   */
  static SUBPIXEL_BITS: 0x0D50;

  /**
   * Query with `gl.getParameter(gl.RED_BITS)`.
   */
  static RED_BITS: 0x0D52;

  /**
   * Query with `gl.getParameter(gl.GREEN_BITS)`.
   */
  static GREEN_BITS: 0x0D53;

  /**
   * Query with `gl.getParameter(gl.BLUE_BITS)`.
   */
  static BLUE_BITS: 0x0D54;

  /**
   * Query with `gl.getParameter(gl.ALPHA_BITS)`.
   */
  static ALPHA_BITS: 0x0D55;

  /**
   * Query with `gl.getParameter(gl.DEPTH_BITS)`.
   */
  static DEPTH_BITS: 0x0D56;

  /**
   * Query with `gl.getParameter(gl.STENCIL_BITS)`.
   */
  static STENCIL_BITS: 0x0D57;

  /**
   * Query with `gl.getParameter(gl.POLYGON_OFFSET_UNITS)`.
   */
  static POLYGON_OFFSET_UNITS: 0x2A00;

  /**
   * Query with `gl.getParameter(gl.POLYGON_OFFSET_FACTOR)`.
   */
  static POLYGON_OFFSET_FACTOR: 0x8038;

  /**
   * Query with `gl.getParameter(gl.TEXTURE_BINDING_2D)`.
   */
  static TEXTURE_BINDING_2D: 0x8069;

  /**
   * Query with `gl.getParameter(gl.SAMPLE_BUFFERS)`.
   */
  static SAMPLE_BUFFERS: 0x80A8;

  /**
   * Query with `gl.getParameter(gl.SAMPLES)`.
   */
  static SAMPLES: 0x80A9;

  /**
   * Query with `gl.getParameter(gl.SAMPLE_COVERAGE_VALUE)`.
   */
  static SAMPLE_COVERAGE_VALUE: 0x80AA;

  /**
   * Query with `gl.getParameter(gl.SAMPLE_COVERAGE_INVERT)`.
   */
  static SAMPLE_COVERAGE_INVERT: 0x80AB;

  /**
   * Query with `gl.getParameter(gl.COMPRESSED_TEXTURE_FORMATS)`.
   */
  static COMPRESSED_TEXTURE_FORMATS: 0x86A3;

  /**
   * There is no preference for this behavior.
   */
  static DONT_CARE: 0x1100;

  /**
   * The most efficient behavior should be used.
   */
  static FASTEST: 0x1101;

  /**
   * The most correct or the highest quality option should be used.
   */
  static NICEST: 0x1102;

  /**
   * Hint for the quality of filtering when generating mipmap images with `WebGLRenderingContext.generateMipmap()`.
   */
  static GENERATE_MIPMAP_HINT: 0x8192;

  /**
   * WebGL token `0x1400`. Use the named constant `gl.BYTE` on a compatible rendering context.
   */
  static BYTE: 0x1400;

  /**
   * WebGL token `0x1401`. Use the named constant `gl.UNSIGNED_BYTE` on a compatible rendering context.
   */
  static UNSIGNED_BYTE: 0x1401;

  /**
   * WebGL token `0x1402`. Use the named constant `gl.SHORT` on a compatible rendering context.
   */
  static SHORT: 0x1402;

  /**
   * WebGL token `0x1403`. Use the named constant `gl.UNSIGNED_SHORT` on a compatible rendering context.
   */
  static UNSIGNED_SHORT: 0x1403;

  /**
   * WebGL token `0x1404`. Use the named constant `gl.INT` on a compatible rendering context.
   */
  static INT: 0x1404;

  /**
   * WebGL token `0x1405`. Use the named constant `gl.UNSIGNED_INT` on a compatible rendering context.
   */
  static UNSIGNED_INT: 0x1405;

  /**
   * WebGL token `0x1406`. Use the named constant `gl.FLOAT` on a compatible rendering context.
   */
  static FLOAT: 0x1406;

  /**
   * WebGL token `0x1902`. Use the named constant `gl.DEPTH_COMPONENT` on a compatible rendering context.
   */
  static DEPTH_COMPONENT: 0x1902;

  /**
   * WebGL token `0x1906`. Use the named constant `gl.ALPHA` on a compatible rendering context.
   */
  static ALPHA: 0x1906;

  /**
   * WebGL token `0x1907`. Use the named constant `gl.RGB` on a compatible rendering context.
   */
  static RGB: 0x1907;

  /**
   * WebGL token `0x1908`. Use the named constant `gl.RGBA` on a compatible rendering context.
   */
  static RGBA: 0x1908;

  /**
   * WebGL token `0x1909`. Use the named constant `gl.LUMINANCE` on a compatible rendering context.
   */
  static LUMINANCE: 0x1909;

  /**
   * WebGL token `0x190A`. Use the named constant `gl.LUMINANCE_ALPHA` on a compatible rendering context.
   */
  static LUMINANCE_ALPHA: 0x190A;

  /**
   * WebGL token `0x8033`. Use the named constant `gl.UNSIGNED_SHORT_4_4_4_4` on a compatible rendering context.
   */
  static UNSIGNED_SHORT_4_4_4_4: 0x8033;

  /**
   * WebGL token `0x8034`. Use the named constant `gl.UNSIGNED_SHORT_5_5_5_1` on a compatible rendering context.
   */
  static UNSIGNED_SHORT_5_5_5_1: 0x8034;

  /**
   * WebGL token `0x8363`. Use the named constant `gl.UNSIGNED_SHORT_5_6_5` on a compatible rendering context.
   */
  static UNSIGNED_SHORT_5_6_5: 0x8363;

  /**
   * Passed to `createShader` to define a fragment shader.
   */
  static FRAGMENT_SHADER: 0x8B30;

  /**
   * Passed to `createShader` to define a vertex shader
   */
  static VERTEX_SHADER: 0x8B31;

  /**
   * The maximum number of entries possible in the vertex attribute list.
   */
  static MAX_VERTEX_ATTRIBS: 0x8869;

  /**
   * WebGL token `0x8DFB`. Use the named constant `gl.MAX_VERTEX_UNIFORM_VECTORS` on a compatible rendering context.
   */
  static MAX_VERTEX_UNIFORM_VECTORS: 0x8DFB;

  /**
   * WebGL token `0x8DFC`. Use the named constant `gl.MAX_VARYING_VECTORS` on a compatible rendering context.
   */
  static MAX_VARYING_VECTORS: 0x8DFC;

  /**
   * WebGL token `0x8B4D`. Use the named constant `gl.MAX_COMBINED_TEXTURE_IMAGE_UNITS` on a compatible rendering context.
   */
  static MAX_COMBINED_TEXTURE_IMAGE_UNITS: 0x8B4D;

  /**
   * WebGL token `0x8B4C`. Use the named constant `gl.MAX_VERTEX_TEXTURE_IMAGE_UNITS` on a compatible rendering context.
   */
  static MAX_VERTEX_TEXTURE_IMAGE_UNITS: 0x8B4C;

  /**
   * Implementation-dependent number of maximum texture units. At least 8.
   */
  static MAX_TEXTURE_IMAGE_UNITS: 0x8872;

  /**
   * WebGL token `0x8DFD`. Use the named constant `gl.MAX_FRAGMENT_UNIFORM_VECTORS` on a compatible rendering context.
   */
  static MAX_FRAGMENT_UNIFORM_VECTORS: 0x8DFD;

  /**
   * WebGL token `0x8B4F`. Use the named constant `gl.SHADER_TYPE` on a compatible rendering context.
   */
  static SHADER_TYPE: 0x8B4F;

  /**
   * Passed to `getShaderParameter` to determine if a shader was deleted via `deleteShader`. Returns true if it was, false otherwise.
   */
  static DELETE_STATUS: 0x8B80;

  /**
   * Passed to `getProgramParameter` after calling `linkProgram` to determine if a program was linked correctly. Returns false if there were errors. Use `getProgramInfoLog` to find the exact error.
   */
  static LINK_STATUS: 0x8B82;

  /**
   * Passed to `getProgramParameter` after calling `validateProgram` to determine if it is valid. Returns false if errors were found.
   */
  static VALIDATE_STATUS: 0x8B83;

  /**
   * Passed to `getProgramParameter` after calling `attachShader` to determine if the shader was attached correctly. Returns false if errors occurred.
   */
  static ATTACHED_SHADERS: 0x8B85;

  /**
   * Passed to `getProgramParameter` to get the number of uniforms active in a program.
   */
  static ACTIVE_UNIFORMS: 0x8B86;

  /**
   * Passed to `getProgramParameter` to get the number of attributes active in a program.
   */
  static ACTIVE_ATTRIBUTES: 0x8B89;

  /**
   * WebGL token `0x8B8C`. Use the named constant `gl.SHADING_LANGUAGE_VERSION` on a compatible rendering context.
   */
  static SHADING_LANGUAGE_VERSION: 0x8B8C;

  /**
   * WebGL token `0x8B8D`. Use the named constant `gl.CURRENT_PROGRAM` on a compatible rendering context.
   */
  static CURRENT_PROGRAM: 0x8B8D;

  /**
   * Passed to `depthFunction` or `stencilFunction` to specify depth or stencil tests will never pass, i.e., nothing will be drawn.
   */
  static NEVER: 0x0200;

  /**
   * Passed to `depthFunction` or `stencilFunction` to specify depth or stencil tests will pass if the new depth value is less than the stored value.
   */
  static LESS: 0x0201;

  /**
   * Passed to `depthFunction` or `stencilFunction` to specify depth or stencil tests will pass if the new depth value is equals to the stored value.
   */
  static EQUAL: 0x0202;

  /**
   * Passed to `depthFunction` or `stencilFunction` to specify depth or stencil tests will pass if the new depth value is less than or equal to the stored value.
   */
  static LEQUAL: 0x0203;

  /**
   * Passed to `depthFunction` or `stencilFunction` to specify depth or stencil tests will pass if the new depth value is greater than the stored value.
   */
  static GREATER: 0x0204;

  /**
   * Passed to `depthFunction` or `stencilFunction` to specify depth or stencil tests will pass if the new depth value is not equal to the stored value.
   */
  static NOTEQUAL: 0x0205;

  /**
   * Passed to `depthFunction` or `stencilFunction` to specify depth or stencil tests will pass if the new depth value is greater than or equal to the stored value.
   */
  static GEQUAL: 0x0206;

  /**
   * Passed to `depthFunction` or `stencilFunction` to specify depth or stencil tests will always pass, i.e., pixels will be drawn in the order they are drawn.
   */
  static ALWAYS: 0x0207;

  /**
   * WebGL token `0x1E00`. Use the named constant `gl.KEEP` on a compatible rendering context.
   */
  static KEEP: 0x1E00;

  /**
   * WebGL token `0x1E01`. Use the named constant `gl.REPLACE` on a compatible rendering context.
   */
  static REPLACE: 0x1E01;

  /**
   * WebGL token `0x1E02`. Use the named constant `gl.INCR` on a compatible rendering context.
   */
  static INCR: 0x1E02;

  /**
   * WebGL token `0x1E03`. Use the named constant `gl.DECR` on a compatible rendering context.
   */
  static DECR: 0x1E03;

  /**
   * WebGL token `0x150A`. Use the named constant `gl.INVERT` on a compatible rendering context.
   */
  static INVERT: 0x150A;

  /**
   * WebGL token `0x8507`. Use the named constant `gl.INCR_WRAP` on a compatible rendering context.
   */
  static INCR_WRAP: 0x8507;

  /**
   * WebGL token `0x8508`. Use the named constant `gl.DECR_WRAP` on a compatible rendering context.
   */
  static DECR_WRAP: 0x8508;

  /**
   * Query with `gl.getParameter(gl.VENDOR)`.
   */
  static VENDOR: 0x1F00;

  /**
   * Query with `gl.getParameter(gl.RENDERER)`.
   */
  static RENDERER: 0x1F01;

  /**
   * Query with `gl.getParameter(gl.VERSION)`.
   */
  static VERSION: 0x1F02;

  /**
   * WebGL token `0x2600`. Use the named constant `gl.NEAREST` on a compatible rendering context.
   */
  static NEAREST: 0x2600;

  /**
   * WebGL token `0x2601`. Use the named constant `gl.LINEAR` on a compatible rendering context.
   */
  static LINEAR: 0x2601;

  /**
   * WebGL token `0x2700`. Use the named constant `gl.NEAREST_MIPMAP_NEAREST` on a compatible rendering context.
   */
  static NEAREST_MIPMAP_NEAREST: 0x2700;

  /**
   * WebGL token `0x2701`. Use the named constant `gl.LINEAR_MIPMAP_NEAREST` on a compatible rendering context.
   */
  static LINEAR_MIPMAP_NEAREST: 0x2701;

  /**
   * WebGL token `0x2702`. Use the named constant `gl.NEAREST_MIPMAP_LINEAR` on a compatible rendering context.
   */
  static NEAREST_MIPMAP_LINEAR: 0x2702;

  /**
   * WebGL token `0x2703`. Use the named constant `gl.LINEAR_MIPMAP_LINEAR` on a compatible rendering context.
   */
  static LINEAR_MIPMAP_LINEAR: 0x2703;

  /**
   * WebGL token `0x2800`. Use the named constant `gl.TEXTURE_MAG_FILTER` on a compatible rendering context.
   */
  static TEXTURE_MAG_FILTER: 0x2800;

  /**
   * WebGL token `0x2801`. Use the named constant `gl.TEXTURE_MIN_FILTER` on a compatible rendering context.
   */
  static TEXTURE_MIN_FILTER: 0x2801;

  /**
   * WebGL token `0x2802`. Use the named constant `gl.TEXTURE_WRAP_S` on a compatible rendering context.
   */
  static TEXTURE_WRAP_S: 0x2802;

  /**
   * WebGL token `0x2803`. Use the named constant `gl.TEXTURE_WRAP_T` on a compatible rendering context.
   */
  static TEXTURE_WRAP_T: 0x2803;

  /**
   * WebGL token `0x0DE1`. Use the named constant `gl.TEXTURE_2D` on a compatible rendering context.
   */
  static TEXTURE_2D: 0x0DE1;

  /**
   * WebGL token `0x1702`. Use the named constant `gl.TEXTURE` on a compatible rendering context.
   */
  static TEXTURE: 0x1702;

  /**
   * WebGL token `0x8513`. Use the named constant `gl.TEXTURE_CUBE_MAP` on a compatible rendering context.
   */
  static TEXTURE_CUBE_MAP: 0x8513;

  /**
   * WebGL token `0x8514`. Use the named constant `gl.TEXTURE_BINDING_CUBE_MAP` on a compatible rendering context.
   */
  static TEXTURE_BINDING_CUBE_MAP: 0x8514;

  /**
   * WebGL token `0x8515`. Use the named constant `gl.TEXTURE_CUBE_MAP_POSITIVE_X` on a compatible rendering context.
   */
  static TEXTURE_CUBE_MAP_POSITIVE_X: 0x8515;

  /**
   * WebGL token `0x8516`. Use the named constant `gl.TEXTURE_CUBE_MAP_NEGATIVE_X` on a compatible rendering context.
   */
  static TEXTURE_CUBE_MAP_NEGATIVE_X: 0x8516;

  /**
   * WebGL token `0x8517`. Use the named constant `gl.TEXTURE_CUBE_MAP_POSITIVE_Y` on a compatible rendering context.
   */
  static TEXTURE_CUBE_MAP_POSITIVE_Y: 0x8517;

  /**
   * WebGL token `0x8518`. Use the named constant `gl.TEXTURE_CUBE_MAP_NEGATIVE_Y` on a compatible rendering context.
   */
  static TEXTURE_CUBE_MAP_NEGATIVE_Y: 0x8518;

  /**
   * WebGL token `0x8519`. Use the named constant `gl.TEXTURE_CUBE_MAP_POSITIVE_Z` on a compatible rendering context.
   */
  static TEXTURE_CUBE_MAP_POSITIVE_Z: 0x8519;

  /**
   * WebGL token `0x851A`. Use the named constant `gl.TEXTURE_CUBE_MAP_NEGATIVE_Z` on a compatible rendering context.
   */
  static TEXTURE_CUBE_MAP_NEGATIVE_Z: 0x851A;

  /**
   * WebGL token `0x851C`. Use the named constant `gl.MAX_CUBE_MAP_TEXTURE_SIZE` on a compatible rendering context.
   */
  static MAX_CUBE_MAP_TEXTURE_SIZE: 0x851C;

  /**
   * WebGL token `0x84C0`. Use the named constant `gl.TEXTURE0` on a compatible rendering context.
   */
  static TEXTURE0: 0x84C0;

  /**
   * WebGL token `0x84C1`. Use the named constant `gl.TEXTURE1` on a compatible rendering context.
   */
  static TEXTURE1: 0x84C1;

  /**
   * WebGL token `0x84C2`. Use the named constant `gl.TEXTURE2` on a compatible rendering context.
   */
  static TEXTURE2: 0x84C2;

  /**
   * WebGL token `0x84C3`. Use the named constant `gl.TEXTURE3` on a compatible rendering context.
   */
  static TEXTURE3: 0x84C3;

  /**
   * WebGL token `0x84C4`. Use the named constant `gl.TEXTURE4` on a compatible rendering context.
   */
  static TEXTURE4: 0x84C4;

  /**
   * WebGL token `0x84C5`. Use the named constant `gl.TEXTURE5` on a compatible rendering context.
   */
  static TEXTURE5: 0x84C5;

  /**
   * WebGL token `0x84C6`. Use the named constant `gl.TEXTURE6` on a compatible rendering context.
   */
  static TEXTURE6: 0x84C6;

  /**
   * WebGL token `0x84C7`. Use the named constant `gl.TEXTURE7` on a compatible rendering context.
   */
  static TEXTURE7: 0x84C7;

  /**
   * WebGL token `0x84C8`. Use the named constant `gl.TEXTURE8` on a compatible rendering context.
   */
  static TEXTURE8: 0x84C8;

  /**
   * WebGL token `0x84C9`. Use the named constant `gl.TEXTURE9` on a compatible rendering context.
   */
  static TEXTURE9: 0x84C9;

  /**
   * WebGL token `0x84CA`. Use the named constant `gl.TEXTURE10` on a compatible rendering context.
   */
  static TEXTURE10: 0x84CA;

  /**
   * WebGL token `0x84CB`. Use the named constant `gl.TEXTURE11` on a compatible rendering context.
   */
  static TEXTURE11: 0x84CB;

  /**
   * WebGL token `0x84CC`. Use the named constant `gl.TEXTURE12` on a compatible rendering context.
   */
  static TEXTURE12: 0x84CC;

  /**
   * WebGL token `0x84CD`. Use the named constant `gl.TEXTURE13` on a compatible rendering context.
   */
  static TEXTURE13: 0x84CD;

  /**
   * WebGL token `0x84CE`. Use the named constant `gl.TEXTURE14` on a compatible rendering context.
   */
  static TEXTURE14: 0x84CE;

  /**
   * WebGL token `0x84CF`. Use the named constant `gl.TEXTURE15` on a compatible rendering context.
   */
  static TEXTURE15: 0x84CF;

  /**
   * WebGL token `0x84D0`. Use the named constant `gl.TEXTURE16` on a compatible rendering context.
   */
  static TEXTURE16: 0x84D0;

  /**
   * WebGL token `0x84D1`. Use the named constant `gl.TEXTURE17` on a compatible rendering context.
   */
  static TEXTURE17: 0x84D1;

  /**
   * WebGL token `0x84D2`. Use the named constant `gl.TEXTURE18` on a compatible rendering context.
   */
  static TEXTURE18: 0x84D2;

  /**
   * WebGL token `0x84D3`. Use the named constant `gl.TEXTURE19` on a compatible rendering context.
   */
  static TEXTURE19: 0x84D3;

  /**
   * WebGL token `0x84D4`. Use the named constant `gl.TEXTURE20` on a compatible rendering context.
   */
  static TEXTURE20: 0x84D4;

  /**
   * WebGL token `0x84D5`. Use the named constant `gl.TEXTURE21` on a compatible rendering context.
   */
  static TEXTURE21: 0x84D5;

  /**
   * WebGL token `0x84D6`. Use the named constant `gl.TEXTURE22` on a compatible rendering context.
   */
  static TEXTURE22: 0x84D6;

  /**
   * WebGL token `0x84D7`. Use the named constant `gl.TEXTURE23` on a compatible rendering context.
   */
  static TEXTURE23: 0x84D7;

  /**
   * WebGL token `0x84D8`. Use the named constant `gl.TEXTURE24` on a compatible rendering context.
   */
  static TEXTURE24: 0x84D8;

  /**
   * WebGL token `0x84D9`. Use the named constant `gl.TEXTURE25` on a compatible rendering context.
   */
  static TEXTURE25: 0x84D9;

  /**
   * WebGL token `0x84DA`. Use the named constant `gl.TEXTURE26` on a compatible rendering context.
   */
  static TEXTURE26: 0x84DA;

  /**
   * WebGL token `0x84DB`. Use the named constant `gl.TEXTURE27` on a compatible rendering context.
   */
  static TEXTURE27: 0x84DB;

  /**
   * WebGL token `0x84DC`. Use the named constant `gl.TEXTURE28` on a compatible rendering context.
   */
  static TEXTURE28: 0x84DC;

  /**
   * WebGL token `0x84DD`. Use the named constant `gl.TEXTURE29` on a compatible rendering context.
   */
  static TEXTURE29: 0x84DD;

  /**
   * WebGL token `0x84DE`. Use the named constant `gl.TEXTURE30` on a compatible rendering context.
   */
  static TEXTURE30: 0x84DE;

  /**
   * WebGL token `0x84DF`. Use the named constant `gl.TEXTURE31` on a compatible rendering context.
   */
  static TEXTURE31: 0x84DF;

  /**
   * The current active texture unit.
   */
  static ACTIVE_TEXTURE: 0x84E0;

  /**
   * WebGL token `0x2901`. Use the named constant `gl.REPEAT` on a compatible rendering context.
   */
  static REPEAT: 0x2901;

  /**
   * WebGL token `0x812F`. Use the named constant `gl.CLAMP_TO_EDGE` on a compatible rendering context.
   */
  static CLAMP_TO_EDGE: 0x812F;

  /**
   * WebGL token `0x8370`. Use the named constant `gl.MIRRORED_REPEAT` on a compatible rendering context.
   */
  static MIRRORED_REPEAT: 0x8370;

  /**
   * WebGL token `0x8B50`. Use the named constant `gl.FLOAT_VEC2` on a compatible rendering context.
   */
  static FLOAT_VEC2: 0x8B50;

  /**
   * WebGL token `0x8B51`. Use the named constant `gl.FLOAT_VEC3` on a compatible rendering context.
   */
  static FLOAT_VEC3: 0x8B51;

  /**
   * WebGL token `0x8B52`. Use the named constant `gl.FLOAT_VEC4` on a compatible rendering context.
   */
  static FLOAT_VEC4: 0x8B52;

  /**
   * WebGL token `0x8B53`. Use the named constant `gl.INT_VEC2` on a compatible rendering context.
   */
  static INT_VEC2: 0x8B53;

  /**
   * WebGL token `0x8B54`. Use the named constant `gl.INT_VEC3` on a compatible rendering context.
   */
  static INT_VEC3: 0x8B54;

  /**
   * WebGL token `0x8B55`. Use the named constant `gl.INT_VEC4` on a compatible rendering context.
   */
  static INT_VEC4: 0x8B55;

  /**
   * WebGL token `0x8B56`. Use the named constant `gl.BOOL` on a compatible rendering context.
   */
  static BOOL: 0x8B56;

  /**
   * WebGL token `0x8B57`. Use the named constant `gl.BOOL_VEC2` on a compatible rendering context.
   */
  static BOOL_VEC2: 0x8B57;

  /**
   * WebGL token `0x8B58`. Use the named constant `gl.BOOL_VEC3` on a compatible rendering context.
   */
  static BOOL_VEC3: 0x8B58;

  /**
   * WebGL token `0x8B59`. Use the named constant `gl.BOOL_VEC4` on a compatible rendering context.
   */
  static BOOL_VEC4: 0x8B59;

  /**
   * WebGL token `0x8B5A`. Use the named constant `gl.FLOAT_MAT2` on a compatible rendering context.
   */
  static FLOAT_MAT2: 0x8B5A;

  /**
   * WebGL token `0x8B5B`. Use the named constant `gl.FLOAT_MAT3` on a compatible rendering context.
   */
  static FLOAT_MAT3: 0x8B5B;

  /**
   * WebGL token `0x8B5C`. Use the named constant `gl.FLOAT_MAT4` on a compatible rendering context.
   */
  static FLOAT_MAT4: 0x8B5C;

  /**
   * WebGL token `0x8B5E`. Use the named constant `gl.SAMPLER_2D` on a compatible rendering context.
   */
  static SAMPLER_2D: 0x8B5E;

  /**
   * WebGL token `0x8B60`. Use the named constant `gl.SAMPLER_CUBE` on a compatible rendering context.
   */
  static SAMPLER_CUBE: 0x8B60;

  /**
   * WebGL token `0x8622`. Use the named constant `gl.VERTEX_ATTRIB_ARRAY_ENABLED` on a compatible rendering context.
   */
  static VERTEX_ATTRIB_ARRAY_ENABLED: 0x8622;

  /**
   * WebGL token `0x8623`. Use the named constant `gl.VERTEX_ATTRIB_ARRAY_SIZE` on a compatible rendering context.
   */
  static VERTEX_ATTRIB_ARRAY_SIZE: 0x8623;

  /**
   * WebGL token `0x8624`. Use the named constant `gl.VERTEX_ATTRIB_ARRAY_STRIDE` on a compatible rendering context.
   */
  static VERTEX_ATTRIB_ARRAY_STRIDE: 0x8624;

  /**
   * WebGL token `0x8625`. Use the named constant `gl.VERTEX_ATTRIB_ARRAY_TYPE` on a compatible rendering context.
   */
  static VERTEX_ATTRIB_ARRAY_TYPE: 0x8625;

  /**
   * WebGL token `0x886A`. Use the named constant `gl.VERTEX_ATTRIB_ARRAY_NORMALIZED` on a compatible rendering context.
   */
  static VERTEX_ATTRIB_ARRAY_NORMALIZED: 0x886A;

  /**
   * WebGL token `0x8645`. Use the named constant `gl.VERTEX_ATTRIB_ARRAY_POINTER` on a compatible rendering context.
   */
  static VERTEX_ATTRIB_ARRAY_POINTER: 0x8645;

  /**
   * WebGL token `0x889F`. Use the named constant `gl.VERTEX_ATTRIB_ARRAY_BUFFER_BINDING` on a compatible rendering context.
   */
  static VERTEX_ATTRIB_ARRAY_BUFFER_BINDING: 0x889F;

  /**
   * Query with `gl.getParameter(gl.IMPLEMENTATION_COLOR_READ_TYPE)`.
   */
  static IMPLEMENTATION_COLOR_READ_TYPE: 0x8B9A;

  /**
   * Query with `gl.getParameter(gl.IMPLEMENTATION_COLOR_READ_FORMAT)`.
   */
  static IMPLEMENTATION_COLOR_READ_FORMAT: 0x8B9B;

  /**
   * Passed to `getShaderParameter` to get the status of the compilation. Returns false if the shader was not compiled. You can then query `getShaderInfoLog` to find the exact error
   */
  static COMPILE_STATUS: 0x8B81;

  /**
   * WebGL token `0x8DF0`. Use the named constant `gl.LOW_FLOAT` on a compatible rendering context.
   */
  static LOW_FLOAT: 0x8DF0;

  /**
   * WebGL token `0x8DF1`. Use the named constant `gl.MEDIUM_FLOAT` on a compatible rendering context.
   */
  static MEDIUM_FLOAT: 0x8DF1;

  /**
   * WebGL token `0x8DF2`. Use the named constant `gl.HIGH_FLOAT` on a compatible rendering context.
   */
  static HIGH_FLOAT: 0x8DF2;

  /**
   * WebGL token `0x8DF3`. Use the named constant `gl.LOW_INT` on a compatible rendering context.
   */
  static LOW_INT: 0x8DF3;

  /**
   * WebGL token `0x8DF4`. Use the named constant `gl.MEDIUM_INT` on a compatible rendering context.
   */
  static MEDIUM_INT: 0x8DF4;

  /**
   * WebGL token `0x8DF5`. Use the named constant `gl.HIGH_INT` on a compatible rendering context.
   */
  static HIGH_INT: 0x8DF5;

  /**
   * WebGL token `0x8D40`. Use the named constant `gl.FRAMEBUFFER` on a compatible rendering context.
   */
  static FRAMEBUFFER: 0x8D40;

  /**
   * WebGL token `0x8D41`. Use the named constant `gl.RENDERBUFFER` on a compatible rendering context.
   */
  static RENDERBUFFER: 0x8D41;

  /**
   * WebGL token `0x8056`. Use the named constant `gl.RGBA4` on a compatible rendering context.
   */
  static RGBA4: 0x8056;

  /**
   * WebGL token `0x8057`. Use the named constant `gl.RGB5_A1` on a compatible rendering context.
   */
  static RGB5_A1: 0x8057;

  /**
   * WebGL token `0x8058`. Use the named constant `gl.RGBA8` on a compatible rendering context.
   */
  static RGBA8: 0x8058;

  /**
   * WebGL token `0x8D62`. Use the named constant `gl.RGB565` on a compatible rendering context.
   */
  static RGB565: 0x8D62;

  /**
   * WebGL token `0x81A5`. Use the named constant `gl.DEPTH_COMPONENT16` on a compatible rendering context.
   */
  static DEPTH_COMPONENT16: 0x81A5;

  /**
   * WebGL token `0x8D48`. Use the named constant `gl.STENCIL_INDEX8` on a compatible rendering context.
   */
  static STENCIL_INDEX8: 0x8D48;

  /**
   * WebGL token `0x84F9`. Use the named constant `gl.DEPTH_STENCIL` on a compatible rendering context.
   */
  static DEPTH_STENCIL: 0x84F9;

  /**
   * WebGL token `0x8D42`. Use the named constant `gl.RENDERBUFFER_WIDTH` on a compatible rendering context.
   */
  static RENDERBUFFER_WIDTH: 0x8D42;

  /**
   * WebGL token `0x8D43`. Use the named constant `gl.RENDERBUFFER_HEIGHT` on a compatible rendering context.
   */
  static RENDERBUFFER_HEIGHT: 0x8D43;

  /**
   * WebGL token `0x8D44`. Use the named constant `gl.RENDERBUFFER_INTERNAL_FORMAT` on a compatible rendering context.
   */
  static RENDERBUFFER_INTERNAL_FORMAT: 0x8D44;

  /**
   * WebGL token `0x8D50`. Use the named constant `gl.RENDERBUFFER_RED_SIZE` on a compatible rendering context.
   */
  static RENDERBUFFER_RED_SIZE: 0x8D50;

  /**
   * WebGL token `0x8D51`. Use the named constant `gl.RENDERBUFFER_GREEN_SIZE` on a compatible rendering context.
   */
  static RENDERBUFFER_GREEN_SIZE: 0x8D51;

  /**
   * WebGL token `0x8D52`. Use the named constant `gl.RENDERBUFFER_BLUE_SIZE` on a compatible rendering context.
   */
  static RENDERBUFFER_BLUE_SIZE: 0x8D52;

  /**
   * WebGL token `0x8D53`. Use the named constant `gl.RENDERBUFFER_ALPHA_SIZE` on a compatible rendering context.
   */
  static RENDERBUFFER_ALPHA_SIZE: 0x8D53;

  /**
   * WebGL token `0x8D54`. Use the named constant `gl.RENDERBUFFER_DEPTH_SIZE` on a compatible rendering context.
   */
  static RENDERBUFFER_DEPTH_SIZE: 0x8D54;

  /**
   * WebGL token `0x8D55`. Use the named constant `gl.RENDERBUFFER_STENCIL_SIZE` on a compatible rendering context.
   */
  static RENDERBUFFER_STENCIL_SIZE: 0x8D55;

  /**
   * WebGL token `0x8CD0`. Use the named constant `gl.FRAMEBUFFER_ATTACHMENT_OBJECT_TYPE` on a compatible rendering context.
   */
  static FRAMEBUFFER_ATTACHMENT_OBJECT_TYPE: 0x8CD0;

  /**
   * WebGL token `0x8CD1`. Use the named constant `gl.FRAMEBUFFER_ATTACHMENT_OBJECT_NAME` on a compatible rendering context.
   */
  static FRAMEBUFFER_ATTACHMENT_OBJECT_NAME: 0x8CD1;

  /**
   * WebGL token `0x8CD2`. Use the named constant `gl.FRAMEBUFFER_ATTACHMENT_TEXTURE_LEVEL` on a compatible rendering context.
   */
  static FRAMEBUFFER_ATTACHMENT_TEXTURE_LEVEL: 0x8CD2;

  /**
   * WebGL token `0x8CD3`. Use the named constant `gl.FRAMEBUFFER_ATTACHMENT_TEXTURE_CUBE_MAP_FACE` on a compatible rendering context.
   */
  static FRAMEBUFFER_ATTACHMENT_TEXTURE_CUBE_MAP_FACE: 0x8CD3;

  /**
   * WebGL token `0x8CE0`. Use the named constant `gl.COLOR_ATTACHMENT0` on a compatible rendering context.
   */
  static COLOR_ATTACHMENT0: 0x8CE0;

  /**
   * WebGL token `0x8D00`. Use the named constant `gl.DEPTH_ATTACHMENT` on a compatible rendering context.
   */
  static DEPTH_ATTACHMENT: 0x8D00;

  /**
   * WebGL token `0x8D20`. Use the named constant `gl.STENCIL_ATTACHMENT` on a compatible rendering context.
   */
  static STENCIL_ATTACHMENT: 0x8D20;

  /**
   * WebGL token `0x821A`. Use the named constant `gl.DEPTH_STENCIL_ATTACHMENT` on a compatible rendering context.
   */
  static DEPTH_STENCIL_ATTACHMENT: 0x821A;

  /**
   * WebGL token `0`. Use the named constant `gl.NONE` on a compatible rendering context.
   */
  static NONE: 0;

  /**
   * WebGL token `0x8CD5`. Use the named constant `gl.FRAMEBUFFER_COMPLETE` on a compatible rendering context.
   */
  static FRAMEBUFFER_COMPLETE: 0x8CD5;

  /**
   * WebGL token `0x8CD6`. Use the named constant `gl.FRAMEBUFFER_INCOMPLETE_ATTACHMENT` on a compatible rendering context.
   */
  static FRAMEBUFFER_INCOMPLETE_ATTACHMENT: 0x8CD6;

  /**
   * WebGL token `0x8CD7`. Use the named constant `gl.FRAMEBUFFER_INCOMPLETE_MISSING_ATTACHMENT` on a compatible rendering context.
   */
  static FRAMEBUFFER_INCOMPLETE_MISSING_ATTACHMENT: 0x8CD7;

  /**
   * WebGL token `0x8CD9`. Use the named constant `gl.FRAMEBUFFER_INCOMPLETE_DIMENSIONS` on a compatible rendering context.
   */
  static FRAMEBUFFER_INCOMPLETE_DIMENSIONS: 0x8CD9;

  /**
   * WebGL token `0x8CDD`. Use the named constant `gl.FRAMEBUFFER_UNSUPPORTED` on a compatible rendering context.
   */
  static FRAMEBUFFER_UNSUPPORTED: 0x8CDD;

  /**
   * WebGL token `0x8CA6`. Use the named constant `gl.FRAMEBUFFER_BINDING` on a compatible rendering context.
   */
  static FRAMEBUFFER_BINDING: 0x8CA6;

  /**
   * WebGL token `0x8CA7`. Use the named constant `gl.RENDERBUFFER_BINDING` on a compatible rendering context.
   */
  static RENDERBUFFER_BINDING: 0x8CA7;

  /**
   * WebGL token `0x84E8`. Use the named constant `gl.MAX_RENDERBUFFER_SIZE` on a compatible rendering context.
   */
  static MAX_RENDERBUFFER_SIZE: 0x84E8;

  /**
   * WebGL token `0x0506`. Use the named constant `gl.INVALID_FRAMEBUFFER_OPERATION` on a compatible rendering context.
   */
  static INVALID_FRAMEBUFFER_OPERATION: 0x0506;

  /**
   * WebGL token `0x9240`. Use the named constant `gl.UNPACK_FLIP_Y_WEBGL` on a compatible rendering context.
   */
  static UNPACK_FLIP_Y_WEBGL: 0x9240;

  /**
   * WebGL token `0x9241`. Use the named constant `gl.UNPACK_PREMULTIPLY_ALPHA_WEBGL` on a compatible rendering context.
   */
  static UNPACK_PREMULTIPLY_ALPHA_WEBGL: 0x9241;

  /**
   * Returned from `getError`.
   */
  static CONTEXT_LOST_WEBGL: 0x9242;

  /**
   * WebGL token `0x9243`. Use the named constant `gl.UNPACK_COLORSPACE_CONVERSION_WEBGL` on a compatible rendering context.
   */
  static UNPACK_COLORSPACE_CONVERSION_WEBGL: 0x9243;

  /**
   * Query with `gl.getParameter(gl.BROWSER_DEFAULT_WEBGL)`.
   */
  static BROWSER_DEFAULT_WEBGL: 0x9244;
}
