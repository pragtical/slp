/// Available only in the Geometry Shader, EndStreamPrimitive completes the current output primitive on stream stream and starts a new one. The argument to stream must be a constant integral expression. No vertex is emitted.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/EndStreamPrimitive.xhtml)
void EndStreamPrimitive(int stream);
