/// round returns a value equal to the nearest integer to x. The fraction 0.5 will round in a direction chosen by the implementation, presumably the direction that is fastest. This includes the possibility that round(x) returns the same value as roundEven(x) for all values of x.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/round.xhtml)
genType round(genType x);

/// round returns a value equal to the nearest integer to x. The fraction 0.5 will round in a direction chosen by the implementation, presumably the direction that is fastest. This includes the possibility that round(x) returns the same value as roundEven(x) for all values of x.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/round.xhtml)
genDType round(genDType x);
