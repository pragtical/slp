// Package reflect implements run-time reflection, allowing a program to manipulate objects with arbitrary types.
package reflect // import "reflect"

// DeepEqual reports whether x and y are “deeply equal,” defined as follows. Two values of identical type are deeply equal if one of the following cases applies. Values of distinct types are never deeply equal.
func DeepEqual(x, y any) bool

// Value is the reflection interface to a Go value.
type Value struct{}

  // Seq returns an iter.Seq[Value] that loops over the elements of v. If v's kind is [Func], it must be a function that has no results and that takes a single argument of type func(T) bool for some type T. If v's kind is [Pointer], the pointer element type must have kind [Array]. Otherwise v's kind must be [Int], [Int8], [Int16], [Int32], [Int64], [Uint], [Uint8], [Uint16], [Uint32], [Uint64], [Uintptr], [Array], [Chan], [Map], [Slice], or [String].
  func (v Value) Seq() iter.Seq[Value]

  // Seq2 returns an iter.Seq2[Value, Value] that loops over the elements of v. If v's kind is [Func], it must be a function that has no results and that takes a single argument of type func(K, V) bool for some type K, V. If v's kind is [Pointer], the pointer element type must have kind [Array]. Otherwise v's kind must be [Array], [Map], [Slice], or [String].
  func (v Value) Seq2() iter.Seq2[Value, Value]

  // MapIndex returns the value associated with key in the map v. It panics if v's Kind is not [Map]. It returns the zero Value if key is not found in the map or if v represents a nil map. As in Go, the key's value must be assignable to the map's key type.
  func (v Value) MapIndex(key Value) Value

  // MapKeys returns a slice containing all the keys present in the map, in unspecified order. It panics if v's Kind is not [Map]. It returns an empty slice if v represents a nil map.
  func (v Value) MapKeys() []Value

  // SetIterKey assigns to v the key of iter's current map entry. It is equivalent to v.Set(iter.Key()), but it avoids allocating a new Value. As in Go, the key must be assignable to v's type and must not be derived from an unexported field. It panics if [Value.CanSet] returns false.
  func (v Value) SetIterKey(iter *MapIter)

  // SetIterValue assigns to v the value of iter's current map entry. It is equivalent to v.Set(iter.Value()), but it avoids allocating a new Value. As in Go, the value must be assignable to v's type and must not be derived from an unexported field. It panics if [Value.CanSet] returns false.
  func (v Value) SetIterValue(iter *MapIter)

  // MapRange returns a range iterator for a map. It panics if v's Kind is not [Map].
  func (v Value) MapRange() *MapIter

  // SetMapIndex sets the element associated with key in the map v to elem. It panics if v's Kind is not [Map]. If elem is the zero Value, SetMapIndex deletes the key from the map. Otherwise if v holds a nil map, SetMapIndex will panic. As in Go, key's elem must be assignable to the map's key type, and elem's value must be assignable to the map's elem type.
  func (v Value) SetMapIndex(key, elem Value)

  // Addr returns a pointer value representing the address of v. It panics if [Value.CanAddr] returns false. Addr is typically used to obtain a pointer to a struct field or slice element in order to call a method that requires a pointer receiver.
  func (v Value) Addr() Value

  // Bool returns v's underlying value. It panics if v's kind is not [Bool].
  func (v Value) Bool() bool

  // Bytes returns v's underlying value. It panics if v's underlying value is not a slice of bytes or an addressable array of bytes.
  func (v Value) Bytes() []byte

  // CanAddr reports whether the value's address can be obtained with [Value.Addr]. Such values are called addressable. A value is addressable if it is an element of a slice, an element of an addressable array, a field of an addressable struct, or the result of dereferencing a pointer. If CanAddr returns false, calling [Value.Addr] will panic.
  func (v Value) CanAddr() bool

  // CanSet reports whether the value of v can be changed. A [Value] can be changed only if it is addressable and was not obtained by the use of unexported struct fields. If CanSet returns false, calling [Value.Set] or any type-specific setter (e.g., [Value.SetBool], [Value.SetInt]) will panic.
  func (v Value) CanSet() bool

  // Call calls the function v with the input arguments in. For example, if len(in) == 3, v.Call(in) represents the Go call v(in[0], in[1], in[2]). Call panics if v's Kind is not [Func]. It returns the output results as Values. As in Go, each input argument must be assignable to the type of the function's corresponding input parameter. If v is a variadic function, Call creates the variadic slice parameter itself, copying in the corresponding values. It panics if the Value was obtained by accessing unexported struct fields.
  func (v Value) Call(in []Value) []Value

  // CallSlice calls the variadic function v with the input arguments in, assigning the slice in[len(in)-1] to v's final variadic argument. For example, if len(in) == 3, v.CallSlice(in) represents the Go call v(in[0], in[1], in[2]...). CallSlice panics if v's Kind is not [Func] or if v is not variadic. It returns the output results as Values. As in Go, each input argument must be assignable to the type of the function's corresponding input parameter. It panics if the Value was obtained by accessing unexported struct fields.
  func (v Value) CallSlice(in []Value) []Value

  // Cap returns v's capacity. It panics if v's Kind is not [Array], [Chan], [Slice] or pointer to [Array].
  func (v Value) Cap() int

  // Close closes the channel v. It panics if v's Kind is not [Chan] or v is a receive-only channel.
  func (v Value) Close()

  // CanComplex reports whether [Value.Complex] can be used without panicking.
  func (v Value) CanComplex() bool

  // Complex returns v's underlying value, as a complex128. It panics if v's Kind is not [Complex64] or [Complex128]
  func (v Value) Complex() complex128

  // Elem returns the value that the interface v contains or that the pointer v points to. It panics if v's Kind is not [Interface] or [Pointer]. It returns the zero Value if v is nil.
  func (v Value) Elem() Value

  // Field returns the i'th field of the struct v. It panics if v's Kind is not [Struct] or i is out of range.
  func (v Value) Field(i int) Value

  // FieldByIndex returns the nested field corresponding to index. It panics if evaluation requires stepping through a nil pointer or a field that is not a struct.
  func (v Value) FieldByIndex(index []int) Value

  // FieldByIndexErr returns the nested field corresponding to index. It returns an error if evaluation requires stepping through a nil pointer, but panics if it must step through a field that is not a struct.
  func (v Value) FieldByIndexErr(index []int) (Value, error)

  // FieldByName returns the struct field with the given name. It returns the zero Value if no field was found. It panics if v's Kind is not [Struct].
  func (v Value) FieldByName(name string) Value

  // FieldByNameFunc returns the struct field with a name that satisfies the match function. It panics if v's Kind is not [Struct]. It returns the zero Value if no field was found.
  func (v Value) FieldByNameFunc(match func(string) bool) Value

  // CanFloat reports whether [Value.Float] can be used without panicking.
  func (v Value) CanFloat() bool

  // Float returns v's underlying value, as a float64. It panics if v's Kind is not [Float32] or [Float64]
  func (v Value) Float() float64

  // Index returns v's i'th element. It panics if v's Kind is not [Array], [Slice], or [String] or i is out of range.
  func (v Value) Index(i int) Value

  // CanInt reports whether Int can be used without panicking.
  func (v Value) CanInt() bool

  // Int returns v's underlying value, as an int64. It panics if v's Kind is not [Int], [Int8], [Int16], [Int32], or [Int64].
  func (v Value) Int() int64

  // CanInterface reports whether [Value.Interface] can be used without panicking.
  func (v Value) CanInterface() bool

  // Interface returns v's current value as an interface{}. It is equivalent to:
  func (v Value) Interface() (i any)

  // InterfaceData returns a pair of unspecified uintptr values. It panics if v's Kind is not Interface.
  func (v Value) InterfaceData() [2]uintptr

  // IsNil reports whether its argument v is nil. The argument must be a chan, func, interface, map, pointer, or slice value; if it is not, IsNil panics. Note that IsNil is not always equivalent to a regular comparison with nil in Go. For example, if v was created by calling [ValueOf] with an uninitialized interface variable i, i==nil will be true but v.IsNil will panic as v will be the zero Value.
  func (v Value) IsNil() bool

  // IsValid reports whether v represents a value. It returns false if v is the zero Value. If [Value.IsValid] returns false, all other methods except String panic. Most functions and methods never return an invalid Value. If one does, its documentation states the conditions explicitly.
  func (v Value) IsValid() bool

  // IsZero reports whether v is the zero value for its type. It panics if the argument is invalid.
  func (v Value) IsZero() bool

  // SetZero sets v to be the zero value of v's type. It panics if [Value.CanSet] returns false.
  func (v Value) SetZero()

  // Kind returns v's Kind. If v is the zero Value ([Value.IsValid] returns false), Kind returns Invalid.
  func (v Value) Kind() Kind

  // Len returns v's length. It panics if v's Kind is not [Array], [Chan], [Map], [Slice], [String], or pointer to [Array].
  func (v Value) Len() int

  // Method returns a function value corresponding to v's i'th method. The arguments to a Call on the returned function should not include a receiver; the returned function will always use v as the receiver. Method panics if i is out of range or if v is a nil interface value.
  func (v Value) Method(i int) Value

  // NumMethod returns the number of methods in the value's method set.
  func (v Value) NumMethod() int

  // MethodByName returns a function value corresponding to the method of v with the given name. The arguments to a Call on the returned function should not include a receiver; the returned function will always use v as the receiver. It returns the zero Value if no method was found.
  func (v Value) MethodByName(name string) Value

  // NumField returns the number of fields in the struct v. It panics if v's Kind is not [Struct].
  func (v Value) NumField() int

  // OverflowComplex reports whether the complex128 x cannot be represented by v's type. It panics if v's Kind is not [Complex64] or [Complex128].
  func (v Value) OverflowComplex(x complex128) bool

  // OverflowFloat reports whether the float64 x cannot be represented by v's type. It panics if v's Kind is not [Float32] or [Float64].
  func (v Value) OverflowFloat(x float64) bool

  // OverflowInt reports whether the int64 x cannot be represented by v's type. It panics if v's Kind is not [Int], [Int8], [Int16], [Int32], or [Int64].
  func (v Value) OverflowInt(x int64) bool

  // OverflowUint reports whether the uint64 x cannot be represented by v's type. It panics if v's Kind is not [Uint], [Uintptr], [Uint8], [Uint16], [Uint32], or [Uint64].
  func (v Value) OverflowUint(x uint64) bool

  // Pointer returns v's value as a uintptr. It panics if v's Kind is not [Chan], [Func], [Map], [Pointer], [Slice], [String], or [UnsafePointer].
  func (v Value) Pointer() uintptr

  // Recv receives and returns a value from the channel v. It panics if v's Kind is not [Chan]. The receive blocks until a value is ready. The boolean value ok is true if the value x corresponds to a send on the channel, false if it is a zero value received because the channel is closed.
  func (v Value) Recv() (x Value, ok bool)

  // Send sends x on the channel v. It panics if v's kind is not [Chan] or if x's type is not the same type as v's element type. As in Go, x's value must be assignable to the channel's element type.
  func (v Value) Send(x Value)

  // Set assigns x to the value v. It panics if [Value.CanSet] returns false. As in Go, x's value must be assignable to v's type and must not be derived from an unexported field.
  func (v Value) Set(x Value)

  // SetBool sets v's underlying value. It panics if v's Kind is not [Bool] or if [Value.CanSet] returns false.
  func (v Value) SetBool(x bool)

  // SetBytes sets v's underlying value. It panics if v's underlying value is not a slice of bytes or if [Value.CanSet] returns false.
  func (v Value) SetBytes(x []byte)

  // SetComplex sets v's underlying value to x. It panics if v's Kind is not [Complex64] or [Complex128], or if [Value.CanSet] returns false.
  func (v Value) SetComplex(x complex128)

  // SetFloat sets v's underlying value to x. It panics if v's Kind is not [Float32] or [Float64], or if [Value.CanSet] returns false.
  func (v Value) SetFloat(x float64)

  // SetInt sets v's underlying value to x. It panics if v's Kind is not [Int], [Int8], [Int16], [Int32], or [Int64], or if [Value.CanSet] returns false.
  func (v Value) SetInt(x int64)

  // SetLen sets v's length to n. It panics if v's Kind is not [Slice], or if n is negative or greater than the capacity of the slice, or if [Value.CanSet] returns false.
  func (v Value) SetLen(n int)

  // SetCap sets v's capacity to n. It panics if v's Kind is not [Slice], or if n is smaller than the length or greater than the capacity of the slice, or if [Value.CanSet] returns false.
  func (v Value) SetCap(n int)

  // SetUint sets v's underlying value to x. It panics if v's Kind is not [Uint], [Uintptr], [Uint8], [Uint16], [Uint32], or [Uint64], or if [Value.CanSet] returns false.
  func (v Value) SetUint(x uint64)

  // SetPointer sets the [unsafe.Pointer] value v to x. It panics if v's Kind is not [UnsafePointer] or if [Value.CanSet] returns false.
  func (v Value) SetPointer(x unsafe.Pointer)

  // SetString sets v's underlying value to x. It panics if v's Kind is not [String] or if [Value.CanSet] returns false.
  func (v Value) SetString(x string)

  // Slice returns v[i:j]. It panics if v's Kind is not [Array], [Slice] or [String], or if v is an unaddressable array, or if the indexes are out of bounds.
  func (v Value) Slice(i, j int) Value

  // Slice3 is the 3-index form of the slice operation: it returns v[i:j:k]. It panics if v's Kind is not [Array] or [Slice], or if v is an unaddressable array, or if the indexes are out of bounds.
  func (v Value) Slice3(i, j, k int) Value

  // String returns the string v's underlying value, as a string. String is a special case because of Go's String method convention. Unlike the other getters, it does not panic if v's Kind is not [String]. Instead, it returns a string of the form "<T value>" where T is v's type. The fmt package treats Values specially. It does not call their String method implicitly but instead prints the concrete values they hold.
  func (v Value) String() string

  // TryRecv attempts to receive a value from the channel v but will not block. It panics if v's Kind is not [Chan]. If the receive delivers a value, x is the transferred value and ok is true. If the receive cannot finish without blocking, x is the zero Value and ok is false. If the channel is closed, x is the zero value for the channel's element type and ok is false.
  func (v Value) TryRecv() (x Value, ok bool)

  // TrySend attempts to send x on the channel v but will not block. It panics if v's Kind is not [Chan]. It reports whether the value was sent. As in Go, x's value must be assignable to the channel's element type.
  func (v Value) TrySend(x Value) bool

  // Type returns v's type.
  func (v Value) Type() Type

  // CanUint reports whether [Value.Uint] can be used without panicking.
  func (v Value) CanUint() bool

  // Uint returns v's underlying value, as a uint64. It panics if v's Kind is not [Uint], [Uintptr], [Uint8], [Uint16], [Uint32], or [Uint64].
  func (v Value) Uint() uint64

  // UnsafeAddr returns a pointer to v's data, as a uintptr. It panics if v is not addressable.
  func (v Value) UnsafeAddr() uintptr

  // UnsafePointer returns v's value as a [unsafe.Pointer]. It panics if v's Kind is not [Chan], [Func], [Map], [Pointer], [Slice], [String] or [UnsafePointer].
  func (v Value) UnsafePointer() unsafe.Pointer

  // Fields returns an iterator over each [StructField] of v along with its [Value].
  func (v Value) Fields() iter.Seq2[StructField, Value]

  // Methods returns an iterator over each [Method] of v along with the corresponding method [Value]; this is a function with v bound as the receiver. As such, the receiver shouldn't be included in the arguments to [Value.Call].
  func (v Value) Methods() iter.Seq2[Method, Value]

  // Grow increases the slice's capacity, if necessary, to guarantee space for another n elements. After Grow(n), at least n elements can be appended to the slice without another allocation.
  func (v Value) Grow(n int)

  // Clear clears the contents of a map or zeros the contents of a slice.
  func (v Value) Clear()

  // Convert returns the value v converted to type t. If the usual Go conversion rules do not allow conversion of the value v to type t, or if converting v to type t panics, Convert panics.
  func (v Value) Convert(t Type) Value

  // CanConvert reports whether the value v can be converted to type t. If v.CanConvert(t) returns true then v.Convert(t) will not panic.
  func (v Value) CanConvert(t Type) bool

  // Comparable reports whether the value v is comparable. If the type of v is an interface, this checks the dynamic type. If this reports true then v.Interface() == x will not panic for any x, nor will v.Equal(u) for any Value u.
  func (v Value) Comparable() bool

  // Equal reports true if v is equal to u. For two invalid values, Equal will report true. For an interface value, Equal will compare the value within the interface. Otherwise, If the values have different types, Equal will report false. Otherwise, for arrays and structs Equal will compare each element in order, and report false if it finds non-equal elements. During all comparisons, if values of the same type are compared, and the type is not comparable, Equal will panic.
  func (v Value) Equal(u Value) bool

