/// mix performs a linear interpolation between x and y using a to weight between them. The return value is computed as x \times (1 - a) + y \times a.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/mix.xhtml)
genType mix(genType x, genType y, genType a);

/// mix performs a linear interpolation between x and y using a to weight between them. The return value is computed as x \times (1 - a) + y \times a.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/mix.xhtml)
genType mix(genType x, genType y, float a);

/// mix performs a linear interpolation between x and y using a to weight between them. The return value is computed as x \times (1 - a) + y \times a.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/mix.xhtml)
genDType mix(genDType x, genDType y, genDType a);

/// mix performs a linear interpolation between x and y using a to weight between them. The return value is computed as x \times (1 - a) + y \times a.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/mix.xhtml)
genDType mix(genDType x, genDType y, double a);

/// mix performs a linear interpolation between x and y using a to weight between them. The return value is computed as x \times (1 - a) + y \times a.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/mix.xhtml)
genType mix(genType x, genType y, genBType a);

/// mix performs a linear interpolation between x and y using a to weight between them. The return value is computed as x \times (1 - a) + y \times a.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/mix.xhtml)
genDType mix(genDType x, genDType y, genBType a);

/// mix performs a linear interpolation between x and y using a to weight between them. The return value is computed as x \times (1 - a) + y \times a.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/mix.xhtml)
genIType mix(genIType x, genIType y, genBType a);

/// mix performs a linear interpolation between x and y using a to weight between them. The return value is computed as x \times (1 - a) + y \times a.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/mix.xhtml)
genUType mix(genUType x, genUType y, genBType a);

/// mix performs a linear interpolation between x and y using a to weight between them. The return value is computed as x \times (1 - a) + y \times a.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/mix.xhtml)
genBType mix(genBType x, genBType y, genBType a);
