/// texelFetch performs a lookup of a single texel from texture coordinate P in the texture bound to sampler. The array layer is specified in the last component of P for array forms. The lod parameter (if present) specifies the level-of-detail from which the texel will be fetched. The sample specifies which sample within the texel will be returned when reading from a multi-sample texure.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/texelFetch.xhtml)
gvec4 texelFetch(gsampler1D sampler, int P, int lod);

/// texelFetch performs a lookup of a single texel from texture coordinate P in the texture bound to sampler. The array layer is specified in the last component of P for array forms. The lod parameter (if present) specifies the level-of-detail from which the texel will be fetched. The sample specifies which sample within the texel will be returned when reading from a multi-sample texure.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/texelFetch.xhtml)
gvec4 texelFetch(gsampler2D sampler, ivec2 P, int lod);

/// texelFetch performs a lookup of a single texel from texture coordinate P in the texture bound to sampler. The array layer is specified in the last component of P for array forms. The lod parameter (if present) specifies the level-of-detail from which the texel will be fetched. The sample specifies which sample within the texel will be returned when reading from a multi-sample texure.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/texelFetch.xhtml)
gvec4 texelFetch(gsampler3D sampler, ivec3 P, int lod);

/// texelFetch performs a lookup of a single texel from texture coordinate P in the texture bound to sampler. The array layer is specified in the last component of P for array forms. The lod parameter (if present) specifies the level-of-detail from which the texel will be fetched. The sample specifies which sample within the texel will be returned when reading from a multi-sample texure.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/texelFetch.xhtml)
gvec4 texelFetch(gsampler2DRect sampler, ivec2 P);

/// texelFetch performs a lookup of a single texel from texture coordinate P in the texture bound to sampler. The array layer is specified in the last component of P for array forms. The lod parameter (if present) specifies the level-of-detail from which the texel will be fetched. The sample specifies which sample within the texel will be returned when reading from a multi-sample texure.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/texelFetch.xhtml)
gvec4 texelFetch(gsampler1DArray sampler, ivec2 P, int lod);

/// texelFetch performs a lookup of a single texel from texture coordinate P in the texture bound to sampler. The array layer is specified in the last component of P for array forms. The lod parameter (if present) specifies the level-of-detail from which the texel will be fetched. The sample specifies which sample within the texel will be returned when reading from a multi-sample texure.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/texelFetch.xhtml)
gvec4 texelFetch(gsampler2DArray sampler, ivec3 P, int lod);

/// texelFetch performs a lookup of a single texel from texture coordinate P in the texture bound to sampler. The array layer is specified in the last component of P for array forms. The lod parameter (if present) specifies the level-of-detail from which the texel will be fetched. The sample specifies which sample within the texel will be returned when reading from a multi-sample texure.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/texelFetch.xhtml)
gvec4 texelFetch(gsamplerBuffer sampler, int P);

/// texelFetch performs a lookup of a single texel from texture coordinate P in the texture bound to sampler. The array layer is specified in the last component of P for array forms. The lod parameter (if present) specifies the level-of-detail from which the texel will be fetched. The sample specifies which sample within the texel will be returned when reading from a multi-sample texure.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/texelFetch.xhtml)
gvec4 texelFetch(gsampler2DMS sampler, ivec2 P, int sample);

/// texelFetch performs a lookup of a single texel from texture coordinate P in the texture bound to sampler. The array layer is specified in the last component of P for array forms. The lod parameter (if present) specifies the level-of-detail from which the texel will be fetched. The sample specifies which sample within the texel will be returned when reading from a multi-sample texure.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/texelFetch.xhtml)
gvec4 texelFetch(gsampler2DMSArray sampler, ivec3 P, int sample);
