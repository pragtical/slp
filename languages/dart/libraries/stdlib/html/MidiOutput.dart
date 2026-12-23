import 'dart:html';

/// Use `MidiOutput` from `dart:html` as a class type.
class MidiOutput extends MidiPort {

  /// Declared by `dart:html`. Use `void send(Uint8List data, [ num? timestamp ]);` on `MidiOutput`.
  void send(Uint8List data, [ num? timestamp ]);

}
