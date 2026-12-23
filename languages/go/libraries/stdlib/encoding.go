// Package encoding defines interfaces shared by other packages that convert data to and from byte-level and textual representations.
package encoding // import "encoding"

// BinaryMarshaler is the interface implemented by an object that can marshal itself into a binary form.
type BinaryMarshaler struct{}

  // Marshal binary for `BinaryMarshaler`. Check the returned error before using the result.
  func (v BinaryMarshaler) MarshalBinary() (data []byte, err error)

// BinaryUnmarshaler is the interface implemented by an object that can unmarshal a binary representation of itself.
type BinaryUnmarshaler struct{}

  // Unmarshal binary for `BinaryUnmarshaler`. Check the returned error before using the result.
  func (v BinaryUnmarshaler) UnmarshalBinary(data []byte) error

// BinaryAppender is the interface implemented by an object that can append the binary representation of itself. If a type implements both [BinaryAppender] and [BinaryMarshaler], then v.MarshalBinary() must be semantically identical to v.AppendBinary(nil).
type BinaryAppender struct{}

  // AppendBinary appends the binary representation of itself to the end of b (allocating a larger slice if necessary) and returns the updated slice.
  func (v BinaryAppender) AppendBinary(b []byte) ([]byte, error)

// TextMarshaler is the interface implemented by an object that can marshal itself into a textual form.
type TextMarshaler struct{}

  // Marshal text for `TextMarshaler`. Check the returned error before using the result.
  func (v TextMarshaler) MarshalText() (text []byte, err error)

// TextUnmarshaler is the interface implemented by an object that can unmarshal a textual representation of itself.
type TextUnmarshaler struct{}

  // Unmarshal text for `TextUnmarshaler`. Check the returned error before using the result.
  func (v TextUnmarshaler) UnmarshalText(text []byte) error

// TextAppender is the interface implemented by an object that can append the textual representation of itself. If a type implements both [TextAppender] and [TextMarshaler], then v.MarshalText() must be semantically identical to v.AppendText(nil).
type TextAppender struct{}

  // AppendText appends the textual representation of itself to the end of b (allocating a larger slice if necessary) and returns the updated slice.
  func (v TextAppender) AppendText(b []byte) ([]byte, error)
