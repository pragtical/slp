/// matrixCompMult performs a component-wise multiplication of two matrices, yielding a result matrix where each component, result[i][j] is computed as the scalar product of x[i][j] and y[i][j].
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/matrixCompMult.xhtml)
mat matrixCompMult(mat x, mat y);

/// matrixCompMult performs a component-wise multiplication of two matrices, yielding a result matrix where each component, result[i][j] is computed as the scalar product of x[i][j] and y[i][j].
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/matrixCompMult.xhtml)
dmat matrixCompMult(dmat x, dmat y);
