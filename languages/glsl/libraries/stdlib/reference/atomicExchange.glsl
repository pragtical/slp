/// atomicExchange performs an atomic exhange of data with the contents of mem. The content of data is written into mem and the original contents of mem are returned. The contents of the memory being updated by the atomic operation are guaranteed not to be modified by any other assignment or atomic memory function in any shader invocation between the time the original value is read and the time the new value is written.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/atomicExchange.xhtml)
int atomicExchange(inout int mem, int data);

/// atomicExchange performs an atomic exhange of data with the contents of mem. The content of data is written into mem and the original contents of mem are returned. The contents of the memory being updated by the atomic operation are guaranteed not to be modified by any other assignment or atomic memory function in any shader invocation between the time the original value is read and the time the new value is written.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/atomicExchange.xhtml)
uint atomicExchange(inout uint mem, uint data);
