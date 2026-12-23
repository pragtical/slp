/// Available only in the Geometry Shader, EmitStreamVertex emits the current values of output variables to the current output primitive on stream stream. The argument stream must be a constant integral expression. On return from this call, the value of all output variables for all streams are undefined.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/EmitStreamVertex.xhtml)
void EmitStreamVertex(int stream);