// MakeFunc returns a new function of the given [Type] that wraps the function fn. When called, that new function does the following:
func MakeFunc(typ Type, fn func(args []Value) (results []Value)) Value

// MapOf returns the map type with the given key and element types. For example, if k represents int and e represents string, MapOf(k, e) represents map[int]string.
func MapOf(key, elem Type) Type

// A MapIter is an iterator for ranging over a map. See [Value.MapRange].
type MapIter struct{}

  // Key returns the key of iter's current map entry.
  func (v MapIter) Key() Value

  // Value returns the value of iter's current map entry.
  func (v MapIter) Value() Value

  // Next advances the map iterator and reports whether there is another entry. It returns false when iter is exhausted; subsequent calls to [MapIter.Key], [MapIter.Value], or [MapIter.Next] will panic.
  func (v MapIter) Next() bool

  // Reset modifies iter to iterate over v. It panics if v's Kind is not [Map] and v is not the zero Value. Reset(Value{}) causes iter to not to refer to any map, which may allow the previously iterated-over map to be garbage collected.
  func (v MapIter) Reset(v Value)

// Swapper returns a function that swaps the elements in the provided slice.
func Swapper(slice any) func(i, j int)

// Type is the representation of a Go type.
type Type struct{}

  // Align returns the alignment in bytes of a value of this type when allocated in memory.
  func (v Type) Align() int

  // FieldAlign returns the alignment in bytes of a value of this type when used as a field in a struct.
  func (v Type) FieldAlign() int

  // Method returns the i'th method in the type's method set. It panics if i is not in the range [0, NumMethod()).
  func (v Type) Method(int) Method

  // Methods returns an iterator over each method in the type's method set. The sequence is equivalent to calling Method successively for each index i in the range [0, NumMethod()).
  func (v Type) Methods() iter.Seq[Method]

  // MethodByName returns the method with that name in the type's method set and a boolean indicating if the method was found.
  func (v Type) MethodByName(string) (Method, bool)

  // NumMethod returns the number of methods accessible using Method.
  func (v Type) NumMethod() int

  // Name returns the type's name within its package for a defined type. For other (non-defined) types it returns the empty string.
  func (v Type) Name() string

  // PkgPath returns a defined type's package path, that is, the import path that uniquely identifies the package, such as "encoding/base64". If the type was predeclared (string, error) or not defined (*T, struct{}, []int, or A where A is an alias for a non-defined type), the package path will be the empty string.
  func (v Type) PkgPath() string

  // Size returns the number of bytes needed to store a value of the given type; it is analogous to unsafe.Sizeof.
  func (v Type) Size() uintptr

  // String returns a string representation of the type. The string representation may use shortened package names (e.g., base64 instead of "encoding/base64") and is not guaranteed to be unique among types. To test for type identity, compare the Types directly.
  func (v Type) String() string

  // Kind returns the specific kind of this type.
  func (v Type) Kind() Kind

  // Implements reports whether the type implements the interface type u.
  func (v Type) Implements(u Type) bool

  // AssignableTo reports whether a value of the type is assignable to type u.
  func (v Type) AssignableTo(u Type) bool

  // ConvertibleTo reports whether a value of the type is convertible to type u. Even if ConvertibleTo returns true, the conversion may still panic. For example, a slice of type []T is convertible to *[N]T, but the conversion will panic if its length is less than N.
  func (v Type) ConvertibleTo(u Type) bool

  // Comparable reports whether values of this type are comparable. Even if Comparable returns true, the comparison may still panic. For example, values of interface type are comparable, but the comparison will panic if their dynamic type is not comparable.
  func (v Type) Comparable() bool

  // Bits returns the size of the type in bits. It panics if the type's Kind is not one of the sized or unsized Int, Uint, Float, or Complex kinds.
  func (v Type) Bits() int

  // ChanDir returns a channel type's direction. It panics if the type's Kind is not Chan.
  func (v Type) ChanDir() ChanDir

  // IsVariadic reports whether a function type's final input parameter is a "..." parameter. If so, t.In(t.NumIn() - 1) returns the parameter's implicit actual type []T.
  func (v Type) IsVariadic() bool

  // Elem returns a type's element type. It panics if the type's Kind is not Array, Chan, Map, Pointer, or Slice.
  func (v Type) Elem() Type

  // Field returns a struct type's i'th field. It panics if the type's Kind is not Struct. It panics if i is not in the range [0, NumField()).
  func (v Type) Field(i int) StructField

  // Fields returns an iterator over each struct field for struct type t. The sequence is equivalent to calling Field successively for each index i in the range [0, NumField()). It panics if the type's Kind is not Struct.
  func (v Type) Fields() iter.Seq[StructField]

  // FieldByIndex returns the nested field corresponding to the index sequence. It is equivalent to calling Field successively for each index i. It panics if the type's Kind is not Struct.
  func (v Type) FieldByIndex(index []int) StructField

  // FieldByName returns the struct field with the given name and a boolean indicating if the field was found. If the returned field is promoted from an embedded struct, then Offset in the returned StructField is the offset in the embedded struct.
  func (v Type) FieldByName(name string) (StructField, bool)

  // FieldByNameFunc returns the struct field with a name that satisfies the match function and a boolean indicating if the field was found.
  func (v Type) FieldByNameFunc(match func(string) bool) (StructField, bool)

  // In returns the type of a function type's i'th input parameter. It panics if the type's Kind is not Func. It panics if i is not in the range [0, NumIn()).
  func (v Type) In(i int) Type

  // Ins returns an iterator over each input parameter of function type t. The sequence is equivalent to calling In successively for each index i in the range [0, NumIn()). It panics if the type's Kind is not Func.
  func (v Type) Ins() iter.Seq[Type]

  // Key returns a map type's key type. It panics if the type's Kind is not Map.
  func (v Type) Key() Type

  // Len returns an array type's length. It panics if the type's Kind is not Array.
  func (v Type) Len() int

  // NumField returns a struct type's field count. It panics if the type's Kind is not Struct.
  func (v Type) NumField() int

  // NumIn returns a function type's input parameter count. It panics if the type's Kind is not Func.
  func (v Type) NumIn() int

  // NumOut returns a function type's output parameter count. It panics if the type's Kind is not Func.
  func (v Type) NumOut() int

  // Out returns the type of a function type's i'th output parameter. It panics if the type's Kind is not Func. It panics if i is not in the range [0, NumOut()).
  func (v Type) Out(i int) Type

  // Outs returns an iterator over each output parameter of function type t. The sequence is equivalent to calling Out successively for each index i in the range [0, NumOut()). It panics if the type's Kind is not Func.
  func (v Type) Outs() iter.Seq[Type]

  // OverflowComplex reports whether the complex128 x cannot be represented by type t. It panics if t's Kind is not Complex64 or Complex128.
  func (v Type) OverflowComplex(x complex128) bool

  // OverflowFloat reports whether the float64 x cannot be represented by type t. It panics if t's Kind is not Float32 or Float64.
  func (v Type) OverflowFloat(x float64) bool

  // OverflowInt reports whether the int64 x cannot be represented by type t. It panics if t's Kind is not Int, Int8, Int16, Int32, or Int64.
  func (v Type) OverflowInt(x int64) bool

  // OverflowUint reports whether the uint64 x cannot be represented by type t. It panics if t's Kind is not Uint, Uintptr, Uint8, Uint16, Uint32, or Uint64.
  func (v Type) OverflowUint(x uint64) bool

  // CanSeq reports whether a [Value] with this type can be iterated over using [Value.Seq].
  func (v Type) CanSeq() bool

  // CanSeq2 reports whether a [Value] with this type can be iterated over using [Value.Seq2].
  func (v Type) CanSeq2() bool

