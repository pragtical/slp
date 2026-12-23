/// For a given incident vector I and surface normal N reflect returns the reflection direction calculated as I - 2.0 * dot(N, I) * N.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/reflect.xhtml)
genType reflect(genType I, genType N);

/// For a given incident vector I and surface normal N reflect returns the reflection direction calculated as I - 2.0 * dot(N, I) * N.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/reflect.xhtml)
genDType reflect(genDType I, genDType N);
