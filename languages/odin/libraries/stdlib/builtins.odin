// Return the current element count. Allocated capacity can be larger than the logical length.
len :: proc(value) -> int
// Cap for `builtins`. Returns `int`.
cap :: proc(value) -> int
// Size of for `builtins`. Returns `int`.
size_of :: proc(T) -> int
// Type of for `builtins`. Returns `typeid`.
type_of :: proc(value) -> typeid
// Assert for `builtins`. Usage: `.assert(condition)`.
assert :: proc(condition: bool) -> void
// Delete for `builtins`. Returns `Allocator_Error`.
delete :: proc(value) -> Allocator_Error
