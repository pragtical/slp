/// textureGrad performs a texture lookup at coordinate P from the texture bound to sampler with explicit texture coordinate gradiends as specified in dPdx and dPdy. Set:
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureGrad.xhtml)
gvec4 textureGrad(gsampler1D sampler, float P, float dPdx, float dPdy);

/// textureGrad performs a texture lookup at coordinate P from the texture bound to sampler with explicit texture coordinate gradiends as specified in dPdx and dPdy. Set:
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureGrad.xhtml)
gvec4 textureGrad(gsampler2D sampler, vec2 P, vec2 dPdx, vec2 dPdy);

/// textureGrad performs a texture lookup at coordinate P from the texture bound to sampler with explicit texture coordinate gradiends as specified in dPdx and dPdy. Set:
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureGrad.xhtml)
gvec4 textureGrad(gsampler3D sampler, vec3 P, vec3 dPdx, vec3 dPdy);

/// textureGrad performs a texture lookup at coordinate P from the texture bound to sampler with explicit texture coordinate gradiends as specified in dPdx and dPdy. Set:
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureGrad.xhtml)
gvec4 textureGrad(gsamplerCube sampler, vec3 P, vec3 dPdx, vec3 dPdy);

/// textureGrad performs a texture lookup at coordinate P from the texture bound to sampler with explicit texture coordinate gradiends as specified in dPdx and dPdy. Set:
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureGrad.xhtml)
gvec4 textureGrad(gsampler2DRect sampler, vec2 P, vec2 dPdx, vec2 dPdy);

/// textureGrad performs a texture lookup at coordinate P from the texture bound to sampler with explicit texture coordinate gradiends as specified in dPdx and dPdy. Set:
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureGrad.xhtml)
float textureGrad(sampler2DRectShadow sampler, vec3 P, vec2 dPdx, vec2 dPdy);

/// textureGrad performs a texture lookup at coordinate P from the texture bound to sampler with explicit texture coordinate gradiends as specified in dPdx and dPdy. Set:
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureGrad.xhtml)
float textureGrad(sampler1DShadow sampler, vec3 P, float dPdx, float dPdy);

/// textureGrad performs a texture lookup at coordinate P from the texture bound to sampler with explicit texture coordinate gradiends as specified in dPdx and dPdy. Set:
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureGrad.xhtml)
gvec4 textureGrad(gsampler1DArray sampler, vec2 P, float dPdx, float dPdy);

/// textureGrad performs a texture lookup at coordinate P from the texture bound to sampler with explicit texture coordinate gradiends as specified in dPdx and dPdy. Set:
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureGrad.xhtml)
gvec4 textureGrad(gsampler2DArray sampler, vec3 P, vec2 dPdx, vec2 dPdy);

/// textureGrad performs a texture lookup at coordinate P from the texture bound to sampler with explicit texture coordinate gradiends as specified in dPdx and dPdy. Set:
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureGrad.xhtml)
float textureGrad(sampler1DArrayShadow sampler, vec3 P, float dPdx, float dPdy);

/// textureGrad performs a texture lookup at coordinate P from the texture bound to sampler with explicit texture coordinate gradiends as specified in dPdx and dPdy. Set:
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureGrad.xhtml)
float textureGrad(sampler2DShadow sampler, vec3 P, vec2 dPdx, vec2 dPdy);

/// textureGrad performs a texture lookup at coordinate P from the texture bound to sampler with explicit texture coordinate gradiends as specified in dPdx and dPdy. Set:
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureGrad.xhtml)
float textureGrad(samplerCubeShadow sampler, vec4 P, vec3 dPdx, vec3 dPdy);

/// textureGrad performs a texture lookup at coordinate P from the texture bound to sampler with explicit texture coordinate gradiends as specified in dPdx and dPdy. Set:
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureGrad.xhtml)
float textureGrad(sampler2DArrayShadow sampler, vec4 P, vec2 dPdx, vec2 dPdy);

/// textureGrad performs a texture lookup at coordinate P from the texture bound to sampler with explicit texture coordinate gradiends as specified in dPdx and dPdy. Set:
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureGrad.xhtml)
gvec4 textureGrad(gsamplerCubeArray sampler, vec4 P, vec3 dPdx, vec3 dPdy);
