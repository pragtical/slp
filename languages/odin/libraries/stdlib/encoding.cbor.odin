import "core:encoding/cbor"


// Encodes and decodes types from/into [[ RFC 8949; https://www.rfc-editor.org/rfc/rfc8949.html ]] compatible `CBOR` binary.
package encoding_cbor

  // Reads a CBOR value from the given decoder. See docs on the proc group `decode` for more information.
  decode_from_decoder :: proc(d: Decoder, allocator := context.allocator, loc := #caller_location) -> (v: Value, err: Decode_Error)

  // Reads a CBOR value from the given reader. See docs on the proc group `decode` for more information.
  decode_from_reader :: proc(r: io.Reader, flags: Decoder_Flags = {}, allocator := context.allocator, loc := #caller_location) -> (v: Value, err: Decode_Error)

  // Decodes the given string as CBOR. See docs on the proc group `decode` for more information.
  decode_from_string :: proc(s: string, flags: Decoder_Flags = {}, allocator := context.allocator, loc := #caller_location) -> (v: Value, err: Decode_Error)

  // Recursively frees all memory allocated when decoding the passed value.
  destroy :: proc(val: Value, allocator := context.allocator)

  // Encodes the CBOR value into binary CBOR written to the given builder. See the docs on the proc group `encode_into` for more info.
  encode_into_builder :: proc(b: ^strings.Builder, v: Value, flags := ENCODE_SMALL, temp_allocator := context.temp_allocator, loc := #caller_location) -> Encode_Error

  // Encodes the CBOR value into binary CBOR allocated on the given allocator. See the docs on the proc group `encode_into` for more info.
  encode_into_bytes :: proc(v: Value, flags := ENCODE_SMALL, allocator := context.allocator, temp_allocator := context.temp_allocator, loc := #caller_location) -> (data: []byte, err: Encode_Error)

  // Encodes the CBOR value into binary CBOR written to the given encoder. See the docs on the proc group `encode_into` for more info.
  encode_into_encoder :: proc(e: Encoder, v: Value, loc := #caller_location) -> Encode_Error

  // Encodes the CBOR value into binary CBOR written to the given writer. See the docs on the proc group `encode_into` for more info.
  encode_into_writer :: proc(w: io.Writer, v: Value, flags := ENCODE_SMALL, temp_allocator := context.temp_allocator, loc := #caller_location) -> Encode_Error
  // Encode the supplied data as encoding.cbor. Inspect `err` before consuming the other returned values.
  encode_stream_begin :: proc(w: io.Writer, major: Major) -> (err: io.Error)
  // Encode the supplied data as encoding.cbor.
  encode_stream_end :: proc(w: io.Writer) -> io.Error
  // Encode the supplied data as encoding.cbor.
  encode_stream_map_entry :: proc(e: Encoder, key: Value, val: Value) -> Encode_Error

  // Converts from JSON to CBOR.
  from_json :: proc(val: json.Value, allocator := context.allocator) -> (Value, mem.Allocator_Error)

  // Marshals the given value into a CBOR byte stream written to the given builder. See docs on the `marshal_into` proc group for more info.
  marshal_into_builder :: proc(b: ^strings.Builder, v: any, flags := ENCODE_SMALL, temp_allocator := context.temp_allocator) -> Marshal_Error

  // Marshals the given value into a CBOR byte stream (allocated using the given allocator). See docs on the `marshal_into` proc group for more info.
  marshal_into_bytes :: proc(v: any, flags := ENCODE_SMALL, allocator := context.allocator, temp_allocator := context.temp_allocator, loc := #caller_location) -> (bytes: []byte, err: Marshal_Error)

  // Marshals the given value into a CBOR byte stream written to the given encoder. See docs on the `marshal_into` proc group for more info.
  marshal_into_encoder :: proc(e: Encoder, v: any) -> (err: Marshal_Error)

  // Marshals the given value into a CBOR byte stream written to the given writer. See docs on the `marshal_into` proc group for more info.
  marshal_into_writer :: proc(w: io.Writer, v: any, flags := ENCODE_SMALL, temp_allocator := context.temp_allocator) -> Marshal_Error

  // Register a custom tag implementation to be used when marshalling that tag number or marshalling a field with the struct tag `cbor_tag:"nr"`.
  tag_register_number :: proc(impl: Tag_Implementation, nr: Tag_Number, id: string)

  // Register a custom tag implementation to be used when marshalling that type and unmarshalling that tag number.
  tag_register_type :: proc(impl: Tag_Implementation, nr: Tag_Number, type: typeid)

  // Registers tags that have implementations provided by this package. This is done by default and can be controlled with the `CBOR_INITIALIZE_DEFAULT_TAGS` define.
  tags_register_defaults :: proc()

  // Turns the given CBOR value into a human-readable string. See docs on the proc group `to_diagnostic_format` for more info.
  to_diagnostic_format_string :: proc(val: Value, padding := 0, allocator := context.allocator, loc := #caller_location) -> (string, mem.Allocator_Error)

  // Writes the given CBOR value into the writer as human-readable text. See docs on the proc group `to_diagnostic_format` for more info.
  to_diagnostic_format_writer :: proc(w: io.Writer, val: Value, padding := 0) -> io.Error

  // Converts from CBOR to JSON, as RFC 8949 section 6.1 advises.
  to_json :: proc(val: Value, allocator := context.allocator) -> (json.Value, mem.Allocator_Error)

  // Unmarshals from a slice of bytes, see docs on the proc group `Unmarshal` for more info.
  unmarshal_from_bytes :: proc(bytes: []byte, ptr: ^$T, flags := Decoder_Flags{}, allocator := context.allocator, temp_allocator := context.temp_allocator, loc := #caller_location) -> (err: Unmarshal_Error)
  // Unmarshal from decoder for `encoding.cbor`. Updates `d.max_pre_alloc`. [Source](https://github.com/odin-lang/Odin/blob/master/core/encoding/cbor/unmarshal.odin#L54)
  unmarshal_from_decoder :: proc(d: Decoder, ptr: ^$T, allocator := context.allocator, temp_allocator := context.temp_allocator, loc := #caller_location) -> (err: Unmarshal_Error)
  // Unmarshal from reader for `encoding.cbor`. [Source](https://github.com/odin-lang/Odin/blob/master/core/encoding/cbor/unmarshal.odin#L38)
  unmarshal_from_reader :: proc(r: io.Reader, ptr: ^$T, flags := Decoder_Flags{}, allocator := context.allocator, temp_allocator := context.temp_allocator, loc := #caller_location) -> (err: Unmarshal_Error)

  // Unmarshals from a string, see docs on the proc group `Unmarshal` for more info.
  unmarshal_from_string :: proc(s: string, ptr: ^$T, flags := Decoder_Flags{}, allocator := context.allocator, temp_allocator := context.temp_allocator, loc := #caller_location) -> (err: Unmarshal_Error)
