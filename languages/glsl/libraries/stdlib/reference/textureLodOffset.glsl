/// textureLodOffset performs a texture lookup at coordinate P from the texture bound to sampler with an explicit level-of-detail as specified in lod. Behavior is the same as in textureLod except that before sampling, offset is added to P.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureLodOffset.xhtml)
gvec4 textureLodOffset(gsampler1D sampler, float P, float lod, int offset);

/// textureLodOffset performs a texture lookup at coordinate P from the texture bound to sampler with an explicit level-of-detail as specified in lod. Behavior is the same as in textureLod except that before sampling, offset is added to P.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureLodOffset.xhtml)
gvec4 textureLodOffset(gsampler2D sampler, vec2 P, float lod, ivec2 offset);

/// textureLodOffset performs a texture lookup at coordinate P from the texture bound to sampler with an explicit level-of-detail as specified in lod. Behavior is the same as in textureLod except that before sampling, offset is added to P.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureLodOffset.xhtml)
gvec4 textureLodOffset(gsampler3D sampler, vec3 P, float lod, ivec3 offset);

/// textureLodOffset performs a texture lookup at coordinate P from the texture bound to sampler with an explicit level-of-detail as specified in lod. Behavior is the same as in textureLod except that before sampling, offset is added to P.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureLodOffset.xhtml)
float textureLodOffset(sampler1DShadow sampler, vec3 P, float lod, int offset);

/// textureLodOffset performs a texture lookup at coordinate P from the texture bound to sampler with an explicit level-of-detail as specified in lod. Behavior is the same as in textureLod except that before sampling, offset is added to P.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureLodOffset.xhtml)
float textureLodOffset(sampler2DShadow sampler, vec3 P, float lod, ivec2 offset);

/// textureLodOffset performs a texture lookup at coordinate P from the texture bound to sampler with an explicit level-of-detail as specified in lod. Behavior is the same as in textureLod except that before sampling, offset is added to P.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureLodOffset.xhtml)
gvec4 textureLodOffset(gsampler1DArray sampler, vec2 P, float lod, int offset);

/// textureLodOffset performs a texture lookup at coordinate P from the texture bound to sampler with an explicit level-of-detail as specified in lod. Behavior is the same as in textureLod except that before sampling, offset is added to P.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureLodOffset.xhtml)
gvec4 textureLodOffset(gsampler2DArray sampler, vec3 P, float lod, ivec2 offset);

/// textureLodOffset performs a texture lookup at coordinate P from the texture bound to sampler with an explicit level-of-detail as specified in lod. Behavior is the same as in textureLod except that before sampling, offset is added to P.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureLodOffset.xhtml)
float textureLodOffset(sampler1DArrayShadow sampler, vec3 P, float lod, int offset);
