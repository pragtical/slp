/// textureProjLod performs a texture lookup with projection from an explicitly specified level-of-detail. The texture coordinates consumed from P, not including the last component of P, are divided by the last component of P. The resulting 3rd component of P in the shadow forms is used as Dref. After these values are computed, the texture lookup proceeds as in textureLod, with lod used to specify the level-of-detail from which the texture will be sampled.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureProjLod.xhtml)
gvec4 textureProjLod(gsampler1D sampler, vec2 P, float lod);

/// textureProjLod performs a texture lookup with projection from an explicitly specified level-of-detail. The texture coordinates consumed from P, not including the last component of P, are divided by the last component of P. The resulting 3rd component of P in the shadow forms is used as Dref. After these values are computed, the texture lookup proceeds as in textureLod, with lod used to specify the level-of-detail from which the texture will be sampled.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureProjLod.xhtml)
gvec4 textureProjLod(gsampler1D sampler, vec4 P, float lod);

/// textureProjLod performs a texture lookup with projection from an explicitly specified level-of-detail. The texture coordinates consumed from P, not including the last component of P, are divided by the last component of P. The resulting 3rd component of P in the shadow forms is used as Dref. After these values are computed, the texture lookup proceeds as in textureLod, with lod used to specify the level-of-detail from which the texture will be sampled.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureProjLod.xhtml)
gvec4 textureProjLod(gsampler2D sampler, vec3 P, float lod);

/// textureProjLod performs a texture lookup with projection from an explicitly specified level-of-detail. The texture coordinates consumed from P, not including the last component of P, are divided by the last component of P. The resulting 3rd component of P in the shadow forms is used as Dref. After these values are computed, the texture lookup proceeds as in textureLod, with lod used to specify the level-of-detail from which the texture will be sampled.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureProjLod.xhtml)
gvec4 textureProjLod(gsampler2D sampler, vec4 P, float lod);

/// textureProjLod performs a texture lookup with projection from an explicitly specified level-of-detail. The texture coordinates consumed from P, not including the last component of P, are divided by the last component of P. The resulting 3rd component of P in the shadow forms is used as Dref. After these values are computed, the texture lookup proceeds as in textureLod, with lod used to specify the level-of-detail from which the texture will be sampled.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureProjLod.xhtml)
gvec4 textureProjLod(gsampler3D sampler, vec4 P, float lod);

/// textureProjLod performs a texture lookup with projection from an explicitly specified level-of-detail. The texture coordinates consumed from P, not including the last component of P, are divided by the last component of P. The resulting 3rd component of P in the shadow forms is used as Dref. After these values are computed, the texture lookup proceeds as in textureLod, with lod used to specify the level-of-detail from which the texture will be sampled.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureProjLod.xhtml)
float textureProjLod(sampler1DShadow sampler, vec4 P, float lod);

/// textureProjLod performs a texture lookup with projection from an explicitly specified level-of-detail. The texture coordinates consumed from P, not including the last component of P, are divided by the last component of P. The resulting 3rd component of P in the shadow forms is used as Dref. After these values are computed, the texture lookup proceeds as in textureLod, with lod used to specify the level-of-detail from which the texture will be sampled.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureProjLod.xhtml)
float textureProjLod(sampler2DShadow sampler, vec4 P, float lod);
