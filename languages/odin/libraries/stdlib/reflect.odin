import "core:reflect"


// Utility procedures and types to perform runtime type introspection/reflection (`RTTI`).
package reflect

  // returns the alignment of the type that the passed typeid represents
  align_of_typeid :: proc(T: typeid) -> int

  // any_base returns an `any` where the `typeid` has been replaced with the `base-type` equivalent
  any_base :: proc(v: any) -> any

  // any_core returns an `any` where the `typeid` has been replaced with the `core-type` equivalent
  any_core :: proc(v: any) -> any

  // Returns true when the `^Type_Info`s are semantically equivalent types Note: The pointers being identical should be enough to check but this is done to make sure in certain cases where it is non-trivial and each value wants to be checked directly.
  are_types_identical :: proc(a, b: ^Type_Info) -> bool

  // as_bool attempts to convert an `any` to a `bool`.
  as_bool :: proc(a: any) -> (value: bool, valid: bool)

  // Reinterprets the data stored at `v` as a slice of bytes
  as_bytes :: proc(v: any) -> []byte

  // as_f64 attempts to convert an `any` to a `f64`.
  as_f64 :: proc(a: any) -> (value: f64, valid: bool)

  // as_i64 attempts to convert an `any` to a `i64`.
  as_i64 :: proc(a: any) -> (value: i64, valid: bool)

  // as_int attempts to convert an `any` to a `int`.
  as_int :: proc(a: any) -> (value: int, valid: bool)

  // as_pointer attempts to convert an `any` to a `rawptr`. This only works for `^T`, `[^]T`, `cstring`, `cstring16` based types
  as_pointer :: proc(a: any) -> (value: rawptr, valid: bool)

  // Returns the equivalent of doing `raw_data(v)` where `v` is a non-any value
  as_raw_data :: proc(a: any) -> (value: rawptr, valid: bool)

  // as_string attempts to convert an `any` to a `string`.
  as_string :: proc(a: any) -> (value: string, valid: bool)

  // as_string16 attempts to convert an `any` to a `string16`.
  as_string16 :: proc(a: any) -> (value: string16, valid: bool)

  // as_u64 attempts to convert an `any` to a `u64`.
  as_u64 :: proc(a: any) -> (value: u64, valid: bool)

  // as_uint attempts to convert an `any` to a `uint`.
  as_uint :: proc(a: any) -> (value: uint, valid: bool)

  // Returns the `Type_Kind` of the core-type of a typeid. See
  backing_type_kind :: proc(T: typeid) -> Type_Kind

  // bit_field_names returns a `[]string` of the field names of a `bit_field` type `T`
  bit_field_names :: proc(T: typeid) -> []string

  // bit_field_types returns a `[]uintptr` of the field offsets in bits of a `bit_field` type `T`
  bit_field_offsets :: proc(T: typeid) -> []uintptr

  // bit_field_types returns a `[]uintptr` of the field bit-width-sizes of a `bit_field` type `T`
  bit_field_sizes :: proc(T: typeid) -> []uintptr

  // bit_field_types returns a `[]Struct_Tag` of the field tags of a `bit_field` type `T`
  bit_field_tags :: proc(T: typeid) -> []Struct_Tag

  // bit_field_types returns a `[]^Type_Info` of the field representation types of a `bit_field` type `T`, not the backing integer-bit-width types
  bit_field_types :: proc(T: typeid) -> []^Type_Info

  // Returns the fields of a `bit_field` type `T` as an `#soa` slice. This is useful to iterate over. Example: for field, i in reflect.bit_fields_zipped(Foo_Bit_Field) { ... }
  bit_fields_zipped :: proc(T: typeid) -> (fields:

  // UNSAFE: Checks to see if the data stored is a `bit_set` and is big endian. Panics if a `bit_set` was not passed.
  bit_set_is_big_endian :: proc(value: any, loc := #caller_location) -> bool

  // Returns the capacity of the type that represents the `any` value, or returns 0 if not possible cap(^T) -> cap(T) cap([N]T) -> N cap(#simd[N]T) -> N cap([dynamic]T) cap(map[K]V) cap(#soa[N]T) or cap(#soa[dynamic; N]T) -> N cap(#soa[dynamic]T)
  capacity :: proc(val: any) -> int
  // Default map hash by pointer for `reflect`. Requires `ptr != nil`. [Source](https://github.com/odin-lang/Odin/blob/master/core/reflect/reflect.odin#L2124)
  default_map_hash_by_ptr :: proc(ptr: ^$T, seed: uintptr = 0) -> uintptr where intrinsics.type_is_comparable(T)

  // Dereferences `any` if it represents a pointer-based value (`^T -> T`)
  deref :: proc(val: any) -> any

  // enum_field_names returns `[]string` of the names of the fields of type `Enum_Type`
  enum_field_names :: proc(Enum_Type: typeid) -> []string

  // enum_field_values returns `[]Type_Info_Enum_Value` of the values of the fields of type `Enum_Type`
  enum_field_values :: proc(Enum_Type: typeid) -> []Type_Info_Enum_Value

  // Returns a #soa slice of the enum field information of type `Enum_Type` This is useful to iterate over. Example: for field, i in reflect.enum_fields_zipped(Foo) { ... }
  enum_fields_zipped :: proc(Enum_Type: typeid) -> (fields:

  // Given an enum type and a value name, get the enum value.
  enum_from_name :: proc($Enum_Type: typeid, name: string) -> (value: Enum_Type, ok: bool)

  // enum_from_name_any returns the value of an enum field's name if found, returns `0, false` otherwise.
  enum_from_name_any :: proc(Enum_Type: typeid, name: string) -> (value: Type_Info_Enum_Value, ok: bool)

  // enum_name_from_value returns the name of enum field if a valid name using parametric polymorphism, otherwise returns `"", false`
  enum_name_from_value :: proc(value: $Enum_Type) -> (name: string, ok: bool) where intrinsics.type_is_enum(Enum_Type)

  // enum_name_from_value_any returns the name of enum field if a valid name using reflection, otherwise returns `"", false`
  enum_name_from_value_any :: proc(value: any) -> (name: string, ok: bool)

  // Returns the string representation of an enum value. It will panic if the value passed is not an enum.
  enum_string :: proc(a: any) -> string

  // Returns whether the value given has a defined name in the enum type.
  enum_value_has_name :: proc(value: $T) -> bool where intrinsics.type_is_enum(T)

  // Checks to see if two `any` values are semantically equivalent
  equal :: proc(a, b: any, including_indirect_array_recursion := false, recursion_level := 0) -> bool

  // Converts a pointer to a union, to a union containing the pointers to the variant types, and stores a pointer of the variant value in the new union
  get_union_as_ptr_variants :: proc(val: ^$T) -> (res: intrinsics.type_convert_variants_to_pointers(T)) where intrinsics.type_is_union(T)

  // Returns the underlying variant value of a union. Panics if a union was not passed.
  get_union_variant :: proc(a: any) -> any

  // UNSAFE: Returns the underlying tag value of a union. Panics if a union was not passed.
  get_union_variant_raw_tag :: proc(a: any) -> i64

  // The `^Type_Info` type refers to absolutely no internal pointers, meaning it can be trivially copied
  has_no_indirections :: proc(ti: ^Type_Info) -> bool

  // Dynamically indexes `any` as an indexable-type if possible. Returns `nil` if not possible
  index :: proc(val: any, i: int, loc := #caller_location) -> any

  // Returns true the base-type is an `any`, false otherwise.
  is_any :: proc(info: ^Type_Info) -> bool

  // Returns true when the type is a fixed-array type ([N]T), false otherwise.
  is_array :: proc(info: ^Type_Info) -> bool

  // Returns true when the type is a bit_set type, false otherwise.
  is_bit_set :: proc(info: ^Type_Info) -> bool

  // Returns true the base-type is a boolean of any kind, false otherwise.
  is_boolean :: proc(info: ^Type_Info) -> bool

  // Returns true when it is a 1-byte wide integer type, false otherwise.
  is_byte :: proc(info: ^Type_Info) -> bool

  // Returns true the base-type is a complex-type of any kind, false otherwise.
  is_complex :: proc(info: ^Type_Info) -> bool

  // Returns true the base-type is a cstring of any kind (cstring, cstring16), false otherwise.
  is_cstring :: proc(info: ^Type_Info) -> bool

  // Returns true the base-type is a cstring of any kind (cstring16), false otherwise.
  is_cstring16 :: proc(info: ^Type_Info) -> bool

  // Returns true when the type is a dynamic-array type ([dynamic]T), false otherwise.
  is_dynamic_array :: proc(info: ^Type_Info) -> bool

  // Returns true when the type is a map type (map[K]V), false otherwise.
  is_dynamic_map :: proc(info: ^Type_Info) -> bool

  // Returns true when the core-type is represented with a platform-native endian type or the same endianness as the system. This will also return false when the type is not an integer, pointer, or bit_set. If the type is the same as the platform-native endian type (e.g. `u32be` on a big-endian system), this will return true.
  is_endian_big :: proc(info: ^Type_Info) -> bool

  // Returns true when the core-type is represented with a platform-native endian type or the same endianness as the system. This will also return false when the type is not an integer, pointer, or bit_set. If the type is the same as the platform-native endian type (e.g. `u32le` on a little-endian system), this will return true.
  is_endian_little :: proc(info: ^Type_Info) -> bool

  // Returns true when the core-type is represented with a platform-native endian type, and returns false otherwise. This will also return false when the type is not an integer, pointer, or bit_set. If the type is the same as the platform-native endian type (e.g. `u32le` on a little-endian system), this will return false.
  is_endian_platform :: proc(info: ^Type_Info) -> bool

  // Returns true when the type is an enum type, false otherwise.
  is_enum :: proc(info: ^Type_Info) -> bool

  // Returns true when the type is an enumerated-array type ([Enum]T), false otherwise.
  is_enumerated_array :: proc(info: ^Type_Info) -> bool

  // Returns true when the type is a fixed-capacity dynamic-array type ([dynamic; N]T), false otherwise.
  is_fixed_capacity_dynamic_array :: proc(info: ^Type_Info) -> bool

  // Returns true the base-type is a float of any kind, false otherwise.
  is_float :: proc(info: ^Type_Info) -> bool

  // Returns true the base-type is an integer of any kind, false otherwise.
  is_integer :: proc(info: ^Type_Info) -> bool

  // Returns true the base-type is a pointer-type of any kind ([^]T), false otherwise.
  is_multi_pointer :: proc(info: ^Type_Info) -> bool

  // Returns true if the `any` value is either `nil` or the data stored at the address is all zeroed
  is_nil :: proc(v: any) -> bool

  // Returns true when the type represents a set of parameters for a procedure (inputs or outputs), false otherwise.
  is_parameters :: proc(info: ^Type_Info) -> bool

  // Returns true the base-type is a pointer-type of any kind (^T or rawptr), false otherwise.
  is_pointer :: proc(info: ^Type_Info) -> bool

  // Returns true when the type is a pointer-like type, false otherwise.
  is_pointer_internally :: proc(info: ^Type_Info) -> bool

  // Returns true when the type is a procedure type, false otherwise.
  is_procedure :: proc(info: ^Type_Info) -> bool

  // Returns true the base-type is a quaternions any kind, false otherwise.
  is_quaternion :: proc(info: ^Type_Info) -> bool

  // Returns true when the type is a struct type with `#raw_union` applied, when `#raw_union` is not applied, the value will be false. All other types will be false otherwise.
  is_raw_union :: proc(info: ^Type_Info) -> bool

  // Returns true the base-type is a rune, false otherwise.
  is_rune :: proc(info: ^Type_Info) -> bool

  // Returns true if the base-type is a signed integer or just a float, false otherwise.
  is_signed :: proc(info: ^Type_Info) -> bool

  // Returns true when the type is a #simd-array type (#simd[N]T), false otherwise.
  is_simd_vector :: proc(info: ^Type_Info) -> bool

  // Returns true when the type is a slice type ([]T), false otherwise.
  is_slice :: proc(info: ^Type_Info) -> bool

  // Returns true the base-type is a pointer-type of any kind (#soa^T), false otherwise.
  is_soa_pointer :: proc(info: ^Type_Info) -> bool

  // Returns true the base-type is a string of any kind (string, cstring, string16, cstring16), false otherwise.
  is_string :: proc(info: ^Type_Info) -> bool

  // Returns true the base-type is a string of any kind (string16, cstring16), false otherwise.
  is_string16 :: proc(info: ^Type_Info) -> bool

  // Returns true when the type is a struct type, `#raw_union` will be false. All other types will be false otherwise.
  is_struct :: proc(info: ^Type_Info) -> bool

  // Returns true when the type is a union type (not `#raw_union`), false otherwise.
  is_union :: proc(info: ^Type_Info) -> bool

  // Returns true if the base-type is an usigned integer, false otherwise.
  is_unsigned :: proc(info: ^Type_Info) -> bool

  // An iterator to dynamically iterate across something that is array-like (or pointer-to-array-like) Example: it: int // used as a tracking value for elem, idx in iterate_array(any_array_val, &it) { ... }
  iterate_array :: proc(val: any, it: ^int) -> (elem: any, index: int, ok: bool)

  // An iterator to dynamically iterate across map (or pointer-to-map) Example: it: int // used as a tracking value for key, val in iterate_map(any_map_val, &it) { ... }
  iterate_map :: proc(val: any, it: ^int) -> (key, value: any, ok: bool)

  // Returns the length of the type that represents the `any` value, or returns 0 if not possible len(^T) -> len(T) len([N]T) -> N len(#simd[N]T) -> N len([]T) len([dynamic]T) len(map[K]V) len(string) or len(cstring) len(string16) or len(cstring16) len(#soa[N]T) -> N len(#soa[]T), len(#soa[dynamic]T), or len(#soa[dynamic; N]T)
  length :: proc(val: any) -> int

  // Checks to see if two `any` values are not semantically equivalent
  not_equal :: proc(a, b: any, including_indirect_array_recursion := false, recursion_level := 0) -> bool
  // Convert relative pointer to absolute raw.
  relative_pointer_to_absolute_raw :: proc(data: rawptr, base_integer_id: typeid) -> rawptr

  // UNSAFE: Manually set the variant value of a union using an `any`. Panics if a union was not passed.
  set_union_value :: proc(dst: any, value: any) -> bool

  // UNSAFE: Manually set the tag value of a union using an integer. Panics if a union was not passed.
  set_union_variant_raw_tag :: proc(a: any, tag: i64)

  // UNSAFE: Manually set the tag value of a union using a `^Type_Info`. Panics if a union was not passed.
  set_union_variant_type_info :: proc(a: any, tag_ti: ^Type_Info)

  // UNSAFE: Manually set the tag value of a union using a `typeid`. Panics if a union was not passed.
  set_union_variant_typeid :: proc(a: any, id: typeid)

  // returns the size of the type that the passed typeid represents
  size_of_typeid :: proc(T: typeid) -> int

  // Returns the number of fields of the #soa type `T` that hold the fields of its elements, or returns 0 if `T` is not an #soa type. A '#soa_split' field of the elements is held by one field for each of its own fields (or lanes).
  soa_field_count :: proc(T: typeid) -> int

  // Returns the field `field` of the element `index` of the #soa value `val`, or returns `nil` if `val` is not an #soa value. The fields are those `soa_field_count` counts. soa_field_value(s, i, f) -> the field `f` of `s[i]`
  soa_field_value :: proc(val: any, index, field: int, loc := #caller_location) -> any

  // Returns a `Struct_Field` containing the information for a struct field of a typeid `T` at index `i`
  struct_field_at :: proc(T: typeid, i: int) -> (field: Struct_Field)

  // Returns a `Struct_Field` containing the information for a struct field by `name` of a typeid `T`
  struct_field_by_name :: proc(T: typeid, name: string) -> (field: Struct_Field)

  // Counts the number of fields in a struct
  struct_field_count :: proc(T: typeid, method := Struct_Field_Count_Method.Top_Level) -> (count: int)

  // Returns a `[]string` of the names of the struct fields of type `T`
  struct_field_names :: proc(T: typeid) -> []string

  // Returns a `[]uintptr` of the offsets in bytes of the struct fields of type `T`
  struct_field_offsets :: proc(T: typeid) -> []uintptr

  // Returns a `[]Struct_Tag` of the tags of the struct fields of type `T`
  struct_field_tags :: proc(T: typeid) -> []Struct_Tag

  // Returns a `[]^Type_Info` of the types of the struct fields of type `T`
  struct_field_types :: proc(T: typeid) -> []^Type_Info

  // Returns an `any` of a struct field specified by a `Struct_Field` Example: field := struct_field_value_by_name(the_struct, "field_name") value_by_field := struct_field_value(the_struct, field)
  struct_field_value :: proc(a: any, field: Struct_Field) -> any

  // Returns an `any` of a struct field specified by name Example: v := struct_field_value_by_name(the_struct, "field_name") nested_value_through_using := struct_field_value_by_name(the_struct, "field_name", allow_using=true)
  struct_field_value_by_name :: proc(a: any, field: string, allow_using := false) -> any

  // Returns the fields of a struct type `T` as an `#soa` slice. This is useful to iterate over. Example: for field, i in reflect.struct_fields_zipped(Foo) { ... }
  struct_fields_zipped :: proc(T: typeid) -> (fields:

  // struct_tag_get returns the value associated with a key in the tag string. If the key is present in the tag, the value (which might be empty) is returned. Otherwise an empty string is returned. This is just a wrapper around `struct_tag_lookup` with the `ok` value being ignored.
  struct_tag_get :: proc(tag: Struct_Tag, key: string) -> (value: string)

  // struct_tag_lookup returns the value associated with a key in the tag string. If the key is present in the tag, the value (which might be empty) is return. Otherwise an empty string is returned. The `ok` value returns whether the value was explicit set in the tag string.
  struct_tag_lookup :: proc(tag: Struct_Tag, key: string) -> (value: string, ok: bool)

  // Returns whether the `Type_Info_Union` store no tag (called a "pure maybe").
  type_info_union_is_pure_maybe :: proc(info: runtime.Type_Info_Union) -> bool

  // type_kind returns a enum `Type_Kind` to state what kind of type a typeid is
  type_kind :: proc(T: typeid) -> Type_Kind

  // typeid_elem returns a `typeid` of the element-type of a type if possible, otherwise it returns itself complex32 -> f16 complex64 -> f32 complex128 -> f64 quaternion64 -> f16 quaternion128 -> f32 quaternion256 -> f64 ^T -> T [^]T -> T #soa^T -> T [N]T -> T []T -> T [dynamic]T -> T #simd[N]T -> T matrix[M, N]T -> T bit_set[E] -> E bit_set[E; T] -> E
  typeid_elem :: proc(id: typeid) -> typeid

  // Returns the `Type_Kind` of the base-type of a typeid.
  underlying_type_kind :: proc(T: typeid) -> Type_Kind

  // Returns `^Type_Info` of a any-encoded union type. Panics if a union was not passed.
  union_variant_type_info :: proc(a: any) -> ^Type_Info

  // UNSAFE: Returns `typeid` of a any-encoded union type. Panics if a union was not passed.
  union_variant_typeid :: proc(a: any) -> typeid

  // Writes a `^Type_Info` in standard (non-canonical) form to a `strings.Builder`
  write_type_builder :: proc(buf: ^strings.Builder, ti: ^Type_Info) -> int

  // Writes a typeid in standard (non-canonical) form to a `strings.Builder`
  write_typeid_builder :: proc(buf: ^strings.Builder, id: typeid, n_written: ^int = nil) -> (n: int, err: io.Error)

  // Writes a typeid in standard (non-canonical) form to an `io.Writer`
  write_typeid_writer :: proc(writer: io.Writer, id: typeid, n_written: ^int = nil) -> (n: int, err: io.Error)
