/// textureSize returns the dimensions of level lod (if present) of the texture bound to sampler. The components in the return value are filled in, in order, with the width, height and depth of the texture. For the array forms, the last component of the return value is the number of layers in the texture array.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureSize.xhtml)
int textureSize(gsampler1D sampler, int lod);

/// textureSize returns the dimensions of level lod (if present) of the texture bound to sampler. The components in the return value are filled in, in order, with the width, height and depth of the texture. For the array forms, the last component of the return value is the number of layers in the texture array.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureSize.xhtml)
ivec2 textureSize(gsampler2D sampler, int lod);

/// textureSize returns the dimensions of level lod (if present) of the texture bound to sampler. The components in the return value are filled in, in order, with the width, height and depth of the texture. For the array forms, the last component of the return value is the number of layers in the texture array.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureSize.xhtml)
ivec3 textureSize(gsampler3D sampler, int lod);

/// textureSize returns the dimensions of level lod (if present) of the texture bound to sampler. The components in the return value are filled in, in order, with the width, height and depth of the texture. For the array forms, the last component of the return value is the number of layers in the texture array.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureSize.xhtml)
ivec2 textureSize(gsamplerCube sampler, int lod);

/// textureSize returns the dimensions of level lod (if present) of the texture bound to sampler. The components in the return value are filled in, in order, with the width, height and depth of the texture. For the array forms, the last component of the return value is the number of layers in the texture array.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureSize.xhtml)
int textureSize(sampler1DShadow sampler, int lod);

/// textureSize returns the dimensions of level lod (if present) of the texture bound to sampler. The components in the return value are filled in, in order, with the width, height and depth of the texture. For the array forms, the last component of the return value is the number of layers in the texture array.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureSize.xhtml)
ivec2 textureSize(sampler2DShadow sampler, int lod);

/// textureSize returns the dimensions of level lod (if present) of the texture bound to sampler. The components in the return value are filled in, in order, with the width, height and depth of the texture. For the array forms, the last component of the return value is the number of layers in the texture array.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureSize.xhtml)
ivec2 textureSize(samplerCubeShadow sampler, int lod);

/// textureSize returns the dimensions of level lod (if present) of the texture bound to sampler. The components in the return value are filled in, in order, with the width, height and depth of the texture. For the array forms, the last component of the return value is the number of layers in the texture array.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureSize.xhtml)
ivec3 textureSize(samplerCubeArray sampler, int lod);

/// textureSize returns the dimensions of level lod (if present) of the texture bound to sampler. The components in the return value are filled in, in order, with the width, height and depth of the texture. For the array forms, the last component of the return value is the number of layers in the texture array.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureSize.xhtml)
ivec3 textureSize(samplerCubeArrayShadow sampler, int lod);

/// textureSize returns the dimensions of level lod (if present) of the texture bound to sampler. The components in the return value are filled in, in order, with the width, height and depth of the texture. For the array forms, the last component of the return value is the number of layers in the texture array.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureSize.xhtml)
ivec2 textureSize(gsampler2DRect sampler);

/// textureSize returns the dimensions of level lod (if present) of the texture bound to sampler. The components in the return value are filled in, in order, with the width, height and depth of the texture. For the array forms, the last component of the return value is the number of layers in the texture array.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureSize.xhtml)
ivec2 textureSize(sampler2DRectShadow sampler);

/// textureSize returns the dimensions of level lod (if present) of the texture bound to sampler. The components in the return value are filled in, in order, with the width, height and depth of the texture. For the array forms, the last component of the return value is the number of layers in the texture array.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureSize.xhtml)
ivec2 textureSize(gsampler1DArray sampler, int lod);

/// textureSize returns the dimensions of level lod (if present) of the texture bound to sampler. The components in the return value are filled in, in order, with the width, height and depth of the texture. For the array forms, the last component of the return value is the number of layers in the texture array.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureSize.xhtml)
ivec3 textureSize(gsampler2DArray sampler, int lod);

/// textureSize returns the dimensions of level lod (if present) of the texture bound to sampler. The components in the return value are filled in, in order, with the width, height and depth of the texture. For the array forms, the last component of the return value is the number of layers in the texture array.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureSize.xhtml)
ivec2 textureSize(sampler1DArrayShadow sampler, int lod);

/// textureSize returns the dimensions of level lod (if present) of the texture bound to sampler. The components in the return value are filled in, in order, with the width, height and depth of the texture. For the array forms, the last component of the return value is the number of layers in the texture array.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureSize.xhtml)
ivec3 textureSize(sampler2DArrayShadow sampler, int lod);

/// textureSize returns the dimensions of level lod (if present) of the texture bound to sampler. The components in the return value are filled in, in order, with the width, height and depth of the texture. For the array forms, the last component of the return value is the number of layers in the texture array.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureSize.xhtml)
int textureSize(gsamplerBuffer sampler);

/// textureSize returns the dimensions of level lod (if present) of the texture bound to sampler. The components in the return value are filled in, in order, with the width, height and depth of the texture. For the array forms, the last component of the return value is the number of layers in the texture array.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureSize.xhtml)
ivec2 textureSize(gsampler2DMS sampler);

/// textureSize returns the dimensions of level lod (if present) of the texture bound to sampler. The components in the return value are filled in, in order, with the width, height and depth of the texture. For the array forms, the last component of the return value is the number of layers in the texture array.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/textureSize.xhtml)
ivec3 textureSize(gsampler2DMSArray sampler);
