/// Qualify names in `std::pmr` after including `<memory_resource>`.
namespace std {
  /// Qualify names in `std::pmr` after including `<memory_resource>`.
  namespace pmr {
    /// Gets the default memory resource pointer.
    /// [cppreference](https://en.cppreference.com/w/cpp/memory/get_default_resource)
    std::pmr::memory_resource* get_default_resource();
    /// The class std::pmr::memory_resource is an abstract interface to an unbounded set of classes encapsulating memory resources.
    /// [cppreference](https://en.cppreference.com/w/cpp/memory/memory_resource)
    class memory_resource {
      /// Allocates storage with a size of at least bytes bytes, aligned to the specified alignment.
      /// [cppreference](https://en.cppreference.com/w/cpp/memory/memory_resource/allocate)
      void* allocate(std::size_t bytes, std::size_t alignment = alignof(std::max_align_t));
      /// Deallocates the storage pointed to by p. p shall have been returned by a prior call to allocate(bytes, alignment) on a memory_resource that compares equal to *this, and the storage it points to shall not yet have been deallocated.
      /// [cppreference](https://en.cppreference.com/w/cpp/memory/memory_resource/deallocate)
      void deallocate(void* p, std::size_t bytes, std::size_t alignment = alignof(std::max_align_t));
      /// Allocates storage with a size of at least bytes bytes, aligned to the specified alignment.
      /// [cppreference](https://en.cppreference.com/w/cpp/memory/memory_resource/do_allocate)
      virtual void* do_allocate(std::size_t bytes, std::size_t alignment);
      /// Deallocates the storage pointed to by p.
      /// [cppreference](https://en.cppreference.com/w/cpp/memory/memory_resource/do_deallocate)
      virtual void do_deallocate(void* p, std::size_t bytes, std::size_t alignment);
      /// Compares *this for equality with other.
      /// [cppreference](https://en.cppreference.com/w/cpp/memory/memory_resource/do_is_equal)
      virtual bool do_is_equal(const std::pmr::memory_resource& other);
      /// Compares *this for equality with other. Two memory_resources compare equal if and only if memory allocated from one memory_resource can be deallocated from the other and vice versa.
      /// [cppreference](https://en.cppreference.com/w/cpp/memory/memory_resource/is_equal)
      bool is_equal(const memory_resource& other);
    };
    /// The class std::pmr::monotonic_buffer_resource is a special-purpose memory resource class that releases the allocated memory only when the resource is destroyed. It is intended for very fast memory allocations in situations where memory is used to build up a few objects and then is released all at once.
    /// [cppreference](https://en.cppreference.com/w/cpp/memory/monotonic_buffer_resource)
    class monotonic_buffer_resource {
      /// Allocates storage with a size of at least bytes bytes, aligned to the specified alignment.
      /// [cppreference](https://en.cppreference.com/w/cpp/memory/memory_resource/allocate)
      void* allocate(std::size_t bytes, std::size_t alignment = alignof(std::max_align_t));
      /// Deallocates the storage pointed to by p. p shall have been returned by a prior call to allocate(bytes, alignment) on a memory_resource that compares equal to *this, and the storage it points to shall not yet have been deallocated.
      /// [cppreference](https://en.cppreference.com/w/cpp/memory/memory_resource/deallocate)
      void deallocate(void* p, std::size_t bytes, std::size_t alignment = alignof(std::max_align_t));
      /// Allocates storage with a size of at least bytes bytes, aligned to the specified alignment.
      /// [cppreference](https://en.cppreference.com/w/cpp/memory/memory_resource/do_allocate)
      virtual void* do_allocate(std::size_t bytes, std::size_t alignment);
      /// Deallocates the storage pointed to by p.
      /// [cppreference](https://en.cppreference.com/w/cpp/memory/memory_resource/do_deallocate)
      virtual void do_deallocate(void* p, std::size_t bytes, std::size_t alignment);
      /// Compares *this for equality with other.
      /// [cppreference](https://en.cppreference.com/w/cpp/memory/memory_resource/do_is_equal)
      virtual bool do_is_equal(const std::pmr::memory_resource& other);
      /// Compares *this for equality with other. Two memory_resources compare equal if and only if memory allocated from one memory_resource can be deallocated from the other and vice versa.
      /// [cppreference](https://en.cppreference.com/w/cpp/memory/memory_resource/is_equal)
      bool is_equal(const memory_resource& other);
      /// Releases all allocated memory by calling the deallocate function on the upstream memory resource as necessary. Resets current buffer and next buffer size to their initial values at construction.
      /// [cppreference](https://en.cppreference.com/w/cpp/memory/monotonic_buffer_resource/release)
      void release();
      /// Returns a pointer to the upstream memory resource. This is the same value as the upstream argument passed to the constructor of this object.
      /// [cppreference](https://en.cppreference.com/w/cpp/memory/monotonic_buffer_resource/upstream_resource)
      std::pmr::memory_resource* upstream_resource();
    };
    /// Returns a pointer to a memory_resource that uses the global operator new and operator delete to allocate memory.
    /// [cppreference](https://en.cppreference.com/w/cpp/memory/new_delete_resource)
    std::pmr::memory_resource* new_delete_resource();
    /// Returns a pointer to a memory_resource that doesn't perform any allocation.
    /// [cppreference](https://en.cppreference.com/w/cpp/memory/null_memory_resource)
    std::pmr::memory_resource* null_memory_resource();
    /// The class template std::pmr::polymorphic_allocator is an Allocator which exhibits different allocation behavior depending upon the std::pmr::memory_resource from which it is constructed. 
    /// [cppreference](https://en.cppreference.com/w/cpp/memory/polymorphic_allocator)
    class polymorphic_allocator {
      /// Allocates storage for n objects of type T using the underlying memory resource. Equivalent to return static_cast<T*>(resource()->allocate(n * sizeof(T), alignof(T)));.
      /// [cppreference](https://en.cppreference.com/w/cpp/memory/polymorphic_allocator/allocate)
      T* allocate(std::size_t n);
      /// Constructs an object in allocated, but not initialized storage pointed to by p the provided constructor arguments. If the object is of type that itself uses allocators, or if it is std::pair, passes *this down to the constructed object.
      /// [cppreference](https://en.cppreference.com/w/cpp/memory/polymorphic_allocator/construct)
      void construct(U* p, Args&&... args);
      /// Constructs an object in allocated, but not initialized storage pointed to by p the provided constructor arguments. If the object is of type that itself uses allocators, or if it is std::pair, passes *this down to the constructed object.
      /// [cppreference](https://en.cppreference.com/w/cpp/memory/polymorphic_allocator/construct)
      void construct(std::pair<T1, T2>* p, std::piecewise_construct_t, std::tuple<Args1...> x, std::tuple<Args2...> y);
      /// Constructs an object in allocated, but not initialized storage pointed to by p the provided constructor arguments. If the object is of type that itself uses allocators, or if it is std::pair, passes *this down to the constructed object.
      /// [cppreference](https://en.cppreference.com/w/cpp/memory/polymorphic_allocator/construct)
      void construct(std::pair<T1, T2>* p);
      /// Constructs an object in allocated, but not initialized storage pointed to by p the provided constructor arguments. If the object is of type that itself uses allocators, or if it is std::pair, passes *this down to the constructed object.
      /// [cppreference](https://en.cppreference.com/w/cpp/memory/polymorphic_allocator/construct)
      void construct(std::pair<T1, T2>* p, U&& x, V&& y);
      /// Constructs an object in allocated, but not initialized storage pointed to by p the provided constructor arguments. If the object is of type that itself uses allocators, or if it is std::pair, passes *this down to the constructed object.
      /// [cppreference](https://en.cppreference.com/w/cpp/memory/polymorphic_allocator/construct)
      void construct(std::pair<T1, T2>* p, const std::pair<U, V>& xy);
      /// Constructs an object in allocated, but not initialized storage pointed to by p the provided constructor arguments. If the object is of type that itself uses allocators, or if it is std::pair, passes *this down to the constructed object.
      /// [cppreference](https://en.cppreference.com/w/cpp/memory/polymorphic_allocator/construct)
      void construct(std::pair<T1, T2>* p, std::pair<U, V>&& xy);
      /// Constructs an object in allocated, but not initialized storage pointed to by p the provided constructor arguments. If the object is of type that itself uses allocators, or if it is std::pair, passes *this down to the constructed object.
      /// [cppreference](https://en.cppreference.com/w/cpp/memory/polymorphic_allocator/construct)
      void construct(std::pair<T1, T2>* p, NonPair&& non_pair);
      /// Deallocates the storage pointed to by p, which must have been allocated from a std::pmr::memory_resource x that compares equal to *resource() using x.allocate(n * sizeof(T), alignof(T)).
      /// [cppreference](https://en.cppreference.com/w/cpp/memory/polymorphic_allocator/deallocate)
      void deallocate(T* p, std::size_t n);
      /// Destroys the object pointed to by p, as if by calling p->~U().
      /// [cppreference](https://en.cppreference.com/w/cpp/memory/polymorphic_allocator/destroy)
      void destroy(U* p);
      /// Returns the memory resource pointer used by this polymorphic allocator.
      /// [cppreference](https://en.cppreference.com/w/cpp/memory/polymorphic_allocator/resource)
      std::pmr::memory_resource* resource();
      /// Returns a default-constructed polymorphic_allocator object.
      /// [cppreference](https://en.cppreference.com/w/cpp/memory/polymorphic_allocator/select_on_container_copy_construction)
      polymorphic_allocator select_on_container_copy_construction();
    };
    /// std::pmr::pool_options is a set of constructor options for pool resources including std::pmr::synchronized_pool_resource and std::pmr::unsynchronized_pool_resource.
    /// [cppreference](https://en.cppreference.com/w/cpp/memory/pool_options)
    class pool_options {
      /// std::pmr::pool_options is a set of constructor options for pool resources including std::pmr::synchronized_pool_resource and std::pmr::unsynchronized_pool_resource.
      /// [cppreference](https://en.cppreference.com/w/cpp/memory/pool_options)
      extern auto largest_required_pool_block;
      /// std::pmr::pool_options is a set of constructor options for pool resources including std::pmr::synchronized_pool_resource and std::pmr::unsynchronized_pool_resource.
      /// [cppreference](https://en.cppreference.com/w/cpp/memory/pool_options)
      extern auto max_blocks_per_chunk;
    };
    /// If r is not null, sets the default memory resource pointer to r; otherwise, sets the default memory resource pointer to std::pmr::new_delete_resource().
    /// [cppreference](https://en.cppreference.com/w/cpp/memory/set_default_resource)
    std::pmr::memory_resource* set_default_resource(std::pmr::memory_resource* r);
    /// The class std::pmr::synchronized_pool_resource is a general-purpose memory resource class with the following properties:
    /// [cppreference](https://en.cppreference.com/w/cpp/memory/synchronized_pool_resource)
    class synchronized_pool_resource {
      /// Allocates storage with a size of at least bytes bytes, aligned to the specified alignment.
      /// [cppreference](https://en.cppreference.com/w/cpp/memory/memory_resource/allocate)
      void* allocate(std::size_t bytes, std::size_t alignment = alignof(std::max_align_t));
      /// Deallocates the storage pointed to by p. p shall have been returned by a prior call to allocate(bytes, alignment) on a memory_resource that compares equal to *this, and the storage it points to shall not yet have been deallocated.
      /// [cppreference](https://en.cppreference.com/w/cpp/memory/memory_resource/deallocate)
      void deallocate(void* p, std::size_t bytes, std::size_t alignment = alignof(std::max_align_t));
      /// Allocates storage with a size of at least bytes bytes, aligned to the specified alignment.
      /// [cppreference](https://en.cppreference.com/w/cpp/memory/memory_resource/do_allocate)
      virtual void* do_allocate(std::size_t bytes, std::size_t alignment);
      /// Deallocates the storage pointed to by p.
      /// [cppreference](https://en.cppreference.com/w/cpp/memory/memory_resource/do_deallocate)
      virtual void do_deallocate(void* p, std::size_t bytes, std::size_t alignment);
      /// Compares *this for equality with other.
      /// [cppreference](https://en.cppreference.com/w/cpp/memory/memory_resource/do_is_equal)
      virtual bool do_is_equal(const std::pmr::memory_resource& other);
      /// Compares *this for equality with other. Two memory_resources compare equal if and only if memory allocated from one memory_resource can be deallocated from the other and vice versa.
      /// [cppreference](https://en.cppreference.com/w/cpp/memory/memory_resource/is_equal)
      bool is_equal(const memory_resource& other);
      /// Returns the options that controls the pooling behavior of this resource.
      /// [cppreference](https://en.cppreference.com/w/cpp/memory/synchronized_pool_resource/options)
      std::pmr::pool_options options();
      /// Releases all memory owned by this resource by calling the deallocate function of the upstream memory resource as needed.
      /// [cppreference](https://en.cppreference.com/w/cpp/memory/synchronized_pool_resource/release)
      void release();
      /// Returns a pointer to the upstream memory resource. This is the same value as the upstream argument passed to the constructor of this object.
      /// [cppreference](https://en.cppreference.com/w/cpp/memory/synchronized_pool_resource/upstream_resource)
      std::pmr::memory_resource* upstream_resource();
    };
    /// The class std::pmr::unsynchronized_pool_resource is a general-purpose memory resource class with the following properties:
    /// [cppreference](https://en.cppreference.com/w/cpp/memory/unsynchronized_pool_resource)
    class unsynchronized_pool_resource {
      /// Allocates storage with a size of at least bytes bytes, aligned to the specified alignment.
      /// [cppreference](https://en.cppreference.com/w/cpp/memory/memory_resource/allocate)
      void* allocate(std::size_t bytes, std::size_t alignment = alignof(std::max_align_t));
      /// Deallocates the storage pointed to by p. p shall have been returned by a prior call to allocate(bytes, alignment) on a memory_resource that compares equal to *this, and the storage it points to shall not yet have been deallocated.
      /// [cppreference](https://en.cppreference.com/w/cpp/memory/memory_resource/deallocate)
      void deallocate(void* p, std::size_t bytes, std::size_t alignment = alignof(std::max_align_t));
      /// Allocates storage with a size of at least bytes bytes, aligned to the specified alignment.
      /// [cppreference](https://en.cppreference.com/w/cpp/memory/memory_resource/do_allocate)
      virtual void* do_allocate(std::size_t bytes, std::size_t alignment);
      /// Deallocates the storage pointed to by p.
      /// [cppreference](https://en.cppreference.com/w/cpp/memory/memory_resource/do_deallocate)
      virtual void do_deallocate(void* p, std::size_t bytes, std::size_t alignment);
      /// Compares *this for equality with other.
      /// [cppreference](https://en.cppreference.com/w/cpp/memory/memory_resource/do_is_equal)
      virtual bool do_is_equal(const std::pmr::memory_resource& other);
      /// Compares *this for equality with other. Two memory_resources compare equal if and only if memory allocated from one memory_resource can be deallocated from the other and vice versa.
      /// [cppreference](https://en.cppreference.com/w/cpp/memory/memory_resource/is_equal)
      bool is_equal(const memory_resource& other);
      /// Returns the options that controls the pooling behavior of this resource.
      /// [cppreference](https://en.cppreference.com/w/cpp/memory/unsynchronized_pool_resource/options)
      std::pmr::pool_options options();
      /// Releases all memory owned by this resource by calling the deallocate function of the upstream memory resource as needed.
      /// [cppreference](https://en.cppreference.com/w/cpp/memory/unsynchronized_pool_resource/release)
      void release();
      /// Returns a pointer to the upstream memory resource. This is the same value as the upstream argument passed to the constructor of this object.
      /// [cppreference](https://en.cppreference.com/w/cpp/memory/unsynchronized_pool_resource/upstream_resource)
      std::pmr::memory_resource* upstream_resource();
    };
  }
}
