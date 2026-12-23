/// The value gl_HelperInvocation is true if the fragment shader invocation is considered a helper invocation and is false otherwise. A helper invocation is a fragment-shader invocation that is created solely for the purposes of evaluating derivatives for use in non-helper fragment-shader invocations. Such derivatives are computed implicitly in the built-in function texture(), and explicitly in the derivative functions dFdx() and dFdy.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/gl_HelperInvocation.xhtml)
bool gl_HelperInvocation;
