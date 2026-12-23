/// atomicXor performs an atomic logical exclusive OR with data to the contents of mem and returns the original contents of mem from before the logical operation occurred. The contents of the memory being updated by the atomic operation are guaranteed not to be modified by any other assignment or atomic memory function in any shader invocation between the time the original value is read and the time the new value is written.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/atomicXor.xhtml)
int atomicXor(inout int mem, int data);

/// atomicXor performs an atomic logical exclusive OR with data to the contents of mem and returns the original contents of mem from before the logical operation occurred. The contents of the memory being updated by the atomic operation are guaranteed not to be modified by any other assignment or atomic memory function in any shader invocation between the time the original value is read and the time the new value is written.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/atomicXor.xhtml)
uint atomicXor(inout uint mem, uint data);
