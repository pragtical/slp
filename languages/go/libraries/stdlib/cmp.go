// Package cmp provides types and functions related to comparing ordered values.
package cmp // import "cmp"

// Ordered is a constraint that permits any ordered type: any type that supports the operators < <= >= >. If future releases of Go add new ordered types, this constraint will be modified to include them.
type Ordered struct{}

// Less reports whether x is less than y. For floating-point types, a NaN is considered less than any non-NaN, and -0.0 is not less than (is equal to) 0.0.
func Less(x, y T) bool

// Compare returns
func Compare(x, y T) int

// Or returns the first of its arguments that is not equal to the zero value. If no argument is non-zero, it returns the zero value.
func Or(vals ...T) T