// A Kind represents the specific kind of type that a [Type] represents. The zero Kind is not a valid kind.
type Kind struct{}

  // String returns the name of k.
  func (v Kind) String() string

// Compare `v.Kind()` with `reflect.Invalid` to distinguish the underlying kind of a value, including named types.
const Invalid Kind

// Compare `v.Kind()` with `reflect.Bool` to distinguish the underlying kind of a value, including named types.
const Bool Kind

// Compare `v.Kind()` with `reflect.Int` to distinguish the underlying kind of a value, including named types.
const Int Kind

// Compare `v.Kind()` with `reflect.Int8` to distinguish the underlying kind of a value, including named types.
const Int8 Kind

// Compare `v.Kind()` with `reflect.Int16` to distinguish the underlying kind of a value, including named types.
const Int16 Kind

// Compare `v.Kind()` with `reflect.Int32` to distinguish the underlying kind of a value, including named types.
const Int32 Kind

// Compare `v.Kind()` with `reflect.Int64` to distinguish the underlying kind of a value, including named types.
const Int64 Kind

// Compare `v.Kind()` with `reflect.Uint` to distinguish the underlying kind of a value, including named types.
const Uint Kind

// Compare `v.Kind()` with `reflect.Uint8` to distinguish the underlying kind of a value, including named types.
const Uint8 Kind

