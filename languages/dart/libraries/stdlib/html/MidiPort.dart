import 'dart:html';

/// Use `MidiPort` from `dart:html` as a class type.
class MidiPort extends EventTarget {

  /// Declared by `dart:html`. Use `Future close();` on `MidiPort`.
  Future close();

  /// Declared by `dart:html`. Use `String? connection;` on `MidiPort`.
  String? connection;

  /// Declared by `dart:html`. Use `String? id;` on `MidiPort`.
  String? id;

  /// Declared by `dart:html`. Use `String? manufacturer;` on `MidiPort`.
  String? manufacturer;

  /// Declared by `dart:html`. Use `String? name;` on `MidiPort`.
  String? name;

  /// Declared by `dart:html`. Use `Future open();` on `MidiPort`.
  Future open();

  /// Declared by `dart:html`. Use `String? state;` on `MidiPort`.
  String? state;

  /// Declared by `dart:html`. Use `String? type;` on `MidiPort`.
  String? type;

  /// Declared by `dart:html`. Use `String? version;` on `MidiPort`.
  String? version;

}
