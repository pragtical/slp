/// imageStore stores data into the texel at the coordinate P from the image specified by image. For multi-sample stores, the sample number is given by sample. When image, P, and sample identify a valid texel, the bits used to represent data are converted to the format of the image unit in the manner described in of the OpenGL Specification and stored to the specified texel.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/imageStore.xhtml)
void imageStore(gimage1D image, int P, gvec4 data);

/// imageStore stores data into the texel at the coordinate P from the image specified by image. For multi-sample stores, the sample number is given by sample. When image, P, and sample identify a valid texel, the bits used to represent data are converted to the format of the image unit in the manner described in of the OpenGL Specification and stored to the specified texel.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/imageStore.xhtml)
void imageStore(gimage2D image, ivec2 P, gvec4 data);

/// imageStore stores data into the texel at the coordinate P from the image specified by image. For multi-sample stores, the sample number is given by sample. When image, P, and sample identify a valid texel, the bits used to represent data are converted to the format of the image unit in the manner described in of the OpenGL Specification and stored to the specified texel.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/imageStore.xhtml)
void imageStore(gimage3D image, ivec3 P, gvec4 data);

/// imageStore stores data into the texel at the coordinate P from the image specified by image. For multi-sample stores, the sample number is given by sample. When image, P, and sample identify a valid texel, the bits used to represent data are converted to the format of the image unit in the manner described in of the OpenGL Specification and stored to the specified texel.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/imageStore.xhtml)
void imageStore(gimage2DRect image, ivec2 P, gvec4 data);

/// imageStore stores data into the texel at the coordinate P from the image specified by image. For multi-sample stores, the sample number is given by sample. When image, P, and sample identify a valid texel, the bits used to represent data are converted to the format of the image unit in the manner described in of the OpenGL Specification and stored to the specified texel.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/imageStore.xhtml)
void imageStore(gimageCube image, ivec3 P, gvec4 data);

/// imageStore stores data into the texel at the coordinate P from the image specified by image. For multi-sample stores, the sample number is given by sample. When image, P, and sample identify a valid texel, the bits used to represent data are converted to the format of the image unit in the manner described in of the OpenGL Specification and stored to the specified texel.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/imageStore.xhtml)
void imageStore(gbufferImage image, int P, gvec4 data);

/// imageStore stores data into the texel at the coordinate P from the image specified by image. For multi-sample stores, the sample number is given by sample. When image, P, and sample identify a valid texel, the bits used to represent data are converted to the format of the image unit in the manner described in of the OpenGL Specification and stored to the specified texel.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/imageStore.xhtml)
void imageStore(gimage1DArray image, ivec2 P, gvec4 data);

/// imageStore stores data into the texel at the coordinate P from the image specified by image. For multi-sample stores, the sample number is given by sample. When image, P, and sample identify a valid texel, the bits used to represent data are converted to the format of the image unit in the manner described in of the OpenGL Specification and stored to the specified texel.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/imageStore.xhtml)
void imageStore(gimage2DArray image, ivec3 P, gvec4 data);

/// imageStore stores data into the texel at the coordinate P from the image specified by image. For multi-sample stores, the sample number is given by sample. When image, P, and sample identify a valid texel, the bits used to represent data are converted to the format of the image unit in the manner described in of the OpenGL Specification and stored to the specified texel.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/imageStore.xhtml)
void imageStore(gimageCubeArray image, ivec3 P, gvec4 data);

/// imageStore stores data into the texel at the coordinate P from the image specified by image. For multi-sample stores, the sample number is given by sample. When image, P, and sample identify a valid texel, the bits used to represent data are converted to the format of the image unit in the manner described in of the OpenGL Specification and stored to the specified texel.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/imageStore.xhtml)
void imageStore(gimage2DMS image, ivec2 P, int sample, gvec4 data);

/// imageStore stores data into the texel at the coordinate P from the image specified by image. For multi-sample stores, the sample number is given by sample. When image, P, and sample identify a valid texel, the bits used to represent data are converted to the format of the image unit in the manner described in of the OpenGL Specification and stored to the specified texel.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/imageStore.xhtml)
void imageStore(gimage2DMSArray image, ivec3 P, int sample, gvec4 data);