// Compare `v.Kind()` with `reflect.Uint16` to distinguish the underlying kind of a value, including named types.
const Uint16 Kind

// Compare `v.Kind()` with `reflect.Uint32` to distinguish the underlying kind of a value, including named types.
const Uint32 Kind

// Compare `v.Kind()` with `reflect.Uint64` to distinguish the underlying kind of a value, including named types.
const Uint64 Kind

// Compare `v.Kind()` with `reflect.Uintptr` to distinguish the underlying kind of a value, including named types.
const Uintptr Kind

// Compare `v.Kind()` with `reflect.Float32` to distinguish the underlying kind of a value, including named types.
const Float32 Kind

// Compare `v.Kind()` with `reflect.Float64` to distinguish the underlying kind of a value, including named types.
const Float64 Kind

// Compare `v.Kind()` with `reflect.Complex64` to distinguish the underlying kind of a value, including named types.
const Complex64 Kind

// Compare `v.Kind()` with `reflect.Complex128` to distinguish the underlying kind of a value, including named types.
const Complex128 Kind

// Compare `v.Kind()` with `reflect.Array` to distinguish the underlying kind of a value, including named types.
const Array Kind

// Compare `v.Kind()` with `reflect.Chan` to distinguish the underlying kind of a value, including named types.
const Chan Kind

