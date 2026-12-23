import 'dart:indexed_db';

/// Use `OpenDBRequest` from `dart:indexed_db` as a class type.
class OpenDBRequest extends Request {

  /// Static factory designed to expose `blocked` events to event handlers that are not necessarily instances of OpenDBRequest.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<Event> blockedEvent;

  /// Stream of `blocked` events handled by this OpenDBRequest.
  Stream<Event> onBlocked;

  /// Stream of `upgradeneeded` events handled by this OpenDBRequest.
  Stream<VersionChangeEvent> onUpgradeNeeded;

  /// Static factory designed to expose `upgradeneeded` events to event handlers that are not necessarily instances of OpenDBRequest.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<VersionChangeEvent> upgradeNeededEvent;

}
