/// textureProjOffset performs a texture lookup with projection. The texture coordinates consumed from P, not including the last component of P, are divided by the last component of P. The resulting 3rd component of P in the shadow forms is used as Dref. After these values are computed, the texture lookup proceeds as in textureOffset, with the offset used to offset the computed texture coordinates.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureProjOffset.xhtml)
gvec4 textureProjOffset(gsampler1D sampler, vec2 P, int offset, [float bias]);

/// textureProjOffset performs a texture lookup with projection. The texture coordinates consumed from P, not including the last component of P, are divided by the last component of P. The resulting 3rd component of P in the shadow forms is used as Dref. After these values are computed, the texture lookup proceeds as in textureOffset, with the offset used to offset the computed texture coordinates.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureProjOffset.xhtml)
gvec4 textureProjOffset(gsampler1D sampler, vec4 P, int offset, [float bias]);

/// textureProjOffset performs a texture lookup with projection. The texture coordinates consumed from P, not including the last component of P, are divided by the last component of P. The resulting 3rd component of P in the shadow forms is used as Dref. After these values are computed, the texture lookup proceeds as in textureOffset, with the offset used to offset the computed texture coordinates.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureProjOffset.xhtml)
gvec4 textureProjOffset(gsampler2D sampler, vec3 P, ivec2 offset, [float bias]);

/// textureProjOffset performs a texture lookup with projection. The texture coordinates consumed from P, not including the last component of P, are divided by the last component of P. The resulting 3rd component of P in the shadow forms is used as Dref. After these values are computed, the texture lookup proceeds as in textureOffset, with the offset used to offset the computed texture coordinates.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureProjOffset.xhtml)
gvec4 textureProjOffset(gsampler2D sampler, vec4 P, ivec2 offset, [float bias]);

/// textureProjOffset performs a texture lookup with projection. The texture coordinates consumed from P, not including the last component of P, are divided by the last component of P. The resulting 3rd component of P in the shadow forms is used as Dref. After these values are computed, the texture lookup proceeds as in textureOffset, with the offset used to offset the computed texture coordinates.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureProjOffset.xhtml)
gvec4 textureProjOffset(gsampler3D sampler, vec4 P, ivec3 offset, [float bias]);

/// textureProjOffset performs a texture lookup with projection. The texture coordinates consumed from P, not including the last component of P, are divided by the last component of P. The resulting 3rd component of P in the shadow forms is used as Dref. After these values are computed, the texture lookup proceeds as in textureOffset, with the offset used to offset the computed texture coordinates.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureProjOffset.xhtml)
float textureProjOffset(sampler1DShadow sampler, vec4 P, int offset, [float bias]);

/// textureProjOffset performs a texture lookup with projection. The texture coordinates consumed from P, not including the last component of P, are divided by the last component of P. The resulting 3rd component of P in the shadow forms is used as Dref. After these values are computed, the texture lookup proceeds as in textureOffset, with the offset used to offset the computed texture coordinates.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureProjOffset.xhtml)
float textureProjOffset(sampler2DShadow sampler, vec4 P, ivec2 offset, [float bias]);

/// textureProjOffset performs a texture lookup with projection. The texture coordinates consumed from P, not including the last component of P, are divided by the last component of P. The resulting 3rd component of P in the shadow forms is used as Dref. After these values are computed, the texture lookup proceeds as in textureOffset, with the offset used to offset the computed texture coordinates.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureProjOffset.xhtml)
gvec4 textureProjOffset(gsampler2DRect sampler, vec3 P, ivec2 offset);

/// textureProjOffset performs a texture lookup with projection. The texture coordinates consumed from P, not including the last component of P, are divided by the last component of P. The resulting 3rd component of P in the shadow forms is used as Dref. After these values are computed, the texture lookup proceeds as in textureOffset, with the offset used to offset the computed texture coordinates.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureProjOffset.xhtml)
gvec4 textureProjOffset(gsampler2DRect sampler, vec4 P, ivec2 offset);

/// textureProjOffset performs a texture lookup with projection. The texture coordinates consumed from P, not including the last component of P, are divided by the last component of P. The resulting 3rd component of P in the shadow forms is used as Dref. After these values are computed, the texture lookup proceeds as in textureOffset, with the offset used to offset the computed texture coordinates.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureProjOffset.xhtml)
float textureProjOffset(sampler2DRectShadow sampler, vec4 P, ivec2 offset);