// Compare `v.Kind()` with `reflect.Func` to distinguish the underlying kind of a value, including named types.
const Func Kind

// Compare `v.Kind()` with `reflect.Interface` to distinguish the underlying kind of a value, including named types.
const Interface Kind

// Compare `v.Kind()` with `reflect.Map` to distinguish the underlying kind of a value, including named types.
const Map Kind

// Compare `v.Kind()` with `reflect.Pointer` to distinguish the underlying kind of a value, including named types.
const Pointer Kind

// Compare `v.Kind()` with `reflect.Slice` to distinguish the underlying kind of a value, including named types.
const Slice Kind

// Compare `v.Kind()` with `reflect.String` to distinguish the underlying kind of a value, including named types.
const String Kind

// Compare `v.Kind()` with `reflect.Struct` to distinguish the underlying kind of a value, including named types.
const Struct Kind

// Compare `v.Kind()` with `reflect.UnsafePointer` to distinguish the underlying kind of a value, including named types.
const UnsafePointer Kind

// Ptr is the old name for the [Pointer] kind.
const Ptr

// ChanDir represents a channel type's direction.
type ChanDir struct{}

  // Format the receiver as text. The `fmt` package can call this method for ordinary string
  // formatting.
  func (v ChanDir) String() string

// <-chan
const RecvDir ChanDir

