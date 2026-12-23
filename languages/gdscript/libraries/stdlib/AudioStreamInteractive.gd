## Audio stream that can playback music interactively, combining clips and a transition table.
class AudioStreamInteractive extends AudioStream:

  ## Add a transition between two clips. Provide the indices of the source and destination clips, or use the `CLIP_ANY` constant to indicate that transition happens to/from any clip to this one.
  func add_transition(from_clip: int, to_clip: int, from_time: int, to_time: int, fade_mode: int, fade_beats: float, use_filler_clip: bool = false, filler_clip: int = -1, hold_previous: bool = false) -> void: pass

  ## Erase a transition by providing `from_clip` and `to_clip` clip indices. `CLIP_ANY` can be used for either argument or both.
  func erase_transition(from_clip: int, to_clip: int) -> void: pass

  ## Return whether a clip has auto-advance enabled. See `set_clip_auto_advance`.
  func get_clip_auto_advance(clip_index: int) -> int: pass

  ## Return the clip towards which the clip referenced by `clip_index` will auto-advance to.
  func get_clip_auto_advance_next_clip(clip_index: int) -> int: pass

  ## Return the name of a clip.
  func get_clip_name(clip_index: int) -> StringName: pass

  ## Return the `AudioStream` associated with a clip.
  func get_clip_stream(clip_index: int) -> AudioStream: pass

  ## Return the time (in beats) for a transition (see `add_transition`).
  func get_transition_fade_beats(from_clip: int, to_clip: int) -> float: pass

  ## Return the mode for a transition (see `add_transition`).
  func get_transition_fade_mode(from_clip: int, to_clip: int) -> int: pass

  ## Return the filler clip for a transition (see `add_transition`).
  func get_transition_filler_clip(from_clip: int, to_clip: int) -> int: pass

  ## Return the source time position for a transition (see `add_transition`).
  func get_transition_from_time(from_clip: int, to_clip: int) -> int: pass

  ## Return the list of transitions (from, to interleaved).
  func get_transition_list() -> PackedInt32Array: pass

  ## Return the destination time position for a transition (see `add_transition`).
  func get_transition_to_time(from_clip: int, to_clip: int) -> int: pass

  ## Returns `true` if a given transition exists (was added via `add_transition`).
  func has_transition(from_clip: int, to_clip: int) -> bool: pass

  ## Return whether a transition uses the hold previous functionality (see `add_transition`).
  func is_transition_holding_previous(from_clip: int, to_clip: int) -> bool: pass

  ## Return whether a transition uses the filler clip functionality (see `add_transition`).
  func is_transition_using_filler_clip(from_clip: int, to_clip: int) -> bool: pass

  ## Set whether a clip will auto-advance by changing the auto-advance mode.
  func set_clip_auto_advance(clip_index: int, mode: int) -> void: pass

  ## Set the index of the next clip towards which this clip will auto advance to when finished. If the clip being played loops, then auto-advance will be ignored.
  func set_clip_auto_advance_next_clip(clip_index: int, auto_advance_next_clip: int) -> void: pass

  ## Set the name of the current clip (for easier identification).
  func set_clip_name(clip_index: int, name: StringName) -> void: pass

  ## Set the `AudioStream` associated with the current clip.
  func set_clip_stream(clip_index: int, stream: AudioStream) -> void: pass

  ## Amount of clips contained in this interactive player.
  var clip_count: int

  ## Index of the initial clip, which will be played first when this stream is played.
  var initial_clip: int

  ## Start transition as soon as possible, don't wait for any specific time position.
  const TRANSITION_FROM_TIME_IMMEDIATE = 0

  ## Transition when the clip playback position reaches the next beat.
  const TRANSITION_FROM_TIME_NEXT_BEAT = 1

  ## Transition when the clip playback position reaches the next bar.
  const TRANSITION_FROM_TIME_NEXT_BAR = 2

  ## Transition when the current clip finished playing.
  const TRANSITION_FROM_TIME_END = 3

  ## Transition to the same position in the destination clip. This is useful when both clips have exactly the same length and the music should fade between them.
  const TRANSITION_TO_TIME_SAME_POSITION = 0

  ## Transition to the start of the destination clip.
  const TRANSITION_TO_TIME_START = 1

  ## Transition to the last played position in the destination clip, if there was a previous transition from that clip. Otherwise, plays from the start of the destination clip.
  const TRANSITION_TO_TIME_PREVIOUS_POSITION = 2

  ## Do not use fade for the transition. This is useful when transitioning from a clip-end to clip-beginning, and each clip has their begin/end.
  const FADE_DISABLED = 0

  ## Use a fade-in in the next clip, let the current clip finish.
  const FADE_IN = 1

  ## Use a fade-out in the current clip, the next clip will start by itself.
  const FADE_OUT = 2

  ## Use a cross-fade between clips.
  const FADE_CROSS = 3

  ## Use automatic fade logic depending on the transition from/to. It is recommended to use this by default.
  const FADE_AUTOMATIC = 4

  ## Disable auto-advance (default).
  const AUTO_ADVANCE_DISABLED = 0

  ## Enable auto-advance, a clip must be specified.
  const AUTO_ADVANCE_ENABLED = 1

  ## Enable auto-advance, but instead of specifying a clip, the playback will return to hold (see `add_transition`).
  const AUTO_ADVANCE_RETURN_TO_HOLD = 2

  ## This constant describes that any clip is valid for a specific transition as either source or destination.
  const CLIP_ANY = -1
