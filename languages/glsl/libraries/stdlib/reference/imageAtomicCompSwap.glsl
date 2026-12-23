/// imageAtomicCompSwap atomically compares the value of compare with that of the texel at coordinate P and sample (for multisampled forms) in the image bound to uint image. If the values are equal, data is stored into the texel, otherwise it is discarded. It returns the original value of the texel regardless of the result of the comparison operation.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/imageAtomicCompSwap.xhtml)
uint imageAtomicCompSwap(gimage1D image, int P, uint compare, uint data);

/// imageAtomicCompSwap atomically compares the value of compare with that of the texel at coordinate P and sample (for multisampled forms) in the image bound to uint image. If the values are equal, data is stored into the texel, otherwise it is discarded. It returns the original value of the texel regardless of the result of the comparison operation.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/imageAtomicCompSwap.xhtml)
uint imageAtomicCompSwap(gimage2D image, ivec2 P, uint compare, uint data);

/// imageAtomicCompSwap atomically compares the value of compare with that of the texel at coordinate P and sample (for multisampled forms) in the image bound to uint image. If the values are equal, data is stored into the texel, otherwise it is discarded. It returns the original value of the texel regardless of the result of the comparison operation.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/imageAtomicCompSwap.xhtml)
uint imageAtomicCompSwap(gimage3D image, ivec3 P, uint compare, uint data);

/// imageAtomicCompSwap atomically compares the value of compare with that of the texel at coordinate P and sample (for multisampled forms) in the image bound to uint image. If the values are equal, data is stored into the texel, otherwise it is discarded. It returns the original value of the texel regardless of the result of the comparison operation.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/imageAtomicCompSwap.xhtml)
uint imageAtomicCompSwap(gimage2DRect image, ivec2 P, uint compare, uint data);

/// imageAtomicCompSwap atomically compares the value of compare with that of the texel at coordinate P and sample (for multisampled forms) in the image bound to uint image. If the values are equal, data is stored into the texel, otherwise it is discarded. It returns the original value of the texel regardless of the result of the comparison operation.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/imageAtomicCompSwap.xhtml)
uint imageAtomicCompSwap(gimageCube image, ivec3 P, uint compare, uint data);

/// imageAtomicCompSwap atomically compares the value of compare with that of the texel at coordinate P and sample (for multisampled forms) in the image bound to uint image. If the values are equal, data is stored into the texel, otherwise it is discarded. It returns the original value of the texel regardless of the result of the comparison operation.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/imageAtomicCompSwap.xhtml)
uint imageAtomicCompSwap(gbufferImage image, int P, uint compare, uint data);

/// imageAtomicCompSwap atomically compares the value of compare with that of the texel at coordinate P and sample (for multisampled forms) in the image bound to uint image. If the values are equal, data is stored into the texel, otherwise it is discarded. It returns the original value of the texel regardless of the result of the comparison operation.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/imageAtomicCompSwap.xhtml)
uint imageAtomicCompSwap(gimage1DArray image, ivec2 P, uint compare, uint data);

/// imageAtomicCompSwap atomically compares the value of compare with that of the texel at coordinate P and sample (for multisampled forms) in the image bound to uint image. If the values are equal, data is stored into the texel, otherwise it is discarded. It returns the original value of the texel regardless of the result of the comparison operation.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/imageAtomicCompSwap.xhtml)
uint imageAtomicCompSwap(gimage2DArray image, ivec3 P, uint compare, uint data);

/// imageAtomicCompSwap atomically compares the value of compare with that of the texel at coordinate P and sample (for multisampled forms) in the image bound to uint image. If the values are equal, data is stored into the texel, otherwise it is discarded. It returns the original value of the texel regardless of the result of the comparison operation.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/imageAtomicCompSwap.xhtml)
uint imageAtomicCompSwap(gimageCubeArray image, ivec3 P, uint compare, uint data);

/// imageAtomicCompSwap atomically compares the value of compare with that of the texel at coordinate P and sample (for multisampled forms) in the image bound to uint image. If the values are equal, data is stored into the texel, otherwise it is discarded. It returns the original value of the texel regardless of the result of the comparison operation.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/imageAtomicCompSwap.xhtml)
uint imageAtomicCompSwap(gimage2DMS image, ivec2 P, int sample, uint compare, uint data);

/// imageAtomicCompSwap atomically compares the value of compare with that of the texel at coordinate P and sample (for multisampled forms) in the image bound to uint image. If the values are equal, data is stored into the texel, otherwise it is discarded. It returns the original value of the texel regardless of the result of the comparison operation.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/imageAtomicCompSwap.xhtml)
uint imageAtomicCompSwap(gimage2DMSArray image, ivec3 P, int sample, uint compare, uint data);