// chan<-
const SendDir ChanDir

// chan
const BothDir

// Method represents a single method.
type Method struct{}

  // Name is the method name.
  Name string

  // PkgPath is the package path that qualifies a lower case (unexported) method name. It is empty for upper case (exported) method names. The combination of PkgPath and Name uniquely identifies a method in a method set. See https://golang.org/ref/spec#Uniqueness_of_identifiers
  PkgPath string

  // method type
  Type Type

  // func with receiver as first argument
  Func Value

  // index for Type.Method
  Index int

  // IsExported reports whether the method is exported.
  func (v Method) IsExported() bool

// A StructField describes a single field in a struct.
type StructField struct{}

  // Name is the field name.
  Name string

  // PkgPath is the package path that qualifies a lower case (unexported) field name. It is empty for upper case (exported) field names. See https://golang.org/ref/spec#Uniqueness_of_identifiers
  PkgPath string

  // field type
  Type Type

  // field tag string
  Tag StructTag

  // offset within struct, in bytes
  Offset uintptr

  // index sequence for Type.FieldByIndex
  Index []int

  // is an embedded field
  Anonymous bool

  // IsExported reports whether the field is exported.
  func (v StructField) IsExported() bool

// A StructTag is the tag string in a struct field.
type StructTag struct{}

  // Get returns the value associated with key in the tag string. If there is no such key in the tag, Get returns the empty string. If the tag does not have the conventional format, the value returned by Get is unspecified. To determine whether a tag is explicitly set to the empty string, use [StructTag.Lookup].
  func (v StructTag) Get(key string) string

  // Lookup returns the value associated with key in the tag string. If the key is present in the tag the value (which may be empty) is returned. Otherwise the returned value will be the empty string. The ok return value reports whether the value was explicitly set in the tag string. If the tag does not have the conventional format, the value returned by Lookup is unspecified.
  func (v StructTag) Lookup(key string) (value string, ok bool)

