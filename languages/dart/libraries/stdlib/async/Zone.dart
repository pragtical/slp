import 'dart:async';

/// A zone represents an environment that remains stable across asynchronous calls.
///
/// All code is executed in the context of a zone, available to the code as Zone.current. The initial `main` function runs in the context of the default zone (Zone.root). Code can be run in a different zone using either runZoned or runZonedGuarded to create a new zone and run code in it, or Zone.run to run code in the context of an existing zone which may have been created earlier using Zone.fork.
class Zone {

  /// Registers the provided `callback` and returns a function that will execute in this zone.
  ///
  /// Equivalent to:
  ZoneBinaryCallback<R, T1, T2> bindBinaryCallback<R, T1, T2>(R callback( T1, T2 ));

  /// Registers the provided `callback` and returns a function that will execute in this zone.
  ///
  /// Equivalent to:
  void Function(T1, T2) bindBinaryCallbackGuarded<T1, T2>(void callback( T1, T2 ));

  /// Registers the provided `callback` and returns a function that will execute in this zone.
  ///
  /// Equivalent to:
  ZoneCallback<R> bindCallback<R>(R callback());

  /// Registers the provided `callback` and returns a function that will execute in this zone.
  ///
  /// When the function executes, errors are caught and treated as uncaught errors.
  void Function() bindCallbackGuarded(void callback());

  /// Registers the provided `callback` and returns a function that will execute in this zone.
  ///
  /// Equivalent to:
  ZoneUnaryCallback<R, T> bindUnaryCallback<R, T>(R callback( T ));

  /// Registers the provided `callback` and returns a function that will execute in this zone.
  ///
  /// When the function executes, errors are caught and treated as uncaught errors.
  void Function(T) bindUnaryCallbackGuarded<T>(void callback( T ));

  /// Creates a periodic Timer where the callback is executed in this zone.
  Timer createPeriodicTimer(Duration period, void callback( Timer timer ));

  /// Creates a Timer where the callback is executed in this zone.
  Timer createTimer(Duration duration, void callback());

  /// The zone that is currently active.
  Zone current;

  /// Intercepts errors when added programmatically to a Future or Stream.
  ///
  /// When calling Completer.completeError, StreamController.addError, or some Future constructors, the current zone is allowed to intercept and replace the error.
  AsyncError? errorCallback(Object error, StackTrace? stackTrace);

  /// The error zone is responsible for dealing with uncaught errors.
  ///
  /// This is the closest parent zone of this zone that provides a handleUncaughtError method.
  Zone errorZone;

  /// Creates a new zone as a child zone of this zone.
  ///
  /// The new zone uses the closures in the given `specification` to override the parent zone's behavior. All specification entries that are `null` inherit the behavior from the parent zone (`this`).
  Zone fork({ ZoneSpecification? specification, Map<Object?, Object?>? zoneValues, });

  /// Handles uncaught asynchronous errors.
  ///
  /// There are two kind of asynchronous errors that are handled by this function:
  void handleUncaughtError(Object error, StackTrace stackTrace);

  /// Whether this zone and `otherZone` are in the same error zone.
  ///
  /// Two zones are in the same error zone if they have the same errorZone.
  bool inSameErrorZone(Zone otherZone);

  /// Retrieves the zone-value associated with `key`.
  ///
  /// If this zone does not contain the value looks up the same key in the parent zone. If the `key` is not found returns `null`.
  dynamic operator [](Object? key);

  /// The parent zone of the this zone.
  ///
  /// Is `null` if `this` is the root zone.
  Zone? parent;

  /// Prints the given `line`.
  ///
  /// The global `print` function delegates to the current zone's print function which makes it possible to intercept printing.
  void print(String line);

  /// Registers the given callback in this zone.
  ///
  /// Similar to registerCallback but with a binary callback.
  ZoneBinaryCallback<R, T1, T2> registerBinaryCallback<R, T1, T2>(R callback( T1, T2 ));

  /// Registers the given callback in this zone.
  ///
  /// When implementing an asynchronous primitive that uses callbacks, the callback must be registered using registerCallback at the point where the user provides the callback. This allows zones to record other information that they need at the same time, perhaps even wrapping the callback, so that the callback is prepared when it is later run in the same zones (using run). For example, a zone may decide to store the stack trace (at the time of the registration) with the callback.
  ZoneCallback<R> registerCallback<R>(R callback());

  /// Registers the given callback in this zone.
  ///
  /// Similar to registerCallback but with a unary callback.
  ZoneUnaryCallback<R, T> registerUnaryCallback<R, T>(R callback( T ));

  /// The root zone.
  ///
  /// All isolate entry functions (`main` or spawned functions) start running in the root zone (that is, Zone.current is identical to Zone.root when the entry function is called). If no custom zone is created, the rest of the program always runs in the root zone.
  static const Zone root;

  /// Executes `action` in this zone.
  ///
  /// By default (as implemented in the root zone), runs `action` with current set to this zone.
  R run<R>(R action());

  /// Executes the given `action` with `argument1` and `argument2` in this zone.
  ///
  /// As run except that `action` is called with two arguments instead of none.
  R runBinary<R, T1, T2>(R action( T1 argument1, T2 argument2 ), T1 argument1, T2 argument2);

  /// Executes the given `action` with `argument1` and `argument2` in this zone and catches synchronous errors.
  ///
  /// See runGuarded.
  void runBinaryGuarded<T1, T2>(void action( T1, T2 ), T1 argument1, T2 argument2);

  /// Executes the given `action` in this zone and catches synchronous errors.
  ///
  /// This function is equivalent to:
  void runGuarded(void action());

  /// Executes the given `action` with `argument` in this zone.
  ///
  /// As run except that `action` is called with one `argument` instead of none.
  R runUnary<R, T>(R action( T argument ), T argument);

  /// Executes the given `action` with `argument` in this zone and catches synchronous errors.
  ///
  /// See runGuarded.
  void runUnaryGuarded<T>(void action( T ), T argument);

  /// Runs `callback` asynchronously in this zone.
  ///
  /// The global `scheduleMicrotask` delegates to the current zone's scheduleMicrotask. The root zone's implementation interacts with the underlying system to schedule the given callback as a microtask.
  void scheduleMicrotask(void callback());

}
