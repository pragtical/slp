// The toml package provides constraints and definitions from `encoding/toml`.
// Import with `import "encoding/toml"`.
package toml

// Marshal returns the TOML encoding of v.
Marshal: func(v: _) -> string

// Unmarshal parses the TOML to a CUE expression.
Unmarshal: func(data: bytes | string) -> _
