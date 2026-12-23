/// atomicMin performs an atomic comparison of data to the contents of mem, writes the minimum value into mem and returns the original contents of mem from before the comparison occurred. The contents of the memory being updated by the atomic operation are guaranteed not to be modified by any other assignment or atomic memory function in any shader invocation between the time the original value is read and the time the new value is written.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/atomicMin.xhtml)
int atomicMin(inout int mem, int data);

/// atomicMin performs an atomic comparison of data to the contents of mem, writes the minimum value into mem and returns the original contents of mem from before the comparison occurred. The contents of the memory being updated by the atomic operation are guaranteed not to be modified by any other assignment or atomic memory function in any shader invocation between the time the original value is read and the time the new value is written.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/atomicMin.xhtml)
uint atomicMin(inout uint mem, uint data);
