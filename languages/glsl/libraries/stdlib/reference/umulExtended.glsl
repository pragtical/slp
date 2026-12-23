/// umulExtended and imulExtended perform multiplication of the two 32-bit integer quantities x and y, producing a 64-bit integer result. The 32 least significant bits of this product are returned in lsb and the 32 most significant bits are returned in msb. umulExtended and imulExtended perform unsigned and signed multiplication, respectively.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/umulExtended.xhtml)
void umulExtended(genUType x, genUType y, out genUType msb, out genUType lsb);

/// umulExtended and imulExtended perform multiplication of the two 32-bit integer quantities x and y, producing a 64-bit integer result. The 32 least significant bits of this product are returned in lsb and the 32 most significant bits are returned in msb. umulExtended and imulExtended perform unsigned and signed multiplication, respectively.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/umulExtended.xhtml)
void imulExtended(genIType x, genIType y, out genIType msb, out genIType lsb);
