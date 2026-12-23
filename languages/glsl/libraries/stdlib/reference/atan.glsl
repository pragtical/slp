/// atan returns either the angle whose trigonometric arctangent is y \over x or y_over_x, depending on which overload is invoked. In the first overload, the signs of y and x are used to determine the quadrant that the angle lies in. The value returned by atan in this case is in the range [-\pi,\pi]. The result is undefined if x = 0.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/atan.xhtml)
genType atan(genType y, genType x);

/// atan returns either the angle whose trigonometric arctangent is y \over x or y_over_x, depending on which overload is invoked. In the first overload, the signs of y and x are used to determine the quadrant that the angle lies in. The value returned by atan in this case is in the range [-\pi,\pi]. The result is undefined if x = 0.
/// [GLSL reference](https://registry.khronos.org/OpenGL-Refpages/gl4/html/atan.xhtml)
genType atan(genType y_over_x);
