/// textureGather returns the value:
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureGather.xhtml)
gvec4 textureGather(gsampler2D sampler, vec2 P, [int comp]);

/// textureGather returns the value:
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureGather.xhtml)
gvec4 textureGather(gsampler2DArray sampler, vec3 P, [int comp]);

/// textureGather returns the value:
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureGather.xhtml)
gvec4 textureGather(gsamplerCube sampler, vec3 P, [int comp]);

/// textureGather returns the value:
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureGather.xhtml)
gvec4 textureGather(gsamplerCubeArray sampler, vec4 P, [int comp]);

/// textureGather returns the value:
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureGather.xhtml)
gvec4 textureGather(gsampler2DRect sampler, vec3 P, [int comp]);

/// textureGather returns the value:
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureGather.xhtml)
vec4 textureGather(sampler2DShadow sampler, vec2 P, float refZ);

/// textureGather returns the value:
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureGather.xhtml)
vec4 textureGather(sampler2DArrayShadow sampler, vec3 P, float refZ);

/// textureGather returns the value:
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureGather.xhtml)
vec4 textureGather(samplerCubeShadow sampler, vec3 P, float refZ);

/// textureGather returns the value:
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureGather.xhtml)
vec4 textureGather(samplerCubeArrayShadow sampler, vec4 P, float refZ);

/// textureGather returns the value:
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureGather.xhtml)
vec4 textureGather(sampler2DRectShadow sampler, vec2 P, float refZ);
