/// bitfieldReverse returns the reversal of the bits of value. The bit numbered n will be taken from bit (bits - 1) - n of value, where bits is the total number of bits used to represent value.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/bitfieldReverse.xhtml)
genIType bitfieldReverse(genIType value);

/// bitfieldReverse returns the reversal of the bits of value. The bit numbered n will be taken from bit (bits - 1) - n of value, where bits is the total number of bits used to represent value.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/bitfieldReverse.xhtml)
genUType bitfieldReverse(genUType value);
