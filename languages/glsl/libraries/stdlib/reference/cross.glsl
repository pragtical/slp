/// cross returns the cross product of two vectors, x and y, i.e. \begin{pmatrix} { x[1] \times y[2] - y[1] \times x[2] } \\ { x[2] \times y[0] - y[2] \times x[0] } \\ { x[0] \times y[1] - y[0] \times x[1] } \end{pmatrix}.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/cross.xhtml)
vec3 cross(vec3 x, vec3 y);

/// cross returns the cross product of two vectors, x and y, i.e. \begin{pmatrix} { x[1] \times y[2] - y[1] \times x[2] } \\ { x[2] \times y[0] - y[2] \times x[0] } \\ { x[0] \times y[1] - y[0] \times x[1] } \end{pmatrix}.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/cross.xhtml)
dvec3 cross(dvec3 x, dvec3 y);
