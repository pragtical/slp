## Manipulates the audio it receives for a given effect.
class AudioEffectInstance extends RefCounted:

  ## Called by the `AudioServer` to process this effect. When `_process_silence` is not overridden or it returns `false`, this method is called only when the bus is active.
  func _process(src_buffer: const AudioFrame*, r_dst_buffer: AudioFrame*, frame_count: int) -> void: pass

  ## Override this method to customize the processing behavior of this effect instance.
  func _process_silence() -> bool: pass