/// imageAtomicCompSwap atomically compares the value of compare with that of the texel at coordinate P and sample (for multisampled forms) in the image bound to uint image. If the values are equal, data is stored into the texel, otherwise it is discarded. It returns the original value of the texel regardless of the result of the comparison operation.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/imageAtomicCompSwap.xhtml)
int imageAtomicCompSwap(gimage1D image, int P, int compare, int data);

/// imageAtomicCompSwap atomically compares the value of compare with that of the texel at coordinate P and sample (for multisampled forms) in the image bound to uint image. If the values are equal, data is stored into the texel, otherwise it is discarded. It returns the original value of the texel regardless of the result of the comparison operation.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/imageAtomicCompSwap.xhtml)
int imageAtomicCompSwap(gimage2D image, ivec2 P, int compare, int data);

/// imageAtomicCompSwap atomically compares the value of compare with that of the texel at coordinate P and sample (for multisampled forms) in the image bound to uint image. If the values are equal, data is stored into the texel, otherwise it is discarded. It returns the original value of the texel regardless of the result of the comparison operation.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/imageAtomicCompSwap.xhtml)
int imageAtomicCompSwap(gimage3D image, ivec3 P, int compare, int data);

/// imageAtomicCompSwap atomically compares the value of compare with that of the texel at coordinate P and sample (for multisampled forms) in the image bound to uint image. If the values are equal, data is stored into the texel, otherwise it is discarded. It returns the original value of the texel regardless of the result of the comparison operation.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/imageAtomicCompSwap.xhtml)
int imageAtomicCompSwap(gimage2DRect image, ivec2 P, int compare, int data);

/// imageAtomicCompSwap atomically compares the value of compare with that of the texel at coordinate P and sample (for multisampled forms) in the image bound to uint image. If the values are equal, data is stored into the texel, otherwise it is discarded. It returns the original value of the texel regardless of the result of the comparison operation.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/imageAtomicCompSwap.xhtml)
int imageAtomicCompSwap(gimageCube image, ivec3 P, int compare, int data);

/// imageAtomicCompSwap atomically compares the value of compare with that of the texel at coordinate P and sample (for multisampled forms) in the image bound to uint image. If the values are equal, data is stored into the texel, otherwise it is discarded. It returns the original value of the texel regardless of the result of the comparison operation.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/imageAtomicCompSwap.xhtml)
int imageAtomicCompSwap(gbufferImage image, int P, int compare, int data);

/// imageAtomicCompSwap atomically compares the value of compare with that of the texel at coordinate P and sample (for multisampled forms) in the image bound to uint image. If the values are equal, data is stored into the texel, otherwise it is discarded. It returns the original value of the texel regardless of the result of the comparison operation.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/imageAtomicCompSwap.xhtml)
int imageAtomicCompSwap(gimage1DArray image, ivec2 P, int compare, int data);

/// imageAtomicCompSwap atomically compares the value of compare with that of the texel at coordinate P and sample (for multisampled forms) in the image bound to uint image. If the values are equal, data is stored into the texel, otherwise it is discarded. It returns the original value of the texel regardless of the result of the comparison operation.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/imageAtomicCompSwap.xhtml)
int imageAtomicCompSwap(gimage2DArray image, ivec3 P, int compare, int data);

/// imageAtomicCompSwap atomically compares the value of compare with that of the texel at coordinate P and sample (for multisampled forms) in the image bound to uint image. If the values are equal, data is stored into the texel, otherwise it is discarded. It returns the original value of the texel regardless of the result of the comparison operation.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/imageAtomicCompSwap.xhtml)
int imageAtomicCompSwap(gimageCubeArray image, ivec3 P, int compare, int data);

/// imageAtomicCompSwap atomically compares the value of compare with that of the texel at coordinate P and sample (for multisampled forms) in the image bound to uint image. If the values are equal, data is stored into the texel, otherwise it is discarded. It returns the original value of the texel regardless of the result of the comparison operation.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/imageAtomicCompSwap.xhtml)
int imageAtomicCompSwap(gimage2DMS image, ivec2 P, int sample, int compare, int data);

/// imageAtomicCompSwap atomically compares the value of compare with that of the texel at coordinate P and sample (for multisampled forms) in the image bound to uint image. If the values are equal, data is stored into the texel, otherwise it is discarded. It returns the original value of the texel regardless of the result of the comparison operation.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/imageAtomicCompSwap.xhtml)
int imageAtomicCompSwap(gimage2DMSArray image, ivec3 P, int sample, int compare, int data);
