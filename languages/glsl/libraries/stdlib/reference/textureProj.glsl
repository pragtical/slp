/// textureProj performs a texture lookup with projection. The texture coordinates consumed from P, not including the last component of P, are divided by the last component of P. The resulting 3rd component of P in the shadow forms is used as Dref. After these values are computed, the texture lookup proceeds as in texture.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureProj.xhtml)
gvec4 textureProj(gsampler1D sampler, vec2 P, [float bias]);

/// textureProj performs a texture lookup with projection. The texture coordinates consumed from P, not including the last component of P, are divided by the last component of P. The resulting 3rd component of P in the shadow forms is used as Dref. After these values are computed, the texture lookup proceeds as in texture.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureProj.xhtml)
gvec4 textureProj(gsampler1D sampler, vec4 P, [float bias]);

/// textureProj performs a texture lookup with projection. The texture coordinates consumed from P, not including the last component of P, are divided by the last component of P. The resulting 3rd component of P in the shadow forms is used as Dref. After these values are computed, the texture lookup proceeds as in texture.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureProj.xhtml)
gvec4 textureProj(gsampler2D sampler, vec3 P, [float bias]);

/// textureProj performs a texture lookup with projection. The texture coordinates consumed from P, not including the last component of P, are divided by the last component of P. The resulting 3rd component of P in the shadow forms is used as Dref. After these values are computed, the texture lookup proceeds as in texture.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureProj.xhtml)
gvec4 textureProj(gsampler2D sampler, vec4 P, [float bias]);

/// textureProj performs a texture lookup with projection. The texture coordinates consumed from P, not including the last component of P, are divided by the last component of P. The resulting 3rd component of P in the shadow forms is used as Dref. After these values are computed, the texture lookup proceeds as in texture.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureProj.xhtml)
gvec4 textureProj(gsampler3D sampler, vec4 P, [float bias]);

/// textureProj performs a texture lookup with projection. The texture coordinates consumed from P, not including the last component of P, are divided by the last component of P. The resulting 3rd component of P in the shadow forms is used as Dref. After these values are computed, the texture lookup proceeds as in texture.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureProj.xhtml)
float textureProj(sampler1DShadow sampler, vec4 P, [float bias]);

/// textureProj performs a texture lookup with projection. The texture coordinates consumed from P, not including the last component of P, are divided by the last component of P. The resulting 3rd component of P in the shadow forms is used as Dref. After these values are computed, the texture lookup proceeds as in texture.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureProj.xhtml)
float textureProj(sampler2DShadow sampler, vec4 P, [float bias]);

/// textureProj performs a texture lookup with projection. The texture coordinates consumed from P, not including the last component of P, are divided by the last component of P. The resulting 3rd component of P in the shadow forms is used as Dref. After these values are computed, the texture lookup proceeds as in texture.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureProj.xhtml)
gvec4 textureProj(gsampler2DRect sampler, vec3 P);

/// textureProj performs a texture lookup with projection. The texture coordinates consumed from P, not including the last component of P, are divided by the last component of P. The resulting 3rd component of P in the shadow forms is used as Dref. After these values are computed, the texture lookup proceeds as in texture.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureProj.xhtml)
gvec4 textureProj(gsampler2DRect sampler, vec4 P);

/// textureProj performs a texture lookup with projection. The texture coordinates consumed from P, not including the last component of P, are divided by the last component of P. The resulting 3rd component of P in the shadow forms is used as Dref. After these values are computed, the texture lookup proceeds as in texture.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureProj.xhtml)
float textureProj(sampler2DRectShadow sampler, vec4 P);
