/// imageLoad loads the texel at the coordinate P from the image unit image. For multi-sample loads, the sample number is given by sample. When image, P, sample identify a valid texel, the bits used to represent the selected texel in memory are converted to a vec4, ivec4, or uvec4 in the manner described in the OpenGL Specification and returned.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/imageLoad.xhtml)
gvec4 imageLoad(gimage1D image, int P);

/// imageLoad loads the texel at the coordinate P from the image unit image. For multi-sample loads, the sample number is given by sample. When image, P, sample identify a valid texel, the bits used to represent the selected texel in memory are converted to a vec4, ivec4, or uvec4 in the manner described in the OpenGL Specification and returned.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/imageLoad.xhtml)
gvec4 imageLoad(gimage2D image, ivec2 P);

/// imageLoad loads the texel at the coordinate P from the image unit image. For multi-sample loads, the sample number is given by sample. When image, P, sample identify a valid texel, the bits used to represent the selected texel in memory are converted to a vec4, ivec4, or uvec4 in the manner described in the OpenGL Specification and returned.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/imageLoad.xhtml)
gvec4 imageLoad(gimage3D image, ivec3 P);

/// imageLoad loads the texel at the coordinate P from the image unit image. For multi-sample loads, the sample number is given by sample. When image, P, sample identify a valid texel, the bits used to represent the selected texel in memory are converted to a vec4, ivec4, or uvec4 in the manner described in the OpenGL Specification and returned.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/imageLoad.xhtml)
gvec4 imageLoad(gimage2DRect image, ivec2 P);

/// imageLoad loads the texel at the coordinate P from the image unit image. For multi-sample loads, the sample number is given by sample. When image, P, sample identify a valid texel, the bits used to represent the selected texel in memory are converted to a vec4, ivec4, or uvec4 in the manner described in the OpenGL Specification and returned.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/imageLoad.xhtml)
gvec4 imageLoad(gimageCube image, ivec3 P);

/// imageLoad loads the texel at the coordinate P from the image unit image. For multi-sample loads, the sample number is given by sample. When image, P, sample identify a valid texel, the bits used to represent the selected texel in memory are converted to a vec4, ivec4, or uvec4 in the manner described in the OpenGL Specification and returned.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/imageLoad.xhtml)
gvec4 imageLoad(gimageBuffer image, int P);

/// imageLoad loads the texel at the coordinate P from the image unit image. For multi-sample loads, the sample number is given by sample. When image, P, sample identify a valid texel, the bits used to represent the selected texel in memory are converted to a vec4, ivec4, or uvec4 in the manner described in the OpenGL Specification and returned.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/imageLoad.xhtml)
gvec4 imageLoad(gimage1DArray image, ivec2 P);

/// imageLoad loads the texel at the coordinate P from the image unit image. For multi-sample loads, the sample number is given by sample. When image, P, sample identify a valid texel, the bits used to represent the selected texel in memory are converted to a vec4, ivec4, or uvec4 in the manner described in the OpenGL Specification and returned.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/imageLoad.xhtml)
gvec4 imageLoad(gimage2DArray image, ivec3 P);

/// imageLoad loads the texel at the coordinate P from the image unit image. For multi-sample loads, the sample number is given by sample. When image, P, sample identify a valid texel, the bits used to represent the selected texel in memory are converted to a vec4, ivec4, or uvec4 in the manner described in the OpenGL Specification and returned.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/imageLoad.xhtml)
gvec4 imageLoad(gimageCubeArray image, ivec3 P);

/// imageLoad loads the texel at the coordinate P from the image unit image. For multi-sample loads, the sample number is given by sample. When image, P, sample identify a valid texel, the bits used to represent the selected texel in memory are converted to a vec4, ivec4, or uvec4 in the manner described in the OpenGL Specification and returned.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/imageLoad.xhtml)
gvec4 imageLoad(gimage2DMS image, ivec2 P, int sample);

/// imageLoad loads the texel at the coordinate P from the image unit image. For multi-sample loads, the sample number is given by sample. When image, P, sample identify a valid texel, the bits used to represent the selected texel in memory are converted to a vec4, ivec4, or uvec4 in the manner described in the OpenGL Specification and returned.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/imageLoad.xhtml)
gvec4 imageLoad(gimage2DMSArray image, ivec3 P, int sample);
