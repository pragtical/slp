import 'dart:html';

/// Use `TextTrackList` from `dart:html` as a class type.
class TextTrackList extends EventTarget implements List {

  /// Static factory designed to expose `addtrack` events to event handlers that are not necessarily instances of TextTrackList.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<TrackEvent> addTrackEvent;

  /// Declared by `dart:html`. Use `static const EventStreamProvider<Event> changeEvent;` on `TextTrackList`.
  static const EventStreamProvider<Event> changeEvent;

  /// Returns the `index`th element.
  ///
  /// The `index` must be non-negative and less than length. Index zero represents the first element (so `iterable.elementAt(0)` is equivalent to `iterable.first`).
  TextTrack elementAt(int index);

  /// The first element.
  ///
  /// Throws a StateError if `this` is empty. Otherwise returns the first element in the iteration order, equivalent to `this.elementAt(0)`.
  TextTrack first;

  /// Declared by `dart:html`. Use `TextTrack? getTrackById(String id);` on `TextTrackList`.
  TextTrack? getTrackById(String id);

  /// The last element.
  ///
  /// Throws a StateError if `this` is empty. Otherwise may iterate through the elements and returns the last one seen. Some iterables may have more efficient ways to find the last element (for example a list can directly access the last element, without iterating through the previous ones).
  TextTrack last;

  /// The number of objects in this list.
  ///
  /// The valid indices for a list are `0` through `length - 1`.
  int length;

  /// Stream of `addtrack` events handled by this TextTrackList.
  Stream<TrackEvent> onAddTrack;

  /// Declared by `dart:html`. Use `Stream<Event> onChange;` on `TextTrackList`.
  Stream<Event> onChange;

  /// The object at the given `index` in the list.
  ///
  /// The `index` must be a valid index of this list, which means that `index` must be non-negative and less than length.
  TextTrack operator [](int index);

  /// Sets the value at the given `index` in the list to `value`.
  ///
  /// The `index` must be a valid index of this list, which means that `index` must be non-negative and less than length.
  void operator []=(int index, TextTrack value);

  /// Checks that this iterable has only one element, and returns that element.
  ///
  /// Throws a StateError if `this` is empty or has more than one element. This operation will not iterate past the second element.
  TextTrack single;

}
