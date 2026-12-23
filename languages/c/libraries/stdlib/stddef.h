/// Unsigned result type of `sizeof`. Use `%zu` with `printf`.
typedef struct size_t size_t;
/// Signed difference between two pointers into the same array. Print with `%td`.
typedef struct ptrdiff_t ptrdiff_t;
/// Wide character code unit. Its width depends on the implementation.
typedef struct wchar_t wchar_t;
/// Type whose alignment covers the alignment requirements of the fundamental scalar types.
typedef struct max_align_t max_align_t;
/// Null pointer constant. Compare a pointer with `NULL` before dereferencing an optional
/// result.
#define NULL
