// The yaml package provides constraints and definitions from `encoding/yaml`.
// Import with `import "encoding/yaml"`.
package yaml

// Marshal returns the YAML encoding of v.
Marshal: func(v: _) -> string

// MarshalStream returns the YAML encoding of v.
MarshalStream: func(v: _) -> string

// Unmarshal parses the YAML to a CUE expression.
Unmarshal: func(data: bytes | string) -> _

// UnmarshalStream parses the YAML to a CUE list expression on success.
UnmarshalStream: func(data: bytes | string) -> _

// Validate validates YAML and confirms it is an instance of schema.
// If the YAML source is a stream, every object must match v.
Validate: (func(v: _ @schema()) -> validator(bytes | string)) | (func(b: bytes | string, v: _ @schema()) -> bool)

// ValidatePartial validates YAML and confirms it matches the constraints
// specified by v using unification. This means that b must be consistent with,
// but does not have to be an instance of v. If the YAML source is a stream,
// every object must match v.
ValidatePartial: (func(v: _ @schema()) -> validator(bytes | string)) | (func(b: bytes | string, v: _ @schema()) -> bool)
