/// Available only in the Geometry Shader, EndPrimitive completes the current output primitive on the first (and possibly only) vertex stream and starts a new one.No vertex is emitted. Calling EndPrimitive is equivalent to calling EmitStreamVertex with stream set to 0.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/EndPrimitive.xhtml)
void EndPrimitive(void);
