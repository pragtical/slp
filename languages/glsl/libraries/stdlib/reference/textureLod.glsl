/// textureLod performs a texture lookup at coordinate P from the texture bound to sampler with an explicit level-of-detail as specified in lod. lod specifies &lambda;base and sets the partial derivatives as follows:
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureLod.xhtml)
gvec4 textureLod(gsampler1D sampler, float P, float lod);

/// textureLod performs a texture lookup at coordinate P from the texture bound to sampler with an explicit level-of-detail as specified in lod. lod specifies &lambda;base and sets the partial derivatives as follows:
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureLod.xhtml)
gvec4 textureLod(gsampler2D sampler, vec2 P, float lod);

/// textureLod performs a texture lookup at coordinate P from the texture bound to sampler with an explicit level-of-detail as specified in lod. lod specifies &lambda;base and sets the partial derivatives as follows:
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureLod.xhtml)
gvec4 textureLod(gsampler3D sampler, vec3 P, float lod);

/// textureLod performs a texture lookup at coordinate P from the texture bound to sampler with an explicit level-of-detail as specified in lod. lod specifies &lambda;base and sets the partial derivatives as follows:
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureLod.xhtml)
gvec4 textureLod(gsamplerCube sampler, vec3 P, float lod);

/// textureLod performs a texture lookup at coordinate P from the texture bound to sampler with an explicit level-of-detail as specified in lod. lod specifies &lambda;base and sets the partial derivatives as follows:
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureLod.xhtml)
float textureLod(sampler1DShadow sampler, vec3 P, float lod);

/// textureLod performs a texture lookup at coordinate P from the texture bound to sampler with an explicit level-of-detail as specified in lod. lod specifies &lambda;base and sets the partial derivatives as follows:
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureLod.xhtml)
float textureLod(sampler2DShadow sampler, vec3 P, float lod);

/// textureLod performs a texture lookup at coordinate P from the texture bound to sampler with an explicit level-of-detail as specified in lod. lod specifies &lambda;base and sets the partial derivatives as follows:
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureLod.xhtml)
gvec4 textureLod(gsampler1DArray sampler, vec2 P, float lod);

/// textureLod performs a texture lookup at coordinate P from the texture bound to sampler with an explicit level-of-detail as specified in lod. lod specifies &lambda;base and sets the partial derivatives as follows:
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureLod.xhtml)
gvec4 textureLod(gsampler2DArray sampler, vec3 P, float lod);

/// textureLod performs a texture lookup at coordinate P from the texture bound to sampler with an explicit level-of-detail as specified in lod. lod specifies &lambda;base and sets the partial derivatives as follows:
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureLod.xhtml)
float textureLod(sampler1DArrayShadow sampler, vec3 P, float lod);

/// textureLod performs a texture lookup at coordinate P from the texture bound to sampler with an explicit level-of-detail as specified in lod. lod specifies &lambda;base and sets the partial derivatives as follows:
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureLod.xhtml)
gvec4 textureLod(gsamplerCubeArray sampler, vec4 P, float lod);
