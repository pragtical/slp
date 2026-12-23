## Represents a MIDI message from a MIDI device, such as a musical keyboard.
class InputEventMIDI extends InputEvent:

  ## The MIDI channel of this message, ranging from `0` to `15`. MIDI channel `9` is reserved for percussion instruments.
  var channel: int

  ## The unique number of the controller, if `message` is `MIDI_MESSAGE_CONTROL_CHANGE`, otherwise this is `0`. This value can be used to identify sliders for volume, balance, and panning, as well as switches and pedals on the MIDI device. See the [url=https://en.wikipedia.org/wiki/General_MIDI#Controller_events]General MIDI specification[/url] for a small list.
  var controller_number: int

  ## The value applied to the controller. If `message` is `MIDI_MESSAGE_CONTROL_CHANGE`, this value ranges from `0` to `127`, otherwise it is `0`. See also `controller_value`.
  var controller_value: int

  ## The instrument (also called program or preset) used on this MIDI message. This value ranges from `0` to `127`.
  var instrument: int

  ## Represents the type of MIDI message (see the `MIDIMessage` enum).
  var message: int

  ## The pitch index number of this MIDI message. This value ranges from `0` to `127`.
  var pitch: int

  ## The strength of the key being pressed. This value ranges from `0` to `127`.
  var pressure: int

  ## The velocity of the MIDI message. This value ranges from `0` to `127`. For a musical keyboard, this corresponds to how quickly the key was pressed, and is rarely above `110` in practice.
  var velocity: int
