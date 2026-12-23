## Playback class used for `AudioStreamSynchronized`.
class AudioStreamPlaybackSynchronized extends AudioStreamPlayback:

  ## Returns the playback of a sub-stream, by index.
  func get_playback(stream_index: int) -> AudioStreamPlayback: pass
