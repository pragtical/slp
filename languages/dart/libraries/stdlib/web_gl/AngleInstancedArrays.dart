import 'dart:web_gl';

/// Use `AngleInstancedArrays` from `dart:web_gl` as a class type.
class AngleInstancedArrays {

  /// Declared by `dart:web_gl`. Use `static const int VERTEX_ATTRIB_ARRAY_DIVISOR_ANGLE;` on `AngleInstancedArrays`.
  static const int VERTEX_ATTRIB_ARRAY_DIVISOR_ANGLE;

  /// Declared by `dart:web_gl`. Use `void drawArraysInstancedAngle(int mode, int first, int count, int primcount,);` on `AngleInstancedArrays`.
  void drawArraysInstancedAngle(int mode, int first, int count, int primcount,);

  /// Declared by `dart:web_gl`. Use `void drawElementsInstancedAngle(int mode, int count, int type, int offset, int primcount,);` on `AngleInstancedArrays`.
  void drawElementsInstancedAngle(int mode, int count, int type, int offset, int primcount,);

  /// Declared by `dart:web_gl`. Use `void vertexAttribDivisorAngle(int index, int divisor);` on `AngleInstancedArrays`.
  void vertexAttribDivisorAngle(int index, int divisor);

}
