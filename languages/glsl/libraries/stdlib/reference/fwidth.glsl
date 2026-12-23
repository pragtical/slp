/// Available only in the fragment shader, these functions return the sum of the absolute derivatives in x and y using local differencing for the input argument p. fwidth is equivalent to abs(dFdx(p)) + abs(dFdy(p)) . fwidthCoarse is equivalent to abs(dFdxCoarse(p)) + abs(dFdyCoarse(p)) . fwidthFine is equivalent to abs(dFdxFine(p)) + abs(dFdyFine(p)) .
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/fwidth.xhtml)
genType fwidth(genType p);

/// Available only in the fragment shader, these functions return the sum of the absolute derivatives in x and y using local differencing for the input argument p. fwidth is equivalent to abs(dFdx(p)) + abs(dFdy(p)) . fwidthCoarse is equivalent to abs(dFdxCoarse(p)) + abs(dFdyCoarse(p)) . fwidthFine is equivalent to abs(dFdxFine(p)) + abs(dFdyFine(p)) .
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/fwidth.xhtml)
genType fwidthCoarse(genType p);

/// Available only in the fragment shader, these functions return the sum of the absolute derivatives in x and y using local differencing for the input argument p. fwidth is equivalent to abs(dFdx(p)) + abs(dFdy(p)) . fwidthCoarse is equivalent to abs(dFdxCoarse(p)) + abs(dFdyCoarse(p)) . fwidthFine is equivalent to abs(dFdxFine(p)) + abs(dFdyFine(p)) .
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/fwidth.xhtml)
genType fwidthFine(genType p);
