## Playback component of `AudioStreamInteractive`.
class AudioStreamPlaybackInteractive extends AudioStreamPlayback:

  ## Return the index of the currently playing clip. You can use this to get the name of the currently playing clip with `AudioStreamInteractive.get_clip_name`.
  func get_current_clip_index() -> int: pass

  ## Switch to a clip (by index).
  func switch_to_clip(clip_index: int) -> void: pass

  ## Switch to a clip (by name).
  func switch_to_clip_by_name(clip_name: StringName) -> void: pass
