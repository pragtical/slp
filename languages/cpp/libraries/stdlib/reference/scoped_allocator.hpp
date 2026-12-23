/// Qualify names in `std` after including `<scoped_allocator>`.
namespace std {
  /// The std::scoped_allocator_adaptor class template is an allocator which can be used with multilevel containers (vector of sets of lists of tuples of maps, etc). 
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/scoped_allocator_adaptor)
  class scoped_allocator_adaptor {
    /// Uses the outer allocator to allocate uninitialized storage.
    /// [cppreference](https://en.cppreference.com/w/cpp/memory/scoped_allocator_adaptor/allocate)
    pointer allocate(size_type n);
    /// Uses the outer allocator to allocate uninitialized storage.
    /// [cppreference](https://en.cppreference.com/w/cpp/memory/scoped_allocator_adaptor/allocate)
    pointer allocate(size_type n, const_void_pointer hint);
    /// Constructs an object in allocated, but not initialized storage pointed to by p using the outer allocator and the provided constructor arguments. If the object is of a type that itself uses allocators, or if it is std::pair(until C++20), passes the inner allocator down to the constructed object.
    /// [cppreference](https://en.cppreference.com/w/cpp/memory/scoped_allocator_adaptor/construct)
    void construct(T* p, Args&&... args);
    /// Constructs an object in allocated, but not initialized storage pointed to by p using the outer allocator and the provided constructor arguments. If the object is of a type that itself uses allocators, or if it is std::pair(until C++20), passes the inner allocator down to the constructed object.
    /// [cppreference](https://en.cppreference.com/w/cpp/memory/scoped_allocator_adaptor/construct)
    void construct(std::pair<T1, T2>* p, std::piecewise_construct_t, std::tuple<Args1...> x, std::tuple<Args2...> y);
    /// Constructs an object in allocated, but not initialized storage pointed to by p using the outer allocator and the provided constructor arguments. If the object is of a type that itself uses allocators, or if it is std::pair(until C++20), passes the inner allocator down to the constructed object.
    /// [cppreference](https://en.cppreference.com/w/cpp/memory/scoped_allocator_adaptor/construct)
    void construct(std::pair<T1, T2>* p);
    /// Constructs an object in allocated, but not initialized storage pointed to by p using the outer allocator and the provided constructor arguments. If the object is of a type that itself uses allocators, or if it is std::pair(until C++20), passes the inner allocator down to the constructed object.
    /// [cppreference](https://en.cppreference.com/w/cpp/memory/scoped_allocator_adaptor/construct)
    void construct(std::pair<T1, T2>* p, U&& x, V&& y);
    /// Constructs an object in allocated, but not initialized storage pointed to by p using the outer allocator and the provided constructor arguments. If the object is of a type that itself uses allocators, or if it is std::pair(until C++20), passes the inner allocator down to the constructed object.
    /// [cppreference](https://en.cppreference.com/w/cpp/memory/scoped_allocator_adaptor/construct)
    void construct(std::pair<T1, T2>* p, const std::pair<U, V>& xy);
    /// Constructs an object in allocated, but not initialized storage pointed to by p using the outer allocator and the provided constructor arguments. If the object is of a type that itself uses allocators, or if it is std::pair(until C++20), passes the inner allocator down to the constructed object.
    /// [cppreference](https://en.cppreference.com/w/cpp/memory/scoped_allocator_adaptor/construct)
    void construct(std::pair<T1, T2>* p, std::pair<U, V>&& xy);
    /// Uses the outer allocator to deallocate the storage referenced by p, by calling std::allocator_traits<OuterAlloc>::deallocate(outer_allocator(), p, n).
    /// [cppreference](https://en.cppreference.com/w/cpp/memory/scoped_allocator_adaptor/deallocate)
    void deallocate(pointer p, size_type n);
    /// Uses the outer allocator to call the destructor of the object pointed to by p, by calling
    /// [cppreference](https://en.cppreference.com/w/cpp/memory/scoped_allocator_adaptor/destroy)
    void destroy(T* p);
    /// Obtains a reference to the inner allocator used to declare this scoped_allocator_adaptor.
    /// [cppreference](https://en.cppreference.com/w/cpp/memory/scoped_allocator_adaptor/inner_allocator)
    inner_allocator_type& inner_allocator();
    /// Reports the maximum allocation size supported by the outer allocator, by calling std::allocator_traits<OuterAlloc>::max_size(outer_allocator()).
    /// [cppreference](https://en.cppreference.com/w/cpp/memory/scoped_allocator_adaptor/max_size)
    size_type max_size();
    /// Obtains a reference to the outer allocator used to declare this class.
    /// [cppreference](https://en.cppreference.com/w/cpp/memory/scoped_allocator_adaptor/outer_allocator)
    outer_allocator_type& outer_allocator();
    /// Creates a new instance of std::scoped_allocator_adaptor, where the outer allocator base class and each inner allocator subobject are obtained by calling std::allocator_traits<A>::select_on_container_copy_construction().
    /// [cppreference](https://en.cppreference.com/w/cpp/memory/scoped_allocator_adaptor/select_on_container_copy_construction)
    scoped_allocator_adaptor select_on_container_copy_construction();
  };
}
