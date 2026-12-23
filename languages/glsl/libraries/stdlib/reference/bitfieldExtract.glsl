/// bitfieldExtract extracts a subset of the bits of value and returns it in the least significant bits of the result. The range of bits extracted is [offset, offset + bits - 1].
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/bitfieldExtract.xhtml)
genIType bitfieldExtract(genIType value, int offset, int bits);

/// bitfieldExtract extracts a subset of the bits of value and returns it in the least significant bits of the result. The range of bits extracted is [offset, offset + bits - 1].
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/bitfieldExtract.xhtml)
genUType bitfieldExtract(genUType value, int offset, int bits);
