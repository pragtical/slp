/// texture samples texels from the texture bound to sampler at texture coordinate P. An optional bias, specified in bias is included in the level-of-detail computation that is used to choose mipmap(s) from which to sample.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/texture.xhtml)
gvec4 texture(gsampler1D sampler, float P, [float bias]);

/// texture samples texels from the texture bound to sampler at texture coordinate P. An optional bias, specified in bias is included in the level-of-detail computation that is used to choose mipmap(s) from which to sample.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/texture.xhtml)
gvec4 texture(gsampler2D sampler, vec2 P, [float bias]);

/// texture samples texels from the texture bound to sampler at texture coordinate P. An optional bias, specified in bias is included in the level-of-detail computation that is used to choose mipmap(s) from which to sample.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/texture.xhtml)
gvec4 texture(gsampler3D sampler, vec3 P, [float bias]);

/// texture samples texels from the texture bound to sampler at texture coordinate P. An optional bias, specified in bias is included in the level-of-detail computation that is used to choose mipmap(s) from which to sample.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/texture.xhtml)
gvec4 texture(gsamplerCube sampler, vec3 P, [float bias]);

/// texture samples texels from the texture bound to sampler at texture coordinate P. An optional bias, specified in bias is included in the level-of-detail computation that is used to choose mipmap(s) from which to sample.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/texture.xhtml)
float texture(sampler1DShadow sampler, vec3 P, [float bias]);

/// texture samples texels from the texture bound to sampler at texture coordinate P. An optional bias, specified in bias is included in the level-of-detail computation that is used to choose mipmap(s) from which to sample.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/texture.xhtml)
float texture(sampler2DShadow sampler, vec3 P, [float bias]);

/// texture samples texels from the texture bound to sampler at texture coordinate P. An optional bias, specified in bias is included in the level-of-detail computation that is used to choose mipmap(s) from which to sample.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/texture.xhtml)
float texture(samplerCubeShadow sampler, vec4 P, [float bias]);

/// texture samples texels from the texture bound to sampler at texture coordinate P. An optional bias, specified in bias is included in the level-of-detail computation that is used to choose mipmap(s) from which to sample.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/texture.xhtml)
gvec4 texture(gsampler1DArray sampler, vec2 P, [float bias]);

/// texture samples texels from the texture bound to sampler at texture coordinate P. An optional bias, specified in bias is included in the level-of-detail computation that is used to choose mipmap(s) from which to sample.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/texture.xhtml)
gvec4 texture(gsampler2DArray sampler, vec3 P, [float bias]);

/// texture samples texels from the texture bound to sampler at texture coordinate P. An optional bias, specified in bias is included in the level-of-detail computation that is used to choose mipmap(s) from which to sample.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/texture.xhtml)
gvec4 texture(gsamplerCubeArray sampler, vec4 P, [float bias]);

/// texture samples texels from the texture bound to sampler at texture coordinate P. An optional bias, specified in bias is included in the level-of-detail computation that is used to choose mipmap(s) from which to sample.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/texture.xhtml)
float texture(sampler1DArrayShadow sampler, vec3 P, [float bias]);

/// texture samples texels from the texture bound to sampler at texture coordinate P. An optional bias, specified in bias is included in the level-of-detail computation that is used to choose mipmap(s) from which to sample.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/texture.xhtml)
float texture(sampler2DArrayShadow sampler, vec4 P, [float bias]);

/// texture samples texels from the texture bound to sampler at texture coordinate P. An optional bias, specified in bias is included in the level-of-detail computation that is used to choose mipmap(s) from which to sample.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/texture.xhtml)
gvec4 texture(gsampler2DRect sampler, vec2 P);

/// texture samples texels from the texture bound to sampler at texture coordinate P. An optional bias, specified in bias is included in the level-of-detail computation that is used to choose mipmap(s) from which to sample.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/texture.xhtml)
float texture(sampler2DRectShadow sampler, vec3 P);

/// texture samples texels from the texture bound to sampler at texture coordinate P. An optional bias, specified in bias is included in the level-of-detail computation that is used to choose mipmap(s) from which to sample.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/texture.xhtml)
float texture(samplerCubeArrayShadow sampler, vec4 P, float compare);
