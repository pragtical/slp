/// nullptr_t is the type of the predefined null pointer constant, nullptr. It is a distinct type that is not itself a pointer type. It can be implicitly converted to any pointer type or bool, and the result is the null pointer value of that type or false respectively. No type other than nullptr_t itself can be converted or explicitly cast to nullptr_t.
/// [cppreference](https://en.cppreference.com/w/c/types/nullptr_t)
typedef struct nullptr_t nullptr_t;

/// The macro offsetof expands to an integer constant expression of type size_t, the value of which is the offset, in bytes, from the beginning of an object of specified type to its specified subobject, including padding if any.
/// [cppreference](https://en.cppreference.com/w/c/types/offsetof)
#define offsetof(type, member)
