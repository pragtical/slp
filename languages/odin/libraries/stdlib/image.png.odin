import "core:image/png"

// Use `import "core:image/png"` for PNG support. The module provides `append_chunk`, `chrm`, `chunk_destroy` and `chunk_encoded_size`.
package png

  // Deep-copies `src` with `allocator` and appends it to `list`
  append_chunk :: proc(list: ^[dynamic]image.PNG_Chunk, src: image.PNG_Chunk, allocator := context.allocator) -> (err: Error)

  // Decodes a `cHRM` chunk to CIE 1931 chromaticity coordinates
  chrm :: proc(c: image.PNG_Chunk) -> (res: cHRM, ok: bool)

  // Frees `chunk.data` allocated by `make_*` or `copy_chunk`
  chunk_destroy :: proc(chunk: Chunk, allocator := context.allocator)

  // Returns the total on-wire byte length of a PNG chunk (header + payload + CRC)
  chunk_encoded_size :: proc(payload_len: int) -> int

  // Returns a 4-byte ASCII string view over the chunk type stored in `type^`
  chunk_type_to_name :: proc(type: ^image.PNG_Chunk_Type) -> string

  // Frees `chunk.data` for every chunk in `chunks`
  chunks_destroy :: proc(chunks: []Chunk, allocator := context.allocator)

  // Decodes a PNG Third Edition `cICP` coding-independent code points chunk
  cicp :: proc(c: image.PNG_Chunk) -> (res: cICP, ok: bool)

  // Decodes a PNG Third Edition `cLLI` content light level information chunk
  clli :: proc(c: image.PNG_Chunk) -> (res: cLLI, ok: bool)

  // Resolves the effective color space and HDR metadata from `info.chunks`
  color_info :: proc(info: ^image.PNG_Info, allocator := context.allocator) -> (res: Color_Info, ok: bool)

  // Frees any `iCCP` profile owned by a `Color_Info` returned by `color_info`
  color_info_destroy :: proc(ci: Color_Info, allocator := context.allocator)

  // Returns a deep copy of `src` with its payload allocated using `allocator`
  copy_chunk :: proc(src: image.PNG_Chunk, allocator := context.allocator) -> (dest: image.PNG_Chunk, err: Error)

  // Decodes a `tIME` chunk to a `core:time.Time` in UTC
  core_time :: proc(c: image.PNG_Chunk) -> (t: coretime.Time, ok: bool)

  // Defilters inflated `IDAT` scanlines into `img.pixels`, deinterlacing Adam7 and byte-swapping 16-bit samples
  defilter :: proc(img: ^Image, filter_bytes: []u8, header: ^image.PNG_IHDR, options: Options) -> (err: Error)

  // Defilters 16-bit PNG scanlines from `params.src` into `params.dest` without endian swapping
  defilter_16 :: proc(params: ^Filter_Params) -> bool

  // Defilters 8-bit PNG scanlines from `params.src` into `params.dest`
  defilter_8 :: proc(params: ^Filter_Params) -> (ok: bool)

  // Defilters 1-, 2-, or 4-bit single-channel PNG scanlines into 1-byte-per-pixel output in `params.dest`
  defilter_less_than_8 :: proc(params: ^Filter_Params) -> bool

  // Frees a PNG `Image`, its pixels, and any attached `PNG_Info` chunks
  destroy :: proc(img: ^Image)

  // Validates an `eXIf` chunk's byte-order header (`MM` or `II`) and returns a view aliasing `c.data`
  exif :: proc(c: image.PNG_Chunk) -> (res: image.Exif, ok: bool)

  // Chooses the `Row_Filter` with the smallest sum of signed byte magnitudes for `current`
  filter_choose :: proc(current, prev: []u8, bytes_per_pixel: int) -> (best: Row_Filter)

  // Applies a single PNG `Row_Filter` to `current` against `prev`, writing the filter byte and row into `dest`
  filter_row :: proc(dest, current, prev: []u8, bytes_per_pixel: int, filter: Row_Filter) -> (ok: bool)

  // Computes the sum of signed byte magnitudes for every `Row_Filter` on `current`
  filter_row_costs :: proc(current, prev: []u8, bytes_per_pixel: int) -> (costs: [Row_Filter]u32, ok: bool)

  // Filters packed byte-aligned scanlines into `filtered`, prefixing each row with its filter byte
  filter_scanlines :: proc(filtered, scanlines: []u8, width, height, bytes_per_pixel: int, filter: Filter_Strategy, allocator := context.allocator) -> (err: Error)

  // Writes a chunk's length, type, and CRC-32 around payload bytes already written in `buf`
  finish_chunk :: proc(buf: []u8, offset, length: int, type: image.PNG_Chunk_Type) -> (ok: bool)

  // Decodes a `gAMA` chunk to a floating-point gamma value
  gamma :: proc(c: image.PNG_Chunk) -> (res: f32, ok: bool)

  // Decodes an `hIST` palette-histogram chunk to native-endian `u16` frequencies
  hist :: proc(c: image.PNG_Chunk) -> (res: hIST, ok: bool)

  // Decodes an `iCCP` chunk, inflating its zlib-compressed ICC profile
  iccp :: proc(c: image.PNG_Chunk, allocator := context.allocator) -> (res: iCCP, ok: bool)

  // Frees the name and profile buffer of an `iCCP` returned by `iccp`
  iccp_destroy :: proc(i: iCCP, allocator := context.allocator)

  // Decodes a PNG image from an in-memory byte slice
  load_from_bytes :: proc(data: []byte, options := Options{}, allocator := context.allocator) -> (img: ^Image, err: Error)

  // Decodes a PNG image from a `compress.Context`
  load_from_context :: proc(ctx: ^compress.Context, options := Options{}, allocator := context.allocator) -> (img: ^Image, err: Error)

  // Loads a PNG image from a file
  load_from_file :: proc(filename: string, options := Options{}, allocator := context.allocator, vfs: ^os.File = nil) -> (img: ^Image, err: Error)

  // Builds a `bKGD` chunk holding a greyscale background sample
  make_bkgd_gray :: proc(gray: u16, allocator := context.allocator) -> (chunk: Chunk, err: Error)

  // Builds a `bKGD` chunk referencing a palette index
  make_bkgd_palette :: proc(index: u8, allocator := context.allocator) -> (chunk: Chunk, err: Error)

  // Builds a `bKGD` chunk holding an RGB background sample
  make_bkgd_rgb :: proc(rgb: [3]u16, allocator := context.allocator) -> (chunk: Chunk, err: Error)

  // Builds a `cHRM` primary-chromaticities chunk, scaling coordinates by 100,000
  make_chrm :: proc(value: cHRM, allocator := context.allocator) -> (chunk: Chunk, err: Error)

  // Builds a `Chunk` with a copied payload, length header, and computed CRC-32
  make_chunk :: proc(type: image.PNG_Chunk_Type, data: []u8, allocator := context.allocator) -> (chunk: Chunk, err: Error)

  // Builds a PNG Third Edition `cICP` coding-independent code points chunk
  make_cicp :: proc(value: cICP, allocator := context.allocator) -> (chunk: Chunk, err: Error)

  // Builds a PNG Third Edition `cLLI` content light level information chunk
  make_clli :: proc(value: cLLI, allocator := context.allocator) -> (chunk: Chunk, err: Error)

  // Builds an `eXIf` chunk from raw Exif bytes, validating the byte-order header (`MM` or `II`)
  make_exif :: proc(data: []u8, allocator := context.allocator) -> (chunk: Chunk, err: Error)

  // Builds a `gAMA` chunk from a floating-point gamma value, scaled by 100,000
  make_gamma :: proc(value: f32, allocator := context.allocator) -> (chunk: Chunk, err: Error)

  // Builds an `hIST` palette-histogram chunk from 1..=256 entry frequencies
  make_hist :: proc(entries: []u16, allocator := context.allocator) -> (chunk: Chunk, err: Error)

  // Builds an `iCCP` chunk, zlib-compressing `profile`
  make_iccp :: proc(name: string, profile: []u8, level := DEFAULT_LEVEL, allocator := context.allocator) -> (chunk: Chunk, err: Error)

  // Builds an international UTF-8 `iTXt` chunk, optionally zlib-compressing `value.text`
  make_itxt :: proc(value: Text, compressed := false, level := DEFAULT_LEVEL, allocator := context.allocator) -> (chunk: Chunk, err: Error)

  // Builds a PNG Third Edition `mDCV` mastering-display color volume chunk
  make_mdcv :: proc(value: mDCV, allocator := context.allocator) -> (chunk: Chunk, err: Error)

  // Builds a `pHYs` physical pixel dimensions chunk
  make_phys :: proc(value: pHYs, allocator := context.allocator) -> (chunk: Chunk, err: Error)

  // Builds a `PLTE` palette chunk from 1..=256 RGB entries
  make_plte :: proc(entries: []PLTE_Entry, allocator := context.allocator) -> (chunk: Chunk, err: Error)

  // Builds an `sBIT` significant-bits chunk
  make_sbit :: proc(bits: []u8, allocator := context.allocator) -> (chunk: Chunk, err: Error)

  // Builds an `sPLT` suggested-palette chunk
  make_splt :: proc(value: sPLT, allocator := context.allocator) -> (chunk: Chunk, err: Error)

  // Builds an `sRGB` chunk for a standard sRGB rendering intent
  make_srgb :: proc(intent: sRGB_Rendering_Intent, allocator := context.allocator) -> (chunk: Chunk, err: Error)

  // Builds an uncompressed Latin-1 `tEXt` chunk
  make_text :: proc(keyword, value: string, allocator := context.allocator) -> (chunk: Chunk, err: Error)

  // Builds a `tIME` chunk from a UTC `core:time.Time`
  make_time_core :: proc(value: coretime.Time, allocator := context.allocator) -> (chunk: Chunk, err: Error)

  // Builds a `tIME` chunk from raw UTC calendar fields
  make_time_raw :: proc(value: tIME, allocator := context.allocator) -> (chunk: Chunk, err: Error)

  // Builds a `tRNS` chunk holding a single transparent greyscale sample key
  make_trns_gray :: proc(gray: u16, allocator := context.allocator) -> (chunk: Chunk, err: Error)

  // Builds a `tRNS` chunk of per-entry alpha values for a paletted image
  make_trns_palette :: proc(alphas: []u8, allocator := context.allocator) -> (chunk: Chunk, err: Error)

  // Builds a `tRNS` chunk holding a single transparent RGB sample key
  make_trns_rgb :: proc(rgb: [3]u16, allocator := context.allocator) -> (chunk: Chunk, err: Error)

  // Builds a zlib-compressed Latin-1 `zTXt` chunk
  make_ztxt :: proc(keyword, value: string, level := DEFAULT_LEVEL, allocator := context.allocator) -> (chunk: Chunk, err: Error)

  // Decodes a PNG Third Edition `mDCV` mastering-display color volume chunk
  mdcv :: proc(c: image.PNG_Chunk) -> (res: mDCV, ok: bool)

  // Decodes a `pHYs` chunk to pixel-per-unit dimensions
  phys :: proc(c: image.PNG_Chunk) -> (res: pHYs, ok: bool)

  // Converts a `pHYs` chunk's pixels-per-meter values into horizontal and vertical DPI
  phys_to_dpi :: proc(p: pHYs) -> (x_dpi, y_dpi: f32)

  // Decodes a `PLTE` chunk into a fixed-capacity `PLTE` table
  plte :: proc(c: image.PNG_Chunk) -> (res: PLTE, ok: bool)

  // Reads a chunk via `read_chunk`, turning a CRC mismatch on an ancillary chunk into `skip = true` when `skip_corrupt` is set
  read_ancillary_chunk :: proc(ctx: ^compress.Context, type: image.PNG_Chunk_Type, skip_corrupt := true, allocator := context.temp_allocator, loc := #caller_location) -> (chunk: image.PNG_Chunk, skip: bool, err: Error)

  // Reads one PNG chunk from `ctx` and verifies its CRC-32
  read_chunk :: proc(ctx: ^compress.Context, allocator := context.temp_allocator, loc := #caller_location) -> (chunk: image.PNG_Chunk, err: Error)

  // Reads and validates a 13-byte `IHDR` chunk from `ctx`
  read_header :: proc(ctx: ^compress.Context, allocator := context.temp_allocator) -> (image.PNG_IHDR, Error)

  // Encodes an `Image` as PNG and writes it to a file
  save_to_file :: proc(output: string, img: ^Image, options := Options{}, level := DEFAULT_LEVEL, filter := Filter_Strategy.Adaptive, save_options := Save_Options{}, allocator := context.allocator, vfs: ^os.File = nil) -> (err: Error)

  // Decodes an `sBIT` chunk to per-channel significant bit counts
  sbit :: proc(c: image.PNG_Chunk) -> (res: [4]u8, ok: bool)

  // Decodes an `sPLT` suggested-palette chunk
  splt :: proc(c: image.PNG_Chunk, allocator := context.allocator) -> (res: sPLT, ok: bool)

  // Frees `s.name` allocated by `splt`
  splt_destroy :: proc(s: sPLT, allocator := context.allocator)

  // Decodes an `sRGB` chunk to its rendering intent
  srgb :: proc(c: image.PNG_Chunk) -> (res: sRGB, ok: bool)

  // Byte-swaps native-endian `u16` samples from `src` into big-endian `u16be` samples in `dest`
  swap_16bit_to_be :: proc(dest, src: []u8)

  // Decodes a `tEXt`, `zTXt`, or `iTXt` chunk into a `Text` struct, inflating compressed payloads
  text :: proc(c: image.PNG_Chunk) -> (res: Text, ok: bool)

  // Frees all strings inside a `Text` returned by `text` using `context.allocator`
  text_destroy :: proc(text: Text)

  // Decodes a `tIME` chunk to raw UTC calendar fields
  time :: proc(c: image.PNG_Chunk) -> (res: tIME, ok: bool)

  // Copies `data` into `buf` at `offset` and writes the chunk header and CRC-32
  write_chunk :: proc(buf: []u8, offset: int, type: image.PNG_Chunk_Type, data: []u8) -> (next_offset: int)
