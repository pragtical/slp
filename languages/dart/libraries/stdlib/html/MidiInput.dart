import 'dart:html';

/// Use `MidiInput` from `dart:html` as a class type.
class MidiInput extends MidiPort {

  /// Static factory designed to expose `midimessage` events to event handlers that are not necessarily instances of MidiInput.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<MidiMessageEvent> midiMessageEvent;

  /// Stream of `midimessage` events handled by this MidiInput.
  Stream<MidiMessageEvent> onMidiMessage;

}
