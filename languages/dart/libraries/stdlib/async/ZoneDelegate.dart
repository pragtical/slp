import 'dart:async';

/// An adapted view of the parent zone.
///
/// This class allows the implementation of a zone method to invoke methods on the parent zone while retaining knowledge of the originating zone.
class ZoneDelegate {

  /// Declared by `dart:async`. Use `Timer createPeriodicTimer(Zone zone, Duration period, void callback( Timer timer ));` on `ZoneDelegate`.
  Timer createPeriodicTimer(Zone zone, Duration period, void callback( Timer timer ));

  /// Declared by `dart:async`. Use `Timer createTimer(Zone zone, Duration duration, void callback());` on `ZoneDelegate`.
  Timer createTimer(Zone zone, Duration duration, void callback());

  /// Declared by `dart:async`. Use `AsyncError? errorCallback(Zone zone, Object error, StackTrace? stackTrace);` on `ZoneDelegate`.
  AsyncError? errorCallback(Zone zone, Object error, StackTrace? stackTrace);

  /// Declared by `dart:async`. Use `Zone fork(Zone zone, ZoneSpecification? specification, Map? zoneValues);` on `ZoneDelegate`.
  Zone fork(Zone zone, ZoneSpecification? specification, Map? zoneValues);

  /// Declared by `dart:async`. Use `void handleUncaughtError(Zone zone, Object error, StackTrace stackTrace);` on `ZoneDelegate`.
  void handleUncaughtError(Zone zone, Object error, StackTrace stackTrace);

  /// Declared by `dart:async`. Use `void print(Zone zone, String line);` on `ZoneDelegate`.
  void print(Zone zone, String line);

  /// Declared by `dart:async`. Use `ZoneBinaryCallback<R, T1, T2> registerBinaryCallback<R, T1, T2>(Zone zone, R callback( T1, T2 ));` on `ZoneDelegate`.
  ZoneBinaryCallback<R, T1, T2> registerBinaryCallback<R, T1, T2>(Zone zone, R callback( T1, T2 ));

  /// Declared by `dart:async`. Use `ZoneCallback<R> registerCallback<R>(Zone zone, R callback());` on `ZoneDelegate`.
  ZoneCallback<R> registerCallback<R>(Zone zone, R callback());

  /// Declared by `dart:async`. Use `ZoneUnaryCallback<R, T> registerUnaryCallback<R, T>(Zone zone, R callback( T ));` on `ZoneDelegate`.
  ZoneUnaryCallback<R, T> registerUnaryCallback<R, T>(Zone zone, R callback( T ));

  /// Declared by `dart:async`. Use `R run<R>(Zone zone, R action());` on `ZoneDelegate`.
  R run<R>(Zone zone, R action());

  /// Declared by `dart:async`. Use `R runBinary<R, T1, T2>(Zone zone, R action( T1, T2 ), T1 argument1, T2 argument2,);` on `ZoneDelegate`.
  R runBinary<R, T1, T2>(Zone zone, R action( T1, T2 ), T1 argument1, T2 argument2,);

  /// Declared by `dart:async`. Use `R runUnary<R, T>(Zone zone, R action( T ), T argument);` on `ZoneDelegate`.
  R runUnary<R, T>(Zone zone, R action( T ), T argument);

  /// Declared by `dart:async`. Use `void scheduleMicrotask(Zone zone, void callback());` on `ZoneDelegate`.
  void scheduleMicrotask(Zone zone, void callback());

}
