## Stream that can be fitted with sub-streams, which will be played in-sync.
class AudioStreamSynchronized extends AudioStream:

  ## Get one of the synchronized streams, by index.
  func get_sync_stream(stream_index: int) -> AudioStream: pass

  ## Get the volume of one of the synchronized streams, by index.
  func get_sync_stream_volume(stream_index: int) -> float: pass

  ## Set one of the synchronized streams, by index.
  func set_sync_stream(stream_index: int, audio_stream: AudioStream) -> void: pass

  ## Set the volume of one of the synchronized streams, by index.
  func set_sync_stream_volume(stream_index: int, volume_db: float) -> void: pass

  ## Set the total amount of streams that will be played back synchronized.
  var stream_count: int

  ## Maximum amount of streams that can be synchronized.
  const MAX_STREAMS = 32
