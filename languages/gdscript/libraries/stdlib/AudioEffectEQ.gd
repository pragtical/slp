## Base class for audio equalizers (EQ). Gives you control over frequencies.
class AudioEffectEQ extends AudioEffect:

  ## Returns the number of bands of the equalizer.
  func get_band_count() -> int: pass

  ## Returns the band's gain at the specified index, in dB.
  func get_band_gain_db(band_idx: int) -> float: pass

  ## Sets band's gain at the specified index, in dB.
  func set_band_gain_db(band_idx: int, volume_db: float) -> void: pass
