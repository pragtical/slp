// Package uuid provides support for generating and manipulating UUIDs.
package uuid // import "uuid"

// A UUID is a Universally Unique Identifier as specified in RFC 9562.
type UUID struct{}

  // String returns the string representation of u.
  func (v UUID) String() string

  // MarshalText implements the [encoding.TextMarshaler] interface. The encoding is the same as returned by [UUID.String]
  func (v UUID) MarshalText() ([]byte, error)

  // AppendText implements the [encoding.TextAppender] interface. The encoding is the same as returned by [UUID.String]
  func (v UUID) AppendText(b []byte) ([]byte, error)

  // UnmarshalText implements the [encoding.TextUnmarshaler] interface. The UUID is expected in a form accepted by [Parse].
  func (v UUID) UnmarshalText(b []byte) error

  // Compare compares the UUID u with v. If u is before v, it returns -1. If u is after v, it returns +1. If they are the same, it returns 0.
  func (v UUID) Compare(v UUID) int

// Parse returns the UUID represented by s.
func Parse(s string) (UUID, error)

// MustParse returns the UUID represented by s.
func MustParse(s string) UUID

// New returns a new UUID.
func New() UUID

// Nil returns the Nil UUID 00000000-0000-0000-0000-000000000000.
func Nil() UUID

// Max returns the Max UUID ffffffff-ffff-ffff-ffff-ffffffffffff.
func Max() UUID

// NewV4 returns a new version 4 UUID.
func NewV4() UUID

// NewV7 returns a new version 7 UUID.
func NewV7() UUID
