/// Available only in the fragment language, gl_FrontFacing is an input variable whose value is true if the fragment belongs to a front-facing primitive and false otherwise. The determination of whether a triangle primitive is front-facing is made by examining the sign of the area of the triangle, including a possible reversal of this sign as controlled by glFrontFace. One way to compute this area is:
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/gl_FrontFacing.xhtml)
bool gl_FrontFacing;