// TypeOf returns the reflection [Type] that represents the dynamic type of i. If i is a nil interface value, TypeOf returns nil.
func TypeOf(i any) Type

// TypeFor returns the [Type] that represents the type argument T.
func TypeFor() Type

// PtrTo returns the pointer type with element t. For example, if t represents type Foo, PtrTo(t) represents *Foo.
func PtrTo(t Type) Type

// PointerTo returns the pointer type with element t. For example, if t represents type Foo, PointerTo(t) represents *Foo.
func PointerTo(t Type) Type

// ChanOf returns the channel type with the given direction and element type. For example, if t represents int, ChanOf(RecvDir, t) represents <-chan int.
func ChanOf(dir ChanDir, t Type) Type

// FuncOf returns the function type with the given argument and result types. For example if k represents int and e represents string, FuncOf([]Type{k}, []Type{e}, false) represents func(int) string.
func FuncOf(in, out []Type, variadic bool) Type

// SliceOf returns the slice type with element type t. For example, if t represents int, SliceOf(t) represents []int.
func SliceOf(t Type) Type

// StructOf returns the struct type containing fields. The Offset and Index fields are ignored and computed as they would be by the compiler.
func StructOf(fields []StructField) Type

// ArrayOf returns the array type with the given length and element type. For example, if t represents int, ArrayOf(5, t) represents [5]int.
func ArrayOf(length int, elem Type) Type

// A ValueError occurs when a Value method is invoked on a [Value] that does not support it. Such cases are documented in the description of each method.
type ValueError struct{}

  // Method recorded by `ValueError`. Access this field on the reflect package’s `ValueError` value.
  Method string

  // Kind recorded by `ValueError`. Access this field on the reflect package’s `ValueError` value.
  Kind Kind

  // Format the error for display. Use `errors.Is` or `errors.As` when checking its cause.
  func (v ValueError) Error() string

