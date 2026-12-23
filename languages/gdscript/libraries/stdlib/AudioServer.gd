## Server interface for low-level audio access.
class AudioServer extends Object:

  ## Adds a bus at `at_position`.
  func add_bus(at_position: int = -1) -> void: pass

  ## Adds an `AudioEffect` effect to the bus `bus_idx` at `at_position`.
  func add_bus_effect(bus_idx: int, effect: AudioEffect, at_position: int = -1) -> void: pass

  ## Generates an `AudioBusLayout` using the available buses and effects.
  func generate_bus_layout() -> AudioBusLayout: pass

  ## Returns the number of channels of the bus at index `bus_idx`.
  func get_bus_channels(bus_idx: int) -> int: pass

  ## Returns the `AudioEffect` at position `effect_idx` in bus `bus_idx`.
  func get_bus_effect(bus_idx: int, effect_idx: int) -> AudioEffect: pass

  ## Returns the number of effects on the bus at `bus_idx`.
  func get_bus_effect_count(bus_idx: int) -> int: pass

  ## Returns the `AudioEffectInstance` assigned to the given bus and effect indices (and optionally channel).
  func get_bus_effect_instance(bus_idx: int, effect_idx: int, channel: int = 0) -> AudioEffectInstance: pass

  ## Returns the index of the bus with the name `bus_name`. Returns `-1` if no bus with the specified name exist.
  func get_bus_index(bus_name: StringName) -> int: pass

  ## Returns the name of the bus with the index `bus_idx`.
  func get_bus_name(bus_idx: int) -> String: pass

  ## Returns the peak volume of the left speaker at bus index `bus_idx` and channel index `channel`.
  func get_bus_peak_volume_left_db(bus_idx: int, channel: int) -> float: pass

  ## Returns the peak volume of the right speaker at bus index `bus_idx` and channel index `channel`.
  func get_bus_peak_volume_right_db(bus_idx: int, channel: int) -> float: pass

  ## Returns the name of the bus that the bus at index `bus_idx` sends to.
  func get_bus_send(bus_idx: int) -> StringName: pass

  ## Returns the volume of the bus at index `bus_idx` in dB.
  func get_bus_volume_db(bus_idx: int) -> float: pass

  ## Returns the volume of the bus at index `bus_idx` as a linear value.
  func get_bus_volume_linear(bus_idx: int) -> float: pass

  ## Returns the name of the current audio driver. The default usually depends on the operating system, but may be overridden via the `--audio-driver` [url=$DOCS_URL/tutorials/editor/command_line_tutorial.html]command line argument[/url]. `--headless` also automatically sets the audio driver to `Dummy`. See also [member ProjectSettings.audio/driver/driver].
  func get_driver_name() -> String: pass

  ## Returns the absolute size of the microphone input buffer. This is set to a multiple of the audio latency and can be used to estimate the minimum rate at which the frames need to be fetched.
  func get_input_buffer_length_frames() -> int: pass

  ## Returns the names of all audio input devices detected on the system.
  func get_input_device_list() -> PackedStringArray: pass

  ## Returns a `PackedVector2Array` containing exactly `frames` audio samples from the internal microphone buffer if available, otherwise returns an empty `PackedVector2Array`.
  func get_input_frames(frames: int) -> PackedVector2Array: pass

  ## Returns the number of frames available to read using `get_input_frames`.
  func get_input_frames_available() -> int: pass

  ## Returns the sample rate at the input of the `AudioServer`.
  func get_input_mix_rate() -> float: pass

  ## Returns the sample rate at the output of the `AudioServer`.
  func get_mix_rate() -> float: pass

  ## Returns the names of all audio output devices detected on the system.
  func get_output_device_list() -> PackedStringArray: pass

  ## Returns the audio driver's effective output latency. This is based on [member ProjectSettings.audio/driver/output_latency], but the exact returned value will differ depending on the operating system and audio driver.
  func get_output_latency() -> float: pass

  ## Returns the speaker configuration.
  func get_speaker_mode() -> int: pass

  ## Returns the relative time since the last mix occurred, in seconds.
  func get_time_since_last_mix() -> float: pass

  ## Returns the relative time until the next mix occurs, in seconds.
  func get_time_to_next_mix() -> float: pass

  ## If `true`, the bus at index `bus_idx` is bypassing effects.
  func is_bus_bypassing_effects(bus_idx: int) -> bool: pass

  ## If `true`, the effect at index `effect_idx` on the bus at index `bus_idx` is enabled.
  func is_bus_effect_enabled(bus_idx: int, effect_idx: int) -> bool: pass

  ## If `true`, the bus at index `bus_idx` is muted.
  func is_bus_mute(bus_idx: int) -> bool: pass

  ## If `true`, the bus at index `bus_idx` is in solo mode.
  func is_bus_solo(bus_idx: int) -> bool: pass

  ## If `true`, the stream is registered as a sample. The engine will not have to register it before playing the sample.
  func is_stream_registered_as_sample(stream: AudioStream) -> bool: pass

  ## Locks the audio driver's main loop.
  func lock() -> void: pass

  ## Moves the bus from index `index` to index `to_index`.
  func move_bus(index: int, to_index: int) -> void: pass

  ## Forces the registration of a stream as a sample.
  func register_stream_as_sample(stream: AudioStream) -> void: pass

  ## Removes the bus at index `index`.
  func remove_bus(index: int) -> void: pass

  ## Removes the effect at index `effect_idx` from the bus at index `bus_idx`.
  func remove_bus_effect(bus_idx: int, effect_idx: int) -> void: pass

  ## If `true`, the bus at index `bus_idx` is bypassing effects.
  func set_bus_bypass_effects(bus_idx: int, enable: bool) -> void: pass

  ## If `true`, the effect at index `effect_idx` on the bus at index `bus_idx` is enabled.
  func set_bus_effect_enabled(bus_idx: int, effect_idx: int, enabled: bool) -> void: pass

  ## Overwrites the currently used `AudioBusLayout`.
  func set_bus_layout(bus_layout: AudioBusLayout) -> void: pass

  ## If `true`, the bus at index `bus_idx` is muted.
  func set_bus_mute(bus_idx: int, enable: bool) -> void: pass

  ## Sets the name of the bus at index `bus_idx` to `name`.
  func set_bus_name(bus_idx: int, name: String) -> void: pass

  ## Connects the output of the bus at `bus_idx` to the bus named `send`.
  func set_bus_send(bus_idx: int, send: StringName) -> void: pass

  ## If `true`, the bus at index `bus_idx` is in solo mode.
  func set_bus_solo(bus_idx: int, enable: bool) -> void: pass

  ## Sets the volume in decibels of the bus at index `bus_idx` to `volume_db`.
  func set_bus_volume_db(bus_idx: int, volume_db: float) -> void: pass

  ## Sets the volume as a linear value of the bus at index `bus_idx` to `volume_linear`.
  func set_bus_volume_linear(bus_idx: int, volume_linear: float) -> void: pass

  ## If set to `true`, all instances of `AudioStreamPlayback` will call `AudioStreamPlayback._tag_used_streams` every mix step.
  func set_enable_tagging_used_audio_streams(enable: bool) -> void: pass

  ## If `active` is `true`, starts the microphone input stream specified by `input_device` or returns an error if it failed.
  func set_input_device_active(active: bool) -> int: pass

  ## Swaps the position of two effects in bus `bus_idx`.
  func swap_bus_effects(bus_idx: int, effect_idx: int, by_effect_idx: int) -> void: pass

  ## Unlocks the audio driver's main loop. (After locking it, you should always unlock it.)
  func unlock() -> void: pass

  ## Emitted when an audio bus is added, deleted, or moved.
  signal bus_layout_changed()

  ## Emitted when the audio bus at `bus_index` is renamed from `old_name` to `new_name`.
  signal bus_renamed(bus_index: int, old_name: StringName, new_name: StringName)

  ## Number of available audio buses.
  var bus_count: int

  ## Name of the current device for audio input (see `get_input_device_list`). On systems with multiple audio inputs (such as analog, USB and HDMI audio), this can be used to select the audio input device. The value `"Default"` will record audio on the system-wide default audio input. If an invalid device name is set, the value will be reverted back to `"Default"`.
  var input_device: String

  ## Name of the current device for audio output (see `get_output_device_list`). On systems with multiple audio outputs (such as analog, USB and HDMI audio), this can be used to select the audio output device. The value `"Default"` will play audio on the system-wide default audio output. If an invalid device name is set, the value will be reverted back to `"Default"`.
  var output_device: String

  ## Scales the rate at which audio is played (i.e. setting it to `0.5` will make the audio be played at half its speed). See also `Engine.time_scale` to affect the general simulation speed, which is independent from `AudioServer.playback_speed_scale`.
  var playback_speed_scale: float

  ## Two or fewer speakers were detected.
  const SPEAKER_MODE_STEREO = 0

  ## A 3.1 channel surround setup was detected.
  const SPEAKER_SURROUND_31 = 1

  ## A 5.1 channel surround setup was detected.
  const SPEAKER_SURROUND_51 = 2

  ## A 7.1 channel surround setup was detected.
  const SPEAKER_SURROUND_71 = 3

  ## The playback will be considered of the type declared at [member ProjectSettings.audio/general/default_playback_type].
  const PLAYBACK_TYPE_DEFAULT = 0

  ## Force the playback to be considered as a stream.
  const PLAYBACK_TYPE_STREAM = 1

  ## Force the playback to be considered as a sample. This can provide lower latency and more stable playback (with less risk of audio crackling), at the cost of having less flexibility.
  const PLAYBACK_TYPE_SAMPLE = 2

  ## Represents the size of the `PlaybackType` enum.
  const PLAYBACK_TYPE_MAX = 3
