/// uaddCarry adds two 32-bit unsigned integer variables (scalars or vectors) and generates a 32-bit unsigned integer result, along with a carry output. The result is the sum of x and y modulo 232. The value carry is set to 0 if the sum is less than 232 and to 1 otherwise.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/uaddCarry.xhtml)
genUType uaddCarry(genUType x, genUType y, out genUType carry);
