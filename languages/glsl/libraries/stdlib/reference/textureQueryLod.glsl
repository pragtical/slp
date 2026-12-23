/// Available only in the fragment shader, textureQueryLod computes the level-of-detail that would be used to sample from a texture. The mipmap array(s) that would be accessed is returned in the x component of the return value. The computed level-of-detail relative to the base level is returned in the y component of the return value.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureQueryLod.xhtml)
vec2 textureQueryLod(gsampler1D sampler, float P);

/// Available only in the fragment shader, textureQueryLod computes the level-of-detail that would be used to sample from a texture. The mipmap array(s) that would be accessed is returned in the x component of the return value. The computed level-of-detail relative to the base level is returned in the y component of the return value.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureQueryLod.xhtml)
vec2 textureQueryLod(gsampler2D sampler, vec2 P);

/// Available only in the fragment shader, textureQueryLod computes the level-of-detail that would be used to sample from a texture. The mipmap array(s) that would be accessed is returned in the x component of the return value. The computed level-of-detail relative to the base level is returned in the y component of the return value.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureQueryLod.xhtml)
vec2 textureQueryLod(gsampler3D sampler, vec3 P);

/// Available only in the fragment shader, textureQueryLod computes the level-of-detail that would be used to sample from a texture. The mipmap array(s) that would be accessed is returned in the x component of the return value. The computed level-of-detail relative to the base level is returned in the y component of the return value.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureQueryLod.xhtml)
vec2 textureQueryLod(gsamplerCube sampler, vec3 P);

/// Available only in the fragment shader, textureQueryLod computes the level-of-detail that would be used to sample from a texture. The mipmap array(s) that would be accessed is returned in the x component of the return value. The computed level-of-detail relative to the base level is returned in the y component of the return value.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureQueryLod.xhtml)
vec2 textureQueryLod(gsampler1DArray sampler, float P);

/// Available only in the fragment shader, textureQueryLod computes the level-of-detail that would be used to sample from a texture. The mipmap array(s) that would be accessed is returned in the x component of the return value. The computed level-of-detail relative to the base level is returned in the y component of the return value.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureQueryLod.xhtml)
vec2 textureQueryLod(gsampler2DArray sampler, vec2 P);

/// Available only in the fragment shader, textureQueryLod computes the level-of-detail that would be used to sample from a texture. The mipmap array(s) that would be accessed is returned in the x component of the return value. The computed level-of-detail relative to the base level is returned in the y component of the return value.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureQueryLod.xhtml)
vec2 textureQueryLod(gsamplerCubeArray sampler, vec3 P);

/// Available only in the fragment shader, textureQueryLod computes the level-of-detail that would be used to sample from a texture. The mipmap array(s) that would be accessed is returned in the x component of the return value. The computed level-of-detail relative to the base level is returned in the y component of the return value.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureQueryLod.xhtml)
vec2 textureQueryLod(sampler1DShadow sampler, float P);

/// Available only in the fragment shader, textureQueryLod computes the level-of-detail that would be used to sample from a texture. The mipmap array(s) that would be accessed is returned in the x component of the return value. The computed level-of-detail relative to the base level is returned in the y component of the return value.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureQueryLod.xhtml)
vec2 textureQueryLod(sampler2DShadow sampler, vec2 P);

/// Available only in the fragment shader, textureQueryLod computes the level-of-detail that would be used to sample from a texture. The mipmap array(s) that would be accessed is returned in the x component of the return value. The computed level-of-detail relative to the base level is returned in the y component of the return value.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureQueryLod.xhtml)
vec2 textureQueryLod(samplerCubeShadow sampler, vec3 P);

/// Available only in the fragment shader, textureQueryLod computes the level-of-detail that would be used to sample from a texture. The mipmap array(s) that would be accessed is returned in the x component of the return value. The computed level-of-detail relative to the base level is returned in the y component of the return value.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureQueryLod.xhtml)
vec2 textureQueryLod(sampler1DArrayShadow sampler, float P);

/// Available only in the fragment shader, textureQueryLod computes the level-of-detail that would be used to sample from a texture. The mipmap array(s) that would be accessed is returned in the x component of the return value. The computed level-of-detail relative to the base level is returned in the y component of the return value.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureQueryLod.xhtml)
vec2 textureQueryLod(sampler2DArrayShadow sampler, vec2 P);

/// Available only in the fragment shader, textureQueryLod computes the level-of-detail that would be used to sample from a texture. The mipmap array(s) that would be accessed is returned in the x component of the return value. The computed level-of-detail relative to the base level is returned in the y component of the return value.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureQueryLod.xhtml)
vec2 textureQueryLod(samplerCubeArrayShadow sampler, vec3 P);
