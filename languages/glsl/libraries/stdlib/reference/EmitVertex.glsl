/// Available only in the Geometry Shader, EmitVertex emits the current values of output variables to the current output primitive on the first (and possibly only) primitive stream. It is equivalent to calling EmitStreamVertex with stream set to 0.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/EmitVertex.xhtml)
void EmitVertex(void);
