/// usubBorrow subtracts two 32-bit unsigned integer variables (scalars or vectors) and generates a 32-bit unsigned integer result, along with a borrow output. The result is the difference of x and y if non-negative, or 232 plus that difference otherwise. The value borrow is set to 0 if x &ge; y and to 1 otherwise.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/usubBorrow.xhtml)
genUType usubBorrow(genUType x, genUType y, out genUType borrow);
