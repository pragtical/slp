import 'dart:async';

/// A parameter object with custom zone function handlers for Zone.fork.
///
/// A zone specification is a parameter object passed to Zone.fork and any underlying ForkHandler custom implementations. The individual handlers, if set to a non-null value, will be the implementation of the corresponding Zone methods for a forked zone created using this zone specification.
class ZoneSpecification {

  /// Creates a specification from `other` and provided handlers.
  ///
  /// The created zone specification has the handlers of `other` and any individually provided handlers. If a handler is provided both through `other` and individually, the individually provided handler overrides the one from `other`.
  ZoneSpecification.from(ZoneSpecification other, { HandleUncaughtErrorHandler? handleUncaughtError, RunHandler? run, RunUnaryHandler? runUnary, RunBinaryHandler? runBinary, RegisterCallbackHandler? registerCallback, RegisterUnaryCallbackHandler? registerUnaryCallback, RegisterBinaryCallbackHandler? registerBinaryCallback, ErrorCallbackHandler? errorCallback, ScheduleMicrotaskHandler? scheduleMicrotask, CreateTimerHandler? createTimer, CreatePeriodicTimerHandler? createPeriodicTimer, PrintHandler? print, ForkHandler? fork, });

  /// Creates a specification with the provided handlers.
  ///
  /// If the `handleUncaughtError` is provided, the new zone will be a new "error zone" which will prevent errors from flowing into other error zones (see Zone.errorZone, Zone.inSameErrorZone).
  ZoneSpecification({ HandleUncaughtErrorHandler? handleUncaughtError, RunHandler? run, RunUnaryHandler? runUnary, RunBinaryHandler? runBinary, RegisterCallbackHandler? registerCallback, RegisterUnaryCallbackHandler? registerUnaryCallback, RegisterBinaryCallbackHandler? registerBinaryCallback, ErrorCallbackHandler? errorCallback, ScheduleMicrotaskHandler? scheduleMicrotask, CreateTimerHandler? createTimer, CreatePeriodicTimerHandler? createPeriodicTimer, PrintHandler? print, ForkHandler? fork, });

  /// A custom Zone.createPeriodicTimer implementation for a new zone.
  CreatePeriodicTimerHandler? createPeriodicTimer;

  /// A custom Zone.createTimer implementation for a new zone.
  CreateTimerHandler? createTimer;

  /// A custom Zone.errorCallback implementation for a new zone.
  ErrorCallbackHandler? errorCallback;

  /// A custom Zone.handleUncaughtError implementation for a new zone.
  ForkHandler? fork;

  /// A custom Zone.handleUncaughtError implementation for a new zone.
  HandleUncaughtErrorHandler? handleUncaughtError;

  /// A custom Zone.print implementation for a new zone.
  PrintHandler? print;

  /// A custom Zone.registerBinaryCallback implementation for a new zone.
  RegisterBinaryCallbackHandler? registerBinaryCallback;

  /// A custom Zone.registerCallback implementation for a new zone.
  RegisterCallbackHandler? registerCallback;

  /// A custom Zone.registerUnaryCallback implementation for a new zone.
  RegisterUnaryCallbackHandler? registerUnaryCallback;

  /// A custom Zone.run implementation for a new zone.
  RunHandler? run;

  /// A custom Zone.runBinary implementation for a new zone.
  RunBinaryHandler? runBinary;

  /// A custom Zone.runUnary implementation for a new zone.
  RunUnaryHandler? runUnary;

  /// A custom Zone.scheduleMicrotask implementation for a new zone.
  ScheduleMicrotaskHandler? scheduleMicrotask;

}
