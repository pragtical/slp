// Package structs defines marker types that can be used as struct fields to modify the properties of a struct.
package structs // import "structs"

// HostLayout marks a struct as using host memory layout. A struct with a field of type HostLayout will be laid out in memory according to host expectations, generally following the host's C ABI.
type HostLayout struct{}
