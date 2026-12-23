"""
Python bindings to the Zstandard (zstd) compression library (RFC-8878).
"""

zstd_version_info: tuple[int, int, int]
"""
Access `compression.zstd.zstd_version_info` as a `tuple[int, int, int]` value after importing `compression.zstd`.
"""

COMPRESSION_LEVEL_DEFAULT: _zstd.ZSTD_CLEVEL_DEFAULT
"""
Declared as `COMPRESSION_LEVEL_DEFAULT = _zstd.ZSTD_CLEVEL_DEFAULT`. Use the symbolic name because values can differ between platforms or releases.
"""

class FrameInfo:
  """
  Information about a Zstandard frame.
  """

  decompressed_size: int
  """
  The size of the decompressed contents of the frame.
  """

  dictionary_id: int
  """
  An integer representing the Zstandard dictionary ID needed for decompressing the frame. `0` means the dictionary ID was not recorded in the frame header. This may mean that a Zstandard dictionary is not needed, or that the ID of a required dictionary was not recorded.
  """

def get_frame_info(frame_buffer: ReadableBuffer) -> FrameInfo:
  """
  Get Zstandard frame information from a frame header.
  """
  ...

def train_dict(samples: Iterable[ReadableBuffer], dict_size: int) -> ZstdDict:
  """
  Return a ZstdDict representing a trained Zstandard dictionary.
  """
  ...

def finalize_dict(zstd_dict: ZstdDict, /, samples: Iterable[ReadableBuffer], dict_size: int, level: int) -> ZstdDict:
  """
  Return a ZstdDict representing a finalized Zstandard dictionary.
  """
  ...

def compress(data: ReadableBuffer, level: int | None=None, options: Mapping[int, int] | None=None, zstd_dict: ZstdDict | tuple[ZstdDict, int] | None=None) -> bytes:
  """
  Return Zstandard compressed *data* as bytes.
  """
  ...

def decompress(data: ReadableBuffer, zstd_dict: ZstdDict | tuple[ZstdDict, int] | None=None, options: Mapping[int, int] | None=None) -> bytes:
  """
  Decompress one or more frames of Zstandard compressed *data*.
  """
  ...

class CompressionParameter:
  """
  Compression parameters.
  """

  compression_level: _zstd.ZSTD_c_compressionLevel
  """
  Declared as `compression_level = _zstd.ZSTD_c_compressionLevel`.
  """

  window_log: _zstd.ZSTD_c_windowLog
  """
  Declared as `window_log = _zstd.ZSTD_c_windowLog`.
  """

  hash_log: _zstd.ZSTD_c_hashLog
  """
  Declared as `hash_log = _zstd.ZSTD_c_hashLog`.
  """

  chain_log: _zstd.ZSTD_c_chainLog
  """
  Declared as `chain_log = _zstd.ZSTD_c_chainLog`.
  """

  search_log: _zstd.ZSTD_c_searchLog
  """
  Declared as `search_log = _zstd.ZSTD_c_searchLog`.
  """

  min_match: _zstd.ZSTD_c_minMatch
  """
  Declared as `min_match = _zstd.ZSTD_c_minMatch`.
  """

  target_length: _zstd.ZSTD_c_targetLength
  """
  Declared as `target_length = _zstd.ZSTD_c_targetLength`.
  """

  strategy: _zstd.ZSTD_c_strategy
  """
  Declared as `strategy = _zstd.ZSTD_c_strategy`.
  """

  enable_long_distance_matching: _zstd.ZSTD_c_enableLongDistanceMatching
  """
  Declared as `enable_long_distance_matching = _zstd.ZSTD_c_enableLongDistanceMatching`.
  """

  ldm_hash_log: _zstd.ZSTD_c_ldmHashLog
  """
  Declared as `ldm_hash_log = _zstd.ZSTD_c_ldmHashLog`.
  """

  ldm_min_match: _zstd.ZSTD_c_ldmMinMatch
  """
  Declared as `ldm_min_match = _zstd.ZSTD_c_ldmMinMatch`.
  """

  ldm_bucket_size_log: _zstd.ZSTD_c_ldmBucketSizeLog
  """
  Declared as `ldm_bucket_size_log = _zstd.ZSTD_c_ldmBucketSizeLog`.
  """

  ldm_hash_rate_log: _zstd.ZSTD_c_ldmHashRateLog
  """
  Declared as `ldm_hash_rate_log = _zstd.ZSTD_c_ldmHashRateLog`.
  """

  content_size_flag: _zstd.ZSTD_c_contentSizeFlag
  """
  Declared as `content_size_flag = _zstd.ZSTD_c_contentSizeFlag`.
  """

  checksum_flag: _zstd.ZSTD_c_checksumFlag
  """
  Declared as `checksum_flag = _zstd.ZSTD_c_checksumFlag`.
  """

  dict_id_flag: _zstd.ZSTD_c_dictIDFlag
  """
  Declared as `dict_id_flag = _zstd.ZSTD_c_dictIDFlag`.
  """

  nb_workers: _zstd.ZSTD_c_nbWorkers
  """
  Declared as `nb_workers = _zstd.ZSTD_c_nbWorkers`.
  """

  job_size: _zstd.ZSTD_c_jobSize
  """
  Declared as `job_size = _zstd.ZSTD_c_jobSize`.
  """

  overlap_log: _zstd.ZSTD_c_overlapLog
  """
  Declared as `overlap_log = _zstd.ZSTD_c_overlapLog`.
  """

  def bounds(self) -> tuple[int, int]:
    """
    Return the (lower, upper) int bounds of a compression parameter.
    """
    ...

class DecompressionParameter:
  """
  Decompression parameters.
  """

  window_log_max: _zstd.ZSTD_d_windowLogMax
  """
  Declared as `window_log_max = _zstd.ZSTD_d_windowLogMax`.
  """

  def bounds(self) -> tuple[int, int]:
    """
    Return the (lower, upper) int bounds of a decompression parameter.
    """
    ...

class Strategy:
  """
  Compression strategies, listed from fastest to strongest.
  """

  fast: _zstd.ZSTD_fast
  """
  Declared as `fast = _zstd.ZSTD_fast`.
  """

  dfast: _zstd.ZSTD_dfast
  """
  Declared as `dfast = _zstd.ZSTD_dfast`.
  """

  greedy: _zstd.ZSTD_greedy
  """
  Declared as `greedy = _zstd.ZSTD_greedy`.
  """

  lazy: _zstd.ZSTD_lazy
  """
  Declared as `lazy = _zstd.ZSTD_lazy`.
  """

  lazy2: _zstd.ZSTD_lazy2
  """
  Declared as `lazy2 = _zstd.ZSTD_lazy2`.
  """

  btlazy2: _zstd.ZSTD_btlazy2
  """
  Declared as `btlazy2 = _zstd.ZSTD_btlazy2`.
  """

  btopt: _zstd.ZSTD_btopt
  """
  Declared as `btopt = _zstd.ZSTD_btopt`.
  """

  btultra: _zstd.ZSTD_btultra
  """
  Declared as `btultra = _zstd.ZSTD_btultra`.
  """

  btultra2: _zstd.ZSTD_btultra2
  """
  Declared as `btultra2 = _zstd.ZSTD_btultra2`.
  """
