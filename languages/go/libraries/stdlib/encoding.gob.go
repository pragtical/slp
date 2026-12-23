// Package gob manages streams of gobs - binary values exchanged between an [Encoder] (transmitter) and a [Decoder] (receiver).
package gob // import "encoding/gob"

// A Decoder manages the receipt of type and data information read from the remote side of a connection. It is safe for concurrent use by multiple goroutines.
type Decoder struct{}

  // Decode reads the next value from the input stream and stores it in the data represented by the empty interface value. If e is nil, the value will be discarded. Otherwise, the value underlying e must be a pointer to the correct type for the next data item received. If the input is at EOF, Decode returns [io.EOF] and does not modify e.
  func (v Decoder) Decode(e any) error

  // DecodeValue reads the next value from the input stream. If v is the zero reflect.Value (v.Kind() == Invalid), DecodeValue discards the value. Otherwise, it stores the value into v. In that case, v must represent a non-nil pointer to data or be an assignable reflect.Value (v.CanSet()) If the input is at EOF, DecodeValue returns [io.EOF] and does not modify v.
  func (v Decoder) DecodeValue(v reflect.Value) error

// NewDecoder returns a new decoder that reads from the [io.Reader]. If r does not also implement [io.ByteReader], it will be wrapped in a [bufio.Reader].
func NewDecoder(r io.Reader) *Decoder

// An Encoder manages the transmission of type and data information to the other side of a connection. It is safe for concurrent use by multiple goroutines.
type Encoder struct{}

  // Encode transmits the data item represented by the empty interface value, guaranteeing that all necessary type information has been transmitted first. Passing a nil pointer to Encoder will panic, as they cannot be transmitted by gob.
  func (v Encoder) Encode(e any) error

  // EncodeValue transmits the data item represented by the reflection value, guaranteeing that all necessary type information has been transmitted first. Passing a nil pointer to EncodeValue will panic, as they cannot be transmitted by gob.
  func (v Encoder) EncodeValue(value reflect.Value) error

// NewEncoder returns a new encoder that will transmit on the [io.Writer].
func NewEncoder(w io.Writer) *Encoder

// CommonType holds elements of all types. It is a historical artifact, kept for binary compatibility and exported only for the benefit of the package's encoding of type descriptors. It is not intended for direct use by clients.
type CommonType struct{}

  // Name recorded by `CommonType`. Access this field on the gob package’s `CommonType` value.
  Name string

  // ID recorded by `CommonType`. Access this field on the gob package’s `CommonType` value.
  Id typeId

// GobEncoder is the interface describing data that provides its own representation for encoding values for transmission to a GobDecoder. A type that implements GobEncoder and GobDecoder has complete control over the representation of its data and may therefore contain things such as private fields, channels, and functions, which are not usually transmissible in gob streams.
type GobEncoder struct{}

  // GobEncode returns a byte slice representing the encoding of the receiver for transmission to a GobDecoder, usually of the same concrete type.
  func (v GobEncoder) GobEncode() ([]byte, error)

// GobDecoder is the interface describing data that provides its own routine for decoding transmitted values sent by a GobEncoder.
type GobDecoder struct{}

  // GobDecode overwrites the receiver, which must be a pointer, with the value represented by the byte slice, which was written by GobEncode, usually for the same concrete type.
  func (v GobDecoder) GobDecode([]byte) error

// RegisterName is like [Register] but uses the provided name rather than the type's default.
func RegisterName(name string, value any)

// Register records a type, identified by a value for that type, under its internal type name. That name will identify the concrete type of a value sent or received as an interface variable. Only types that will be transferred as implementations of interface values need to be registered. Expecting to be used only during initialization, it panics if the mapping between types and names is not a bijection.
func Register(value any)
