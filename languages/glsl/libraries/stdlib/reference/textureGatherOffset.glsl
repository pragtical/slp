/// textureGatherOffset returns the value:
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureGatherOffset.xhtml)
gvec4 textureGatherOffset(gsampler2D sampler, vec2 P, ivec2 offset, [int comp]);

/// textureGatherOffset returns the value:
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureGatherOffset.xhtml)
gvec4 textureGatherOffset(gsampler2DArray sampler, vec3 P, ivec2 offset, [int comp]);

/// textureGatherOffset returns the value:
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureGatherOffset.xhtml)
gvec4 textureGatherOffset(gsampler2DRect sampler, vec3 P, ivec2 offset, [int comp]);

/// textureGatherOffset returns the value:
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureGatherOffset.xhtml)
vec4 textureGatherOffset(sampler2DShadow sampler, vec2 P, float refZ, ivec2 offset);

/// textureGatherOffset returns the value:
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureGatherOffset.xhtml)
vec4 textureGatherOffset(sampler2DArrayShadow sampler, vec3 P, float refZ, ivec2 offset);

/// textureGatherOffset returns the value:
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureGatherOffset.xhtml)
vec4 textureGatherOffset(sampler2DRectShadow sampler, vec2 P, float refZ, ivec2 offset);
