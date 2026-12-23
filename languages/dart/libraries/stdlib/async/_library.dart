/// Support for asynchronous programming, with classes such as Future and Stream.
///
/// Futures and Streams are the fundamental building blocks of asynchronous programming in Dart. They are supported directly in the language through `async` and `async*` functions, and are available to all libraries through the `dart:core` library.
library async;

import 'dart:async';

/// Type of a stream controller's `onListen`, `onPause` and `onResume` callbacks.
typedef ControllerCallback = void Function();

/// Type of stream controller `onCancel` callbacks.
typedef ControllerCancelCallback = FutureOr<void> Function();

/// The type of a custom Zone.createPeriodicTimer implementation function.
///
/// A function used as ZoneSpecification.createPeriodicTimer to specialize the behavior of a new zone.
typedef CreatePeriodicTimerHandler = Timer Function(Zone self, ZoneDelegate parent, Zone zone, Duration period, void f(Timer timer));

/// The type of a custom Zone.createTimer implementation function.
///
/// A function used as ZoneSpecification.createTimer to specialize the behavior of a new zone.
typedef CreateTimerHandler = Timer Function(Zone self, ZoneDelegate parent, Zone zone, Duration duration, void f());

/// The type of a custom Zone.errorCallback implementation function.
///
/// A function used as ZoneSpecification.errorCallback to specialize the behavior of a new zone.
typedef ErrorCallbackHandler = AsyncError? Function(Zone self, ZoneDelegate parent, Zone zone, Object error, StackTrace? stackTrace);

/// The type of a custom Zone.fork implementation function.
///
/// A function used as ZoneSpecification.fork to specialize the behavior of a new zone.
typedef ForkHandler = Zone Function(Zone self, ZoneDelegate parent, Zone zone, ZoneSpecification? specification, Map<Object?, Object?>? zoneValues);

/// The type of a custom Zone.handleUncaughtError implementation function.
///
/// A function used as ZoneSpecification.handleUncaughtError to specialize the behavior of a new zone.
typedef HandleUncaughtErrorHandler = void Function(Zone self, ZoneDelegate parent, Zone zone, Object error, StackTrace stackTrace);

/// The type of a custom Zone.print implementation function.
///
/// A function used as ZoneSpecification.print to specialize the behavior of a new zone.
typedef PrintHandler = void Function(Zone self, ZoneDelegate parent, Zone zone, String line);

/// The type of a custom Zone.registerBinaryCallback implementation function.
///
/// A function used as ZoneSpecification.registerBinaryCallback to specialize the behavior of a new zone.
typedef RegisterBinaryCallbackHandler = ZoneBinaryCallback<R, T1, T2> Function<R, T1, T2>(Zone self, ZoneDelegate parent, Zone zone, R f(T1 arg1, T2 arg2));

/// The type of a custom Zone.registerCallback implementation function.
///
/// A function used as ZoneSpecification.registerCallback to specialize the behavior of a new zone.
typedef RegisterCallbackHandler = ZoneCallback<R> Function<R>(Zone self, ZoneDelegate parent, Zone zone, R f());

/// The type of a custom Zone.registerUnaryCallback implementation function.
///
/// A function used as ZoneSpecification.registerUnaryCallback to specialize the behavior of a new zone.
typedef RegisterUnaryCallbackHandler = ZoneUnaryCallback<R, T> Function<R, T>(Zone self, ZoneDelegate parent, Zone zone, R f(T arg));

/// The type of a custom Zone.runBinary implementation function.
///
/// A function used as ZoneSpecification.runBinary to specialize the behavior of a new zone.
typedef RunBinaryHandler = R Function<R, T1, T2>(Zone self, ZoneDelegate parent, Zone zone, R f(T1 arg1, T2 arg2), T1 arg1, T2 arg2);

/// The type of a custom Zone.run implementation function.
///
/// A function used as ZoneSpecification.run to specialize the behavior of a new zone.
typedef RunHandler = R Function<R>(Zone self, ZoneDelegate parent, Zone zone, R f());

/// The type of a custom Zone.runUnary implementation function.
///
/// A function used as ZoneSpecification.runUnary to specialize the behavior of a new zone.
typedef RunUnaryHandler = R Function<R, T>(Zone self, ZoneDelegate parent, Zone zone, R f(T arg), T arg);

/// The type of a custom Zone.scheduleMicrotask implementation function.
///
/// A function used as ZoneSpecification.scheduleMicrotask to specialize the behavior of a new zone.
typedef ScheduleMicrotaskHandler = void Function(Zone self, ZoneDelegate parent, Zone zone, void f());

/// A two-argument function, like the argument to `Zone.runBinary`.
typedef ZoneBinaryCallback = R Function(T1, T2);

/// A no-argument function, like the argument to `Zone.run`.
typedef ZoneCallback = R Function();

/// A one-argument function, like the argument to `Zone.runUnary`.
typedef ZoneUnaryCallback = R Function(T);

/// Runs `body` in its own zone.
///
/// Creates a new zone using Zone.fork based on `zoneSpecification` and `zoneValues`, then runs `body` in that zone and returns the result.
R runZoned<R>(R body(), { Map<Object?, Object?>? zoneValues, ZoneSpecification? zoneSpecification, @Deprecated("Use runZonedGuarded instead") Function? onError, });

/// Runs `body` in its own error zone.
///
/// Creates a new zone using Zone.fork based on `zoneSpecification` and `zoneValues`, then runs `body` in that zone and returns the result.
R? runZonedGuarded<R>(R body(), void onError( Object error, StackTrace stack ), { Map<Object?, Object?>? zoneValues, ZoneSpecification? zoneSpecification, });

/// Runs a function asynchronously.
///
/// Callbacks registered through this function are always executed in order and are guaranteed to run before other asynchronous events (like Timer events, or DOM events).
void scheduleMicrotask(void callback());

/// Explicitly ignores a future.
///
/// Not all futures need to be awaited. The Dart linter has an optional "unawaited futures" lint which enforces that potential futures (expressions with a static type of Future or `Future?`) in asynchronous functions are handled somehow. If a particular future value doesn't need to be awaited, you can call `unawaited(...)` with it, which will avoid the lint, simply because the expression no longer has type Future. Using `unawaited` has no other effect. You should use `unawaited` to convey the intention of deliberately not waiting for the future.
///
/// Available since Dart 2.15.
void unawaited(Future<void>? future);
