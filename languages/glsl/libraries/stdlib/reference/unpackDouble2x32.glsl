/// unpackDouble2x32 returns a two-component unsigned integer vector representation of d. The bit-level representation of d is preserved. The first component of the returned vector contains the 32 least significant bits of the double; the second component consists the 32 most significant bits.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/unpackDouble2x32.xhtml)
uvec2 unpackDouble2x32(double d);
