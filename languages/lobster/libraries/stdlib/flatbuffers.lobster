// reads a flatbuffers field from a string at table location tablei, field vtable offset vo, and default value def. The value must be within bounds of the string. Returns the value (or default if the field was not present)
def flatbuffers.field_int64(string: string, tablei: int, vo: int, def: int) -> int:

// (see flatbuffers.field_int64)
def flatbuffers.field_int32(string: string, tablei: int, vo: int, def: int) -> int:

// (see flatbuffers.field_int64)
def flatbuffers.field_int16(string: string, tablei: int, vo: int, def: int) -> int:

// (see flatbuffers.field_int64)
def flatbuffers.field_int8(string: string, tablei: int, vo: int, def: int) -> int:

// reads a flatbuffers field from a string at table location tablei, field vtable offset vo, and default value def. The value must be within bounds of the string. Returns the value (or default if the field was not present)
def flatbuffers.field_uint64(string: string, tablei: int, vo: int, def: int) -> int:

// (see flatbuffers.field_int64)
def flatbuffers.field_uint32(string: string, tablei: int, vo: int, def: int) -> int:

// (see flatbuffers.field_int64)
def flatbuffers.field_uint16(string: string, tablei: int, vo: int, def: int) -> int:

// (see flatbuffers.field_int64)
def flatbuffers.field_uint8(string: string, tablei: int, vo: int, def: int) -> int:

// (see flatbuffers.field_int64)
def flatbuffers.field_float64(string: string, tablei: int, vo: int, def: float) -> float:

// (see flatbuffers.field_int64)
def flatbuffers.field_float32(string: string, tablei: int, vo: int, def: float) -> float:

// reads a flatbuffer string field, returns "" if not present
def flatbuffers.field_string(string: string, tablei: int, vo: int) -> string:

// reads a flatbuffer vector field length, or 0 if not present
def flatbuffers.field_vector_len(string: string, tablei: int, vo: int) -> int:

// returns a flatbuffer vector field element start, or 0 if not present
def flatbuffers.field_vector(string: string, tablei: int, vo: int) -> int:

// returns a flatbuffer table field start, or 0 if not present
def flatbuffers.field_table(string: string, tablei: int, vo: int) -> int:

// returns a flatbuffer struct field start, or 0 if not present
def flatbuffers.field_struct(string: string, tablei: int, vo: int) -> int:

// returns if a flatbuffer field is present (unequal to default)
def flatbuffers.field_present(string: string, tablei: int, vo: int) -> int:

// returns a flatbuffer offset at index relative to itself
def flatbuffers.indirect(string: string, index: int) -> int:

// returns a flatbuffer string whose offset is at given index
def flatbuffers.string(string: string, index: int) -> string:

// returns a JSON string generated from the given binary and corresponding schema.if there was an error parsing the schema, the error will be in the second returnvalue, or nil for no error
def flatbuffers.binary_to_json(schemas: string, binary: string, includedirs: [string]) -> string, string?:

// returns a binary flatbuffer generated from the given json and corresponding schema.if there was an error parsing the schema, the error will be in the second returnvalue, or nil for no error
def flatbuffers.json_to_binary(schema: string, json: string, includedirs: [string]) -> string, string?:
