/// faceforward orients a vector to point away from a surface as defined by its normal. If dot(Nref, I) < 0 faceforward returns N, otherwise it returns -N.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/faceforward.xhtml)
genType faceforward(genType N, genType I, genType Nref);

/// faceforward orients a vector to point away from a surface as defined by its normal. If dot(Nref, I) < 0 faceforward returns N, otherwise it returns -N.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/faceforward.xhtml)
genDType faceforward(genDType N, genDType I, genDType Nref);
