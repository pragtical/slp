/// intBitsToFloat and uintBitsToFloat return the encoding passed in parameter x as a floating-point value. If the encoding of a NaN is passed in x, it will not signal and the resulting value will be undefined. If the encoding of a floating point infinity is passed in parameter x, the resulting floating-point value is the corresponding (positive or negative) floating point infinity.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/intBitsToFloat.xhtml)
genType intBitsToFloat(genIType x);

/// intBitsToFloat and uintBitsToFloat return the encoding passed in parameter x as a floating-point value. If the encoding of a NaN is passed in x, it will not signal and the resulting value will be undefined. If the encoding of a floating point infinity is passed in parameter x, the resulting floating-point value is the corresponding (positive or negative) floating point infinity.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/intBitsToFloat.xhtml)
genType uintBitsToFloat(genUType x);
