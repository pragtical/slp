import 'dart:web_gl';

/// Use `ExtDisjointTimerQuery` from `dart:web_gl` as a class type.
class ExtDisjointTimerQuery {

  /// Declared by `dart:web_gl`. Use `static const int CURRENT_QUERY_EXT;` on `ExtDisjointTimerQuery`.
  static const int CURRENT_QUERY_EXT;

  /// Declared by `dart:web_gl`. Use `static const int GPU_DISJOINT_EXT;` on `ExtDisjointTimerQuery`.
  static const int GPU_DISJOINT_EXT;

  /// Declared by `dart:web_gl`. Use `static const int QUERY_COUNTER_BITS_EXT;` on `ExtDisjointTimerQuery`.
  static const int QUERY_COUNTER_BITS_EXT;

  /// Declared by `dart:web_gl`. Use `static const int QUERY_RESULT_AVAILABLE_EXT;` on `ExtDisjointTimerQuery`.
  static const int QUERY_RESULT_AVAILABLE_EXT;

  /// Declared by `dart:web_gl`. Use `static const int QUERY_RESULT_EXT;` on `ExtDisjointTimerQuery`.
  static const int QUERY_RESULT_EXT;

  /// Declared by `dart:web_gl`. Use `static const int TIMESTAMP_EXT;` on `ExtDisjointTimerQuery`.
  static const int TIMESTAMP_EXT;

  /// Declared by `dart:web_gl`. Use `static const int TIME_ELAPSED_EXT;` on `ExtDisjointTimerQuery`.
  static const int TIME_ELAPSED_EXT;

  /// Declared by `dart:web_gl`. Use `void beginQueryExt(int target, TimerQueryExt query);` on `ExtDisjointTimerQuery`.
  void beginQueryExt(int target, TimerQueryExt query);

  /// Declared by `dart:web_gl`. Use `TimerQueryExt createQueryExt();` on `ExtDisjointTimerQuery`.
  TimerQueryExt createQueryExt();

  /// Declared by `dart:web_gl`. Use `void deleteQueryExt(TimerQueryExt? query);` on `ExtDisjointTimerQuery`.
  void deleteQueryExt(TimerQueryExt? query);

  /// Declared by `dart:web_gl`. Use `void endQueryExt(int target);` on `ExtDisjointTimerQuery`.
  void endQueryExt(int target);

  /// Declared by `dart:web_gl`. Use `Object? getQueryExt(int target, int pname);` on `ExtDisjointTimerQuery`.
  Object? getQueryExt(int target, int pname);

  /// Declared by `dart:web_gl`. Use `Object? getQueryObjectExt(TimerQueryExt query, int pname);` on `ExtDisjointTimerQuery`.
  Object? getQueryObjectExt(TimerQueryExt query, int pname);

  /// Declared by `dart:web_gl`. Use `bool isQueryExt(TimerQueryExt? query);` on `ExtDisjointTimerQuery`.
  bool isQueryExt(TimerQueryExt? query);

  /// Declared by `dart:web_gl`. Use `void queryCounterExt(TimerQueryExt query, int target);` on `ExtDisjointTimerQuery`.
  void queryCounterExt(TimerQueryExt query, int target);

}
