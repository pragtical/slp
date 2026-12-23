import 'dart:html';

/// Use `MidiAccess` from `dart:html` as a class type.
class MidiAccess extends EventTarget {

  /// Declared by `dart:html`. Use `MidiInputMap? inputs;` on `MidiAccess`.
  MidiInputMap? inputs;

  /// Declared by `dart:html`. Use `MidiOutputMap? outputs;` on `MidiAccess`.
  MidiOutputMap? outputs;

  /// Declared by `dart:html`. Use `bool? sysexEnabled;` on `MidiAccess`.
  bool? sysexEnabled;

}
