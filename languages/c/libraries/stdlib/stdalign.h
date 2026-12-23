/// **C11–C17** Spell `_Alignas` as `alignas` in a declaration such as
/// `alignas(double) unsigned char storage[sizeof(double)];`.
/// C23 makes `alignas` a keyword and leaves this header empty.
#define alignas

/// **C11–C17** Get a type's alignment in bytes, for example
/// `alignof(double)`. In C23 this is a keyword and needs no header.
#define alignof

/// **C11–C17** Test this macro after including `<stdalign.h>` to detect the
/// `alignas` alias. It was removed when C23 introduced the keyword.
#define __alignas_is_defined

/// **C11–C17** Indicates that the `alignof` macro is defined. C23 removed
/// this indicator along with the alias.
#define __alignof_is_defined
