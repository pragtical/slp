/// frexp extracts x into a floating-point significand in the range [0.5, 1.0) and in integral exponent of two, such that:
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/frexp.xhtml)
genType frexp(genType x, out genIType exp);

/// frexp extracts x into a floating-point significand in the range [0.5, 1.0) and in integral exponent of two, such that:
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/frexp.xhtml)
genDType frexp(genDType x, out genIType exp);
