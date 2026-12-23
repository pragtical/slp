/// textureOffset performs a texture lookup at coordinate P from the texture bound to sampler with an additional offset, specified in texels in offset that will be applied to the (u, v, w) texture coordinates before looking up each texel. The offset value must be a constant expression. A limited range of offset values are supported; the minimum and maximum offset values are implementation-dependent and may be determined by querying GL_MIN_PROGRAM_TEXEL_OFFSET and GL_MAX_PROGRAM_TEXEL_OFFSET, respectively.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureOffset.xhtml)
gvec4 textureOffset(gsampler1D sampler, float P, int offset, [float bias]);

/// textureOffset performs a texture lookup at coordinate P from the texture bound to sampler with an additional offset, specified in texels in offset that will be applied to the (u, v, w) texture coordinates before looking up each texel. The offset value must be a constant expression. A limited range of offset values are supported; the minimum and maximum offset values are implementation-dependent and may be determined by querying GL_MIN_PROGRAM_TEXEL_OFFSET and GL_MAX_PROGRAM_TEXEL_OFFSET, respectively.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureOffset.xhtml)
gvec4 textureOffset(gsampler2D sampler, vec2 P, ivec2 offset, [float bias]);

/// textureOffset performs a texture lookup at coordinate P from the texture bound to sampler with an additional offset, specified in texels in offset that will be applied to the (u, v, w) texture coordinates before looking up each texel. The offset value must be a constant expression. A limited range of offset values are supported; the minimum and maximum offset values are implementation-dependent and may be determined by querying GL_MIN_PROGRAM_TEXEL_OFFSET and GL_MAX_PROGRAM_TEXEL_OFFSET, respectively.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureOffset.xhtml)
gvec4 textureOffset(gsampler3D sampler, vec3 P, ivec3 offset, [float bias]);

/// textureOffset performs a texture lookup at coordinate P from the texture bound to sampler with an additional offset, specified in texels in offset that will be applied to the (u, v, w) texture coordinates before looking up each texel. The offset value must be a constant expression. A limited range of offset values are supported; the minimum and maximum offset values are implementation-dependent and may be determined by querying GL_MIN_PROGRAM_TEXEL_OFFSET and GL_MAX_PROGRAM_TEXEL_OFFSET, respectively.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureOffset.xhtml)
gvec4 textureOffset(gsampler2DRect sampler, vec2 P, ivec2 offset);

/// textureOffset performs a texture lookup at coordinate P from the texture bound to sampler with an additional offset, specified in texels in offset that will be applied to the (u, v, w) texture coordinates before looking up each texel. The offset value must be a constant expression. A limited range of offset values are supported; the minimum and maximum offset values are implementation-dependent and may be determined by querying GL_MIN_PROGRAM_TEXEL_OFFSET and GL_MAX_PROGRAM_TEXEL_OFFSET, respectively.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureOffset.xhtml)
float textureOffset(sampler2DRectShadow sampler, vec3 P, ivec2 offset);

/// textureOffset performs a texture lookup at coordinate P from the texture bound to sampler with an additional offset, specified in texels in offset that will be applied to the (u, v, w) texture coordinates before looking up each texel. The offset value must be a constant expression. A limited range of offset values are supported; the minimum and maximum offset values are implementation-dependent and may be determined by querying GL_MIN_PROGRAM_TEXEL_OFFSET and GL_MAX_PROGRAM_TEXEL_OFFSET, respectively.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureOffset.xhtml)
float textureOffset(sampler1DShadow sampler, vec3 P, int offset, [float bias]);

/// textureOffset performs a texture lookup at coordinate P from the texture bound to sampler with an additional offset, specified in texels in offset that will be applied to the (u, v, w) texture coordinates before looking up each texel. The offset value must be a constant expression. A limited range of offset values are supported; the minimum and maximum offset values are implementation-dependent and may be determined by querying GL_MIN_PROGRAM_TEXEL_OFFSET and GL_MAX_PROGRAM_TEXEL_OFFSET, respectively.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureOffset.xhtml)
float textureOffset(sampler2DShadow sampler, vec4 P, ivec2 offset, [float bias]);

/// textureOffset performs a texture lookup at coordinate P from the texture bound to sampler with an additional offset, specified in texels in offset that will be applied to the (u, v, w) texture coordinates before looking up each texel. The offset value must be a constant expression. A limited range of offset values are supported; the minimum and maximum offset values are implementation-dependent and may be determined by querying GL_MIN_PROGRAM_TEXEL_OFFSET and GL_MAX_PROGRAM_TEXEL_OFFSET, respectively.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureOffset.xhtml)
gvec4 textureOffset(gsampler1DArray sampler, vec2 P, int offset, [float bias]);

/// textureOffset performs a texture lookup at coordinate P from the texture bound to sampler with an additional offset, specified in texels in offset that will be applied to the (u, v, w) texture coordinates before looking up each texel. The offset value must be a constant expression. A limited range of offset values are supported; the minimum and maximum offset values are implementation-dependent and may be determined by querying GL_MIN_PROGRAM_TEXEL_OFFSET and GL_MAX_PROGRAM_TEXEL_OFFSET, respectively.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureOffset.xhtml)
gvec4 textureOffset(gsampler2DArray sampler, vec3 P, ivec2 offset, [float bias]);

/// textureOffset performs a texture lookup at coordinate P from the texture bound to sampler with an additional offset, specified in texels in offset that will be applied to the (u, v, w) texture coordinates before looking up each texel. The offset value must be a constant expression. A limited range of offset values are supported; the minimum and maximum offset values are implementation-dependent and may be determined by querying GL_MIN_PROGRAM_TEXEL_OFFSET and GL_MAX_PROGRAM_TEXEL_OFFSET, respectively.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureOffset.xhtml)
float textureOffset(sampler1DArrayShadow sampler, vec3 P, int offset);

/// textureOffset performs a texture lookup at coordinate P from the texture bound to sampler with an additional offset, specified in texels in offset that will be applied to the (u, v, w) texture coordinates before looking up each texel. The offset value must be a constant expression. A limited range of offset values are supported; the minimum and maximum offset values are implementation-dependent and may be determined by querying GL_MIN_PROGRAM_TEXEL_OFFSET and GL_MAX_PROGRAM_TEXEL_OFFSET, respectively.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureOffset.xhtml)
float textureOffset(sampler2DArrayShadow sampler, vec4 P, vec2 offset);
