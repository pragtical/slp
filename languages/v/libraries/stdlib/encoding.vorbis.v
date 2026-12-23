// This module is a thin wrapper around stb_vorbis, which is a public domain Ogg Vorbis audio decoder, originally written by Sean Barrett.
module vorbis
  // Select one of the vorbis error code alternatives in `encoding.vorbis`. Use the named variants when matching a value.
  pub enum VorbisErrorCode

  // free frees all the resources allocated for the decoded song
  pub fn (s DecodedSong) free()

  // decode_file completely decodes the given file from `path` in memory.
  // NOTE: for bigger songs, the memory usage may be disproportionate, since vorbis/ogg songs
  // are usually highly compressed with a lossy encoder.
  pub fn decode_file(path string) !DecodedSong

  // decode_memory completely decodes the given encoded memory block that is pointed by `ptr`.
  // NOTE: for bigger songs, the memory usage may be disproportionate. Consider using decoding while
  // playing instead, which can conserve the used RAM, at the cost of slightly higher CPU usage.
  pub fn decode_memory(ptr &u8, len i32) !DecodedSong

  // wrapper_version returns the version of stb_vorbis.c, that this module wraps.
  pub fn wrapper_version() string
  // Represents c in `encoding.vorbis`. Inspect `alloc_buffer`, `alloc_buffer_length_in_bytes` and `channels` on an instance.
  pub struct C {
  pub:
    // Alloc buffer referenced by `C`. Ensure the referenced value remains valid while this field is in use.
    alloc_buffer &char
    // Alloc buffer length in for `C` in bytes.
    alloc_buffer_length_in_bytes i32
    // Channels of `C`.
    channels i32
    // Maximum frame size tracked by `C`.
    max_frame_size i32
    // Number of audio samples per second per channel. Divide the sample count by this rate to obtain time in seconds.
    sample_rate u32
    // Setup memory required of `C`.
    setup_memory_required u32
    // Setup temp memory required of `C`.
    setup_temp_memory_required u32
  }

  // DecodedSong contains the information about a fully decoded song, that was loaded either by decode_file/1 or by decode_memory/1 .
  pub struct DecodedSong {
  pub:
    // Channels of `DecodedSong`. Returned by `vorbis.decode_file()` and `vorbis.decode_memory()`.
    channels i32
    // Data referenced by `DecodedSong`. Ensure the referenced value remains valid while this field is in use. Defaults to `unsafe { nil }`. Used by `free()`.
    data &i16
    // Path of `DecodedSong`. Used by `free()`.
    path string
    // Sample length of `DecodedSong`. Returned by `vorbis.decode_file()` and `vorbis.decode_memory()`.
    sample_len i32
    // Number of audio samples per second per channel. Divide the sample count by this rate to obtain time in seconds. Returned by `vorbis.decode_file()` and `vorbis.decode_memory()`.
    sample_rate i32
  }
