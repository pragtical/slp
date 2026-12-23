import 'dart:web_gl';

/// Use `OesVertexArrayObject` from `dart:web_gl` as a class type.
class OesVertexArrayObject {

  /// Declared by `dart:web_gl`. Use `static const int VERTEX_ARRAY_BINDING_OES;` on `OesVertexArrayObject`.
  static const int VERTEX_ARRAY_BINDING_OES;

  /// Declared by `dart:web_gl`. Use `void bindVertexArray(VertexArrayObjectOes? arrayObject);` on `OesVertexArrayObject`.
  void bindVertexArray(VertexArrayObjectOes? arrayObject);

  /// Declared by `dart:web_gl`. Use `VertexArrayObjectOes createVertexArray();` on `OesVertexArrayObject`.
  VertexArrayObjectOes createVertexArray();

  /// Declared by `dart:web_gl`. Use `void deleteVertexArray(VertexArrayObjectOes? arrayObject);` on `OesVertexArrayObject`.
  void deleteVertexArray(VertexArrayObjectOes? arrayObject);

  /// Declared by `dart:web_gl`. Use `bool isVertexArray(VertexArrayObjectOes? arrayObject);` on `OesVertexArrayObject`.
  bool isVertexArray(VertexArrayObjectOes? arrayObject);

}
