/// packHalf2x16 returns an unsigned integer obtained by converting the components of a two-component floating-point vector to the 16-bit floating-point representation found in the OpenGL Specification, and then packing these two 16-bit integers into a 32-bit unsigned integer. The first vector component specifies the 16 least-significant bits of the result; the second component specifies the 16 most-significant bits.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/packHalf2x16.xhtml)
uint packHalf2x16(vec2 v);
