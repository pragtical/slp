// The csv package provides constraints and definitions from `encoding/csv`.
// Import with `import "encoding/csv"`.
package csv

// Encode encode the given list of lists to CSV.
Encode: func(x: _) -> string

// Decode reads in a csv into a list of lists.
Decode: func(r: bytes | string) -> [...]
