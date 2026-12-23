/// atomicOr performs an atomic logical OR with data to the contents of mem and returns the original contents of mem from before the logical operation occurred. The contents of the memory being updated by the atomic operation are guaranteed not to be modified by any other assignment or atomic memory function in any shader invocation between the time the original value is read and the time the new value is written.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/atomicOr.xhtml)
int atomicOr(inout int mem, int data);

/// atomicOr performs an atomic logical OR with data to the contents of mem and returns the original contents of mem from before the logical operation occurred. The contents of the memory being updated by the atomic operation are guaranteed not to be modified by any other assignment or atomic memory function in any shader invocation between the time the original value is read and the time the new value is written.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/atomicOr.xhtml)
uint atomicOr(inout uint mem, uint data);
