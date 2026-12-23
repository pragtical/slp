// Return the number of elements in an array or slice, or the byte length of a string.
export fn len(value) size;

// Evaluate the size of a type in bytes, including padding required by its layout.
export fn size(type) size;

// Abort if the condition is false. Supply an explanatory message for an invariant violation.
export fn assert(condition: bool, message: str) void;
