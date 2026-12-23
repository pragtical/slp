/// interpolateAtSample returns the value of the input varying interpolant sampled at the location of sample number sample. If multisample buffers are not available, the input varying will be evaluated at the center of the pixel. If sample sample does not exist, the position used to interpolate the input varying is undefined.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/interpolateAtSample.xhtml)
float interpolateAtSample(float interpolant, int sample);

/// interpolateAtSample returns the value of the input varying interpolant sampled at the location of sample number sample. If multisample buffers are not available, the input varying will be evaluated at the center of the pixel. If sample sample does not exist, the position used to interpolate the input varying is undefined.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/interpolateAtSample.xhtml)
vec2 interpolateAtSample(vec2 interpolant, int sample);

/// interpolateAtSample returns the value of the input varying interpolant sampled at the location of sample number sample. If multisample buffers are not available, the input varying will be evaluated at the center of the pixel. If sample sample does not exist, the position used to interpolate the input varying is undefined.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/interpolateAtSample.xhtml)
vec3 interpolateAtSample(vec3 interpolant, int sample);

/// interpolateAtSample returns the value of the input varying interpolant sampled at the location of sample number sample. If multisample buffers are not available, the input varying will be evaluated at the center of the pixel. If sample sample does not exist, the position used to interpolate the input varying is undefined.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/interpolateAtSample.xhtml)
vec4 interpolateAtSample(vec4 interpolant, int sample);
