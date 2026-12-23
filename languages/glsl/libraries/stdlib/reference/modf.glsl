/// modf separates a floating point value x into its integer and fractional parts. The fractional part of the number is returned from the function and the integer part (as a floating point quantity) is returned in the output parameter i.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/modf.xhtml)
genType modf(genType x, out genType i);

/// modf separates a floating point value x into its integer and fractional parts. The fractional part of the number is returned from the function and the integer part (as a floating point quantity) is returned in the output parameter i.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/modf.xhtml)
genDType modf(genDType x, out genDType i);
