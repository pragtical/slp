/// For a given incident vector I, surface normal N and ratio of indices of refraction, eta, refract returns the refraction vector, R.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/refract.xhtml)
genType refract(genType I, genType N, float eta);

/// For a given incident vector I, surface normal N and ratio of indices of refraction, eta, refract returns the refraction vector, R.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/refract.xhtml)
genDType refract(genDType I, genDType N, float eta);
