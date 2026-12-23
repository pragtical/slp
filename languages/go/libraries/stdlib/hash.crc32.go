// Package crc32 implements the 32-bit cyclic redundancy check, or CRC-32, checksum.
package crc32 // import "hash/crc32"

// The size of a CRC-32 checksum in bytes.
const Size

// IEEE is by far and away the most common CRC-32 polynomial. Used by ethernet (IEEE 802.3), v.42, fddi, gzip, zip, png, ...
const IEEE

// Castagnoli's polynomial, used in iSCSI. Has better error detection characteristics than IEEE. https://dx.doi.org/10.1109/26.231911
const Castagnoli

// Koopman's polynomial. Also has better error detection characteristics than IEEE. https://dx.doi.org/10.1109/DSN.2002.1028931
const Koopman

// Table is a 256-word table representing the polynomial for efficient processing.
type Table struct{}

// IEEETable is the table for the [IEEE] polynomial.
var IEEETable

// MakeTable returns a [Table] constructed from the specified polynomial. The contents of this [Table] must not be modified.
func MakeTable(poly uint32) *Table

// New creates a new [hash.Hash32] computing the CRC-32 checksum using the polynomial represented by the [Table]. Its Sum method will lay the value out in big-endian byte order. The returned Hash32 also implements [encoding.BinaryMarshaler] and [encoding.BinaryUnmarshaler] to marshal and unmarshal the internal state of the hash.
func New(tab *Table) hash.Hash32

// NewIEEE creates a new [hash.Hash32] computing the CRC-32 checksum using the [IEEE] polynomial. Its Sum method will lay the value out in big-endian byte order. The returned Hash32 also implements [encoding.BinaryMarshaler] and [encoding.BinaryUnmarshaler] to marshal and unmarshal the internal state of the hash.
func NewIEEE() hash.Hash32

// Update returns the result of adding the bytes in p to the crc.
func Update(crc uint32, tab *Table, p []byte) uint32

// Checksum returns the CRC-32 checksum of data using the polynomial represented by the [Table].
func Checksum(data []byte, tab *Table) uint32

// ChecksumIEEE returns the CRC-32 checksum of data using the [IEEE] polynomial.
func ChecksumIEEE(data []byte) uint32
