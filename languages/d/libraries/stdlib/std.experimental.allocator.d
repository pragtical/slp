import std.experimental.allocator;

/// Dynamically allocates (using `alloc`) and then creates in the memory allocated an object of type `T`, using `args` (if any) for its initialization. Initialization occurs in the memory allocated and is otherwise semantically the same as `T(args)`. (Note that using `alloc.make!(T[])` creates a pointer to an (empty) array of `T`s, not an array. To use an allocator to allocate and initialize an array, use `alloc.makeArray!T` described below.)
auto make(T, Allocator, A...)(auto ref Allocator alloc, auto ref A args);

/// Create an array of `T` with `length` elements using `alloc`. The array is either default-initialized, filled with copies of `init`, or initialized with values fetched from `range`.
T[] makeArray(T, Allocator)(auto ref Allocator alloc, size_t length);

/// Create an array of `T` with `length` elements using `alloc`. The array is either default-initialized, filled with copies of `init`, or initialized with values fetched from `range`.
T[] makeArray(T, Allocator)(auto ref Allocator alloc, size_t length, T init);

/// Create an array of `T` with `length` elements using `alloc`. The array is either default-initialized, filled with copies of `init`, or initialized with values fetched from `range`.
T[] makeArray(T, Allocator, R)(auto ref Allocator alloc, R range);

/// Grows `array` by appending `delta` more elements. The needed memory is allocated using `alloc`. The extra elements added are either default- initialized, filled with copies of `init`, or initialized with values fetched from `range`.
bool expandArray(T, Allocator);

/// Grows `array` by appending `delta` more elements. The needed memory is allocated using `alloc`. The extra elements added are either default- initialized, filled with copies of `init`, or initialized with values fetched from `range`.
bool expandArray(T, Allocator);

/// Grows `array` by appending `delta` more elements. The needed memory is allocated using `alloc`. The extra elements added are either default- initialized, filled with copies of `init`, or initialized with values fetched from `range`.
bool expandArray(T, Allocator, R);

/// Shrinks an array by `delta` elements.
bool shrinkArray(T, Allocator);

/// Destroys and then deallocates (using `alloc`) the object pointed to by a pointer, the class object referred to by a `class` or `interface` reference, or an entire array. It is assumed the respective entities had been allocated with the same allocator.
void dispose(A, T)(auto ref A alloc, auto ref T* p);

/// Destroys and then deallocates (using `alloc`) the object pointed to by a pointer, the class object referred to by a `class` or `interface` reference, or an entire array. It is assumed the respective entities had been allocated with the same allocator.
void dispose(A, T)(auto ref A alloc, auto ref T p);

/// Destroys and then deallocates (using `alloc`) the object pointed to by a pointer, the class object referred to by a `class` or `interface` reference, or an entire array. It is assumed the respective entities had been allocated with the same allocator.
void dispose(A, T)(auto ref A alloc, auto ref T[] array);

/// Allocates a multidimensional array of elements of type T.
auto makeMultidimensionalArray(T, Allocator, size_t N)(auto ref Allocator alloc, size_t[N] lengths...);

/// Destroys and then deallocates a multidimensional array, assuming it was created with makeMultidimensionalArray and the same allocator was used.
void disposeMultidimensionalArray(T, Allocator)(auto ref Allocator alloc, auto ref T[] array);

/// Returns a dynamically-typed `CAllocator` built around a given statically- typed allocator `a` of type `A`. Passing a pointer to the allocator creates a dynamic allocator around the allocator pointed to by the pointer, without attempting to copy or move it. Passing the allocator by value or reference behaves as follows.
RCIAllocator allocatorObject(A)(auto ref A a);

/// Returns a dynamically-typed `CAllocator` built around a given statically- typed allocator `a` of type `A`. Passing a pointer to the allocator creates a dynamic allocator around the allocator pointed to by the pointer, without attempting to copy or move it. Passing the allocator by value or reference behaves as follows.
RCIAllocator allocatorObject(A)(A* pa);
/// Expose an allocator through a shared allocator interface for use across threads.
RCISharedAllocator sharedAllocatorObject(A)(auto ref A a);
/// Expose an allocator through a shared allocator interface for use across threads.
RCISharedAllocator sharedAllocatorObject(A)(A* pa);

/// Implementation of `IAllocator` using `Allocator`. This adapts a statically-built allocator type to `IAllocator` that is directly usable by non-templated code.
class CAllocatorImpl(Allocator, Flag!"indirect" indirect = No.indirect);

/// Implementation of `ISharedAllocator` using `Allocator`. This adapts a statically-built, shareable across threads, allocator type to `ISharedAllocator` that is directly usable by non-templated code.
class CSharedAllocatorImpl(Allocator, Flag!"indirect" indirect = No.indirect);

/// Stores an allocator object in thread-local storage (i.e. non-`shared` D global). `ThreadLocal!A` is a subtype of `A` so it appears to implement `A`'s allocator primitives.
struct ThreadLocal(A);
