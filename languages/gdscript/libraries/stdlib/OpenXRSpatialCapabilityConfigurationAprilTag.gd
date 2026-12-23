## Configuration header for April tag markers.
class OpenXRSpatialCapabilityConfigurationAprilTag extends OpenXRSpatialCapabilityConfigurationBaseHeader:

  ## Returns the components enabled by this configuration.
  func get_enabled_components() -> PackedInt64Array: pass

  ## Dictionary to use to decode April tags.
  var april_dict: int

  ## 4 by 4 bits, minimum Hamming distance between any two codes = 5, 30 codes.
  const APRIL_TAG_DICT_16H5 = 1

  ## 5 by 5 bits, minimum Hamming distance between any two codes = 9, 35 codes.
  const APRIL_TAG_DICT_25H9 = 2

  ## 6 by 6 bits, minimum Hamming distance between any two codes = 10, 2320 codes.
  const APRIL_TAG_DICT_36H10 = 3

  ## 6 by 6 bits, minimum Hamming distance between any two codes = 11, 587 codes.
  const APRIL_TAG_DICT_36H11 = 4
