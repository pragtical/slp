/// interpolateAtOffset returns the value of the input varying interpolant sampled at an offset from the center of the pixel specified by offset. The two floating-point components of offset give the offset in pixels in the x and y directions from the center of the pixel, respectively. An offset of (0, 0) identifies the center of the pixel. The range and granularity of offsets supported by this function is implementation-dependent.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/interpolateAtOffset.xhtml)
float interpolateAtOffset(float interpolant, vec2 offset);

/// interpolateAtOffset returns the value of the input varying interpolant sampled at an offset from the center of the pixel specified by offset. The two floating-point components of offset give the offset in pixels in the x and y directions from the center of the pixel, respectively. An offset of (0, 0) identifies the center of the pixel. The range and granularity of offsets supported by this function is implementation-dependent.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/interpolateAtOffset.xhtml)
vec2 interpolateAtOffset(vec2 interpolant, vec2 offset);

/// interpolateAtOffset returns the value of the input varying interpolant sampled at an offset from the center of the pixel specified by offset. The two floating-point components of offset give the offset in pixels in the x and y directions from the center of the pixel, respectively. An offset of (0, 0) identifies the center of the pixel. The range and granularity of offsets supported by this function is implementation-dependent.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/interpolateAtOffset.xhtml)
vec3 interpolateAtOffset(vec3 interpolant, vec2 offset);

/// interpolateAtOffset returns the value of the input varying interpolant sampled at an offset from the center of the pixel specified by offset. The two floating-point components of offset give the offset in pixels in the x and y directions from the center of the pixel, respectively. An offset of (0, 0) identifies the center of the pixel. The range and granularity of offsets supported by this function is implementation-dependent.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/interpolateAtOffset.xhtml)
vec4 interpolateAtOffset(vec4 interpolant, vec2 offset);
