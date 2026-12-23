/// fma performs, where possible, a fused multiply-add operation, returning a * b + c. In use cases where the return value is eventually consumed by a variable declared as precise: fma() is considered a single operation, whereas the expression a * b + c consumed by a variable declared as precise is considered two operations.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/fma.xhtml)
genType fma(genType a, genType b, genType c);

/// fma performs, where possible, a fused multiply-add operation, returning a * b + c. In use cases where the return value is eventually consumed by a variable declared as precise: fma() is considered a single operation, whereas the expression a * b + c consumed by a variable declared as precise is considered two operations.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/fma.xhtml)
genDType fma(genDType a, genDType b, genDType c);
