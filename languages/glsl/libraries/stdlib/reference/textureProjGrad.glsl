/// textureProjGrad performs a texture lookup with projection and explicit gradients. The texture coordinates consumed from P, not including the last component of P, are divided by the last component of P. The resulting 3rd component of P in the shadow forms is used as Dref. After these values are computed, the texture lookup proceeds as in textureGrad, passing dPdx and dPdy as gradients.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureProjGrad.xhtml)
gvec4 textureProjGrad(gsampler1D sampler, vec2 P, float pDx, float pDy);

/// textureProjGrad performs a texture lookup with projection and explicit gradients. The texture coordinates consumed from P, not including the last component of P, are divided by the last component of P. The resulting 3rd component of P in the shadow forms is used as Dref. After these values are computed, the texture lookup proceeds as in textureGrad, passing dPdx and dPdy as gradients.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureProjGrad.xhtml)
gvec4 textureProjGrad(gsampler1D sampler, vec4 P, float pDx, float pDy);

/// textureProjGrad performs a texture lookup with projection and explicit gradients. The texture coordinates consumed from P, not including the last component of P, are divided by the last component of P. The resulting 3rd component of P in the shadow forms is used as Dref. After these values are computed, the texture lookup proceeds as in textureGrad, passing dPdx and dPdy as gradients.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureProjGrad.xhtml)
gvec4 textureProjGrad(gsampler2D sampler, vec3 P, vec2 pDx, vec2 pDy);

/// textureProjGrad performs a texture lookup with projection and explicit gradients. The texture coordinates consumed from P, not including the last component of P, are divided by the last component of P. The resulting 3rd component of P in the shadow forms is used as Dref. After these values are computed, the texture lookup proceeds as in textureGrad, passing dPdx and dPdy as gradients.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureProjGrad.xhtml)
gvec4 textureProjGrad(gsampler2D sampler, vec4 P, vec2 pDx, vec2 pDy);

/// textureProjGrad performs a texture lookup with projection and explicit gradients. The texture coordinates consumed from P, not including the last component of P, are divided by the last component of P. The resulting 3rd component of P in the shadow forms is used as Dref. After these values are computed, the texture lookup proceeds as in textureGrad, passing dPdx and dPdy as gradients.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureProjGrad.xhtml)
gvec4 textureProjGrad(gsampler3D sampler, vec4 P, vec3 pDx, vec3 pDy);

/// textureProjGrad performs a texture lookup with projection and explicit gradients. The texture coordinates consumed from P, not including the last component of P, are divided by the last component of P. The resulting 3rd component of P in the shadow forms is used as Dref. After these values are computed, the texture lookup proceeds as in textureGrad, passing dPdx and dPdy as gradients.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureProjGrad.xhtml)
float textureProjGrad(sampler1DShadow sampler, vec4 P, float pDx, float pDy);

/// textureProjGrad performs a texture lookup with projection and explicit gradients. The texture coordinates consumed from P, not including the last component of P, are divided by the last component of P. The resulting 3rd component of P in the shadow forms is used as Dref. After these values are computed, the texture lookup proceeds as in textureGrad, passing dPdx and dPdy as gradients.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureProjGrad.xhtml)
float textureProjGrad(sampler2DShadow sampler, vec4 P, vec2 pDx, vec2 pDy);

/// textureProjGrad performs a texture lookup with projection and explicit gradients. The texture coordinates consumed from P, not including the last component of P, are divided by the last component of P. The resulting 3rd component of P in the shadow forms is used as Dref. After these values are computed, the texture lookup proceeds as in textureGrad, passing dPdx and dPdy as gradients.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureProjGrad.xhtml)
gvec4 textureProjGrad(gsampler2DRect sampler, vec3 P, vec2 pDx, vec2 pDy);

/// textureProjGrad performs a texture lookup with projection and explicit gradients. The texture coordinates consumed from P, not including the last component of P, are divided by the last component of P. The resulting 3rd component of P in the shadow forms is used as Dref. After these values are computed, the texture lookup proceeds as in textureGrad, passing dPdx and dPdy as gradients.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureProjGrad.xhtml)
gvec4 textureProjGrad(gsampler2DRect sampler, vec4 P, vec2 pDx, vec2 pDy);

/// textureProjGrad performs a texture lookup with projection and explicit gradients. The texture coordinates consumed from P, not including the last component of P, are divided by the last component of P. The resulting 3rd component of P in the shadow forms is used as Dref. After these values are computed, the texture lookup proceeds as in textureGrad, passing dPdx and dPdy as gradients.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureProjGrad.xhtml)
float textureProjGrad(sampler2DRectShadow sampler, vec4 P, vec2 pDx, vec2 pDy);
