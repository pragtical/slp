import std.variant;

/// Back-end type seldom used directly by user code. Two commonly-used types using `VariantN` are:
struct VariantN(size_t maxDataSize, AllowedTypesParam...);

/// Returns an array of variants constructed from `args`.
Variant[] variantArray(T...)(T args);
