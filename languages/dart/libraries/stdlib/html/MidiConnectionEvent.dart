import 'dart:html';

/// Use `MidiConnectionEvent` from `dart:html` as a class type.
class MidiConnectionEvent extends Event {

  /// Declared by `dart:html`. Use `MidiConnectionEvent(String type, [ Map? eventInitDict ]);` on `MidiConnectionEvent`.
  MidiConnectionEvent(String type, [ Map? eventInitDict ]);

  /// Declared by `dart:html`. Use `MidiPort? port;` on `MidiConnectionEvent`.
  MidiPort? port;

}