// TypeAssert is semantically equivalent to:
func TypeAssert(v Value) (T, bool)

// StringHeader is the runtime representation of a string. It cannot be used safely or portably and its representation may change in a later release. Moreover, the Data field is not sufficient to guarantee the data it references will not be garbage collected, so programs must keep a separate, correctly typed pointer to the underlying data.
type StringHeader struct{}

  // Data recorded by `StringHeader`. Access this field on the reflect package’s `StringHeader` value.
  Data uintptr

  // Length of the data described by this entry. Check it before slicing the backing buffer.
  Len int

// SliceHeader is the runtime representation of a slice. It cannot be used safely or portably and its representation may change in a later release. Moreover, the Data field is not sufficient to guarantee the data it references will not be garbage collected, so programs must keep a separate, correctly typed pointer to the underlying data.
type SliceHeader struct{}

  // Data recorded by `SliceHeader`. Access this field on the reflect package’s `SliceHeader` value.
  Data uintptr

  // Length of the data described by this entry. Check it before slicing the backing buffer.
  Len int

  // Cap recorded by `SliceHeader`. Access this field on the reflect package’s `SliceHeader` value.
  Cap int

// Append appends the values x to a slice s and returns the resulting slice. As in Go, each x's value must be assignable to the slice's element type.
func Append(s Value, x ...Value) Value

// AppendSlice appends a slice t to a slice s and returns the resulting slice. The slices s and t must have the same element type.
func AppendSlice(s, t Value) Value

// Copy copies the contents of src into dst until either dst has been filled or src has been exhausted. It returns the number of elements copied. Dst and src each must have kind [Slice] or [Array], and dst and src must have the same element type. It dst is an [Array], it panics if [Value.CanSet] returns false.
func Copy(dst, src Value) int

// A SelectDir describes the communication direction of a select case.
type SelectDir struct{}

// case Chan <- Send
const SelectSend SelectDir

// case <-Chan:
const SelectRecv SelectDir

// default
const SelectDefault SelectDir

// A SelectCase describes a single case in a select operation. The kind of case depends on Dir, the communication direction.
type SelectCase struct{}

  // direction of case
  Dir SelectDir

  // channel to use (for send or receive)
  Chan Value

  // value to send (for send)
  Send Value

// Select executes a select operation described by the list of cases. Like the Go select statement, it blocks until at least one of the cases can proceed, makes a uniform pseudo-random choice, and then executes that case. It returns the index of the chosen case and, if that case was a receive operation, the value received and a boolean indicating whether the value corresponds to a send on the channel (as opposed to a zero value received because the channel is closed). Select supports a maximum of 65536 cases.
func Select(cases []SelectCase) (chosen int, recv Value, recvOK bool)

// MakeSlice creates a new zero-initialized slice value for the specified slice type, length, and capacity.
func MakeSlice(typ Type, len, cap int) Value

// SliceAt returns a [Value] representing a slice whose underlying data starts at p, with length and capacity equal to n.
func SliceAt(typ Type, p unsafe.Pointer, n int) Value

// MakeChan creates a new channel with the specified type and buffer size.
func MakeChan(typ Type, buffer int) Value

// MakeMap creates a new map with the specified type.
func MakeMap(typ Type) Value

// MakeMapWithSize creates a new map with the specified type and initial space for approximately n elements.
func MakeMapWithSize(typ Type, n int) Value

// Indirect returns the value that v points to. If v is a nil pointer, Indirect returns a zero Value. If v is not a pointer, Indirect returns v.
func Indirect(v Value) Value

// ValueOf returns a new Value initialized to the concrete value stored in the interface i. ValueOf(nil) returns the zero Value.
func ValueOf(i any) Value

// Zero returns a Value representing the zero value for the specified type. The result is different from the zero value of the Value struct, which represents no value at all. For example, Zero(TypeOf(42)) returns a Value with Kind [Int] and value 0. The returned value is neither addressable nor settable.
func Zero(typ Type) Value

// New returns a Value representing a pointer to a new zero value for the specified type. That is, the returned Value's Type is [PointerTo](typ).
func New(typ Type) Value

// NewAt returns a Value representing a pointer to a value of the specified type, using p as that pointer.
func NewAt(typ Type, p unsafe.Pointer) Value

// VisibleFields returns all the visible fields in t, which must be a struct type. A field is defined as visible if it's accessible directly with a FieldByName call. The returned fields include fields inside anonymous struct members and unexported fields. They follow the same order found in the struct, with anonymous fields followed immediately by their promoted fields.
func VisibleFields(t Type) []StructField
