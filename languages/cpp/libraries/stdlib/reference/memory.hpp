/// Qualify names in `std` after including `<memory>`.
namespace std {
  /// Obtains the actual address of the object or function arg, even in presence of overloaded operator&.
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/addressof)
  T* addressof(T& arg);
  /// Obtains the actual address of the object or function arg, even in presence of overloaded operator&.
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/addressof)
  const T* addressof(const T&&);
  /// Given a pointer ptr to a buffer of size space, returns a pointer aligned by the specified alignment for size number of bytes and decreases space argument by the number of bytes used for alignment. The first aligned address is returned.
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/align)
  void* align(std::size_t alignment, std::size_t size, void*& ptr, std::size_t& space);
  /// Constructs an object of type T and wraps it in a std::shared_ptr using args as the parameter list for the constructor of T. 
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/shared_ptr/allocate_shared)
  shared_ptr<T> allocate_shared(const Alloc& alloc, Args&&... args);
  /// Constructs an object of type T and wraps it in a std::shared_ptr using args as the parameter list for the constructor of T. 
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/shared_ptr/allocate_shared)
  shared_ptr<T> allocate_shared(const Alloc& alloc, std::size_t N);
  /// Constructs an object of type T and wraps it in a std::shared_ptr using args as the parameter list for the constructor of T. 
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/shared_ptr/allocate_shared)
  shared_ptr<T> allocate_shared(const Alloc& alloc);
  /// Constructs an object of type T and wraps it in a std::shared_ptr using args as the parameter list for the constructor of T. 
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/shared_ptr/allocate_shared)
  shared_ptr<T> allocate_shared(const Alloc& alloc, std::size_t N, const std::remove_extent_t<T>& u);
  /// Constructs an object of type T and wraps it in a std::shared_ptr using args as the parameter list for the constructor of T. 
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/shared_ptr/allocate_shared)
  shared_ptr<T> allocate_shared(const Alloc& alloc, const std::remove_extent_t<T>& u);
  /// Constructs an object of type T and wraps it in a std::shared_ptr using args as the parameter list for the constructor of T. 
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/shared_ptr/allocate_shared)
  shared_ptr<T> allocate_shared_for_overwrite(const Alloc& alloc);
  /// Constructs an object of type T and wraps it in a std::shared_ptr using args as the parameter list for the constructor of T. 
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/shared_ptr/allocate_shared)
  shared_ptr<T> allocate_shared_for_overwrite(const Alloc& alloc, std::size_t N);
  /// allocation_result specializations are returned from the allocate_at_least member function of appropriate Allocator types (e.g. std::allocator::allocate_at_least) and std::allocator_traits::allocate_at_least.
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/allocation_result)
  class allocation_result;
  /// The std::allocator class template is the default Allocator used by all standard library containers if no user-specified allocator is provided. The default allocator is stateless, that is, all instances of the given allocator are interchangeable, compare equal and can deallocate memory allocated by any other instance of the same allocator type.
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/allocator)
  class allocator {
    /// Returns the actual address of x even in presence of overloaded operator&.
    /// [cppreference](https://en.cppreference.com/w/cpp/memory/allocator/address)
    pointer address(reference x);
    /// Returns the actual address of x even in presence of overloaded operator&.
    /// [cppreference](https://en.cppreference.com/w/cpp/memory/allocator/address)
    const_pointer address(const_reference x);
    /// Allocates n * sizeof(T) bytes of uninitialized storage by calling ::operator new(std::size_t) or ::operator new(std::size_t, std::align_val_t)(since C++17), but it is unspecified when and how this function is called. 
    /// [cppreference](https://en.cppreference.com/w/cpp/memory/allocator/allocate)
    pointer allocate(size_type n, const void* hint = 0);
    /// Allocates n * sizeof(T) bytes of uninitialized storage by calling ::operator new(std::size_t) or ::operator new(std::size_t, std::align_val_t)(since C++17), but it is unspecified when and how this function is called. 
    /// [cppreference](https://en.cppreference.com/w/cpp/memory/allocator/allocate)
    T* allocate(std::size_t n, const void* hint);
    /// Allocates n * sizeof(T) bytes of uninitialized storage by calling ::operator new(std::size_t) or ::operator new(std::size_t, std::align_val_t)(since C++17), but it is unspecified when and how this function is called. 
    /// [cppreference](https://en.cppreference.com/w/cpp/memory/allocator/allocate)
    T* allocate(std::size_t n);
    /// Constructs an object of type T in allocated uninitialized storage pointed to by p, using global placement-new.
    /// [cppreference](https://en.cppreference.com/w/cpp/memory/allocator/construct)
    void construct(pointer p, const_reference val);
    /// Constructs an object of type T in allocated uninitialized storage pointed to by p, using global placement-new.
    /// [cppreference](https://en.cppreference.com/w/cpp/memory/allocator/construct)
    void construct(U* p, Args&&... args);
    /// Deallocates the storage referenced by the pointer p, which must be a pointer obtained by an earlier call to allocate() or allocate_at_least()(since C++23).
    /// [cppreference](https://en.cppreference.com/w/cpp/memory/allocator/deallocate)
    void deallocate(T* p, std::size_t n);
    /// Calls the destructor of the object pointed to by p.
    /// [cppreference](https://en.cppreference.com/w/cpp/memory/allocator/destroy)
    void destroy(pointer p);
    /// Calls the destructor of the object pointed to by p.
    /// [cppreference](https://en.cppreference.com/w/cpp/memory/allocator/destroy)
    void destroy(U* p);
    /// Returns the maximum theoretically possible value of n, for which the call allocate(n, 0) could succeed.
    /// [cppreference](https://en.cppreference.com/w/cpp/memory/allocator/max_size)
    size_type max_size();
  };
  /// std::allocator_arg_t is an empty class type used to disambiguate the overloads of constructors and member functions of allocator-aware objects, including std::tuple, std::function, std::packaged_task,(until C++17) and std::promise.
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/allocator_arg_t)
  class allocator_arg;
  /// std::allocator_arg_t is an empty class type used to disambiguate the overloads of constructors and member functions of allocator-aware objects, including std::tuple, std::function, std::packaged_task,(until C++17) and std::promise.
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/allocator_arg_t)
  class allocator_arg_t {
  };
  /// The allocator_traits class template provides the standardized way to access various properties of Allocators. 
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/allocator_traits)
  class allocator_traits {
    /// Uses the allocator a to allocate n * sizeof(Alloc::value_type) bytes of uninitialized storage. An array of type Alloc::value_type[n] is created in the storage, but none of its elements are constructed.
    /// [cppreference](https://en.cppreference.com/w/cpp/memory/allocator_traits/allocate)
    static pointer allocate(Alloc& a, size_type n);
    /// Uses the allocator a to allocate n * sizeof(Alloc::value_type) bytes of uninitialized storage. An array of type Alloc::value_type[n] is created in the storage, but none of its elements are constructed.
    /// [cppreference](https://en.cppreference.com/w/cpp/memory/allocator_traits/allocate)
    static pointer allocate(Alloc& a, size_type n, const_void_pointer hint);
    /// If possible, constructs an object of type T in allocated uninitialized storage pointed to by p, by calling a.construct(p, std::forward<Args>(args)...).
    /// [cppreference](https://en.cppreference.com/w/cpp/memory/allocator_traits/construct)
    static void construct(Alloc& a, T* p, Args&&... args);
    /// Uses the allocator a to deallocate the storage referenced by p, by calling a.deallocate(p, n).
    /// [cppreference](https://en.cppreference.com/w/cpp/memory/allocator_traits/deallocate)
    static void deallocate(Alloc& a, pointer p, size_type n);
    /// Calls the destructor of the object pointed to by p. If possible, does so by calling a.destroy(p). If not possible (e.g. Alloc does not have the member function destroy()), then calls the destructor of *p directly, as p->~T()(until C++20)std::destroy_at(p)(since C++20).
    /// [cppreference](https://en.cppreference.com/w/cpp/memory/allocator_traits/destroy)
    static void destroy(Alloc& a, T* p);
    /// If possible, obtains the maximum theoretically possible allocation size from the allocator a, by calling a.max_size().
    /// [cppreference](https://en.cppreference.com/w/cpp/memory/allocator_traits/max_size)
    static size_type max_size(const Alloc& a);
    /// If possible, obtains the copy-constructed version of the allocator a, by calling a.select_on_container_copy_construction(). If the above is not possible (e.g. Alloc does not have the member function select_on_container_copy_construction()), then returns a, unmodified.
    /// [cppreference](https://en.cppreference.com/w/cpp/memory/allocator_traits/select_on_container_copy_construction)
    static Alloc select_on_container_copy_construction(const Alloc& a);
  };
  /// Informs the implementation that the object ptr points to is aligned to at least N. The implementation may use this information to generate more efficient code, but it might only make this assumption if the object is accessed via the return value of assume_aligned.
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/assume_aligned)
  T* assume_aligned(T* ptr);
  /// auto_ptr is a smart pointer that manages an object obtained via new expression and deletes that object when auto_ptr itself is destroyed. It may be used to provide exception safety for dynamically allocated objects, for passing ownership of dynamically allocated objects into functions and for returning dynamically allocated objects from functions.
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/auto_ptr)
  class auto_ptr {
    /// Returns the pointer that is held by *this.
    /// [cppreference](https://en.cppreference.com/w/cpp/memory/auto_ptr/get)
    T* get();
    /// Releases the held pointer. After the call *this holds the null pointer.
    /// [cppreference](https://en.cppreference.com/w/cpp/memory/auto_ptr/release)
    T* release();
    /// Replaces the held pointer by p. If the currently held pointer is not null pointer, delete get() is called.
    /// [cppreference](https://en.cppreference.com/w/cpp/memory/auto_ptr/reset)
    void reset(T* p = 0);
  };
  /// std::bad_weak_ptr is the type of the object thrown as exceptions by the constructors of std::shared_ptr that take std::weak_ptr as the argument, when the std::weak_ptr refers to an already deleted object.
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/bad_weak_ptr)
  class bad_weak_ptr {
    /// Returns the explanatory string.
    /// [cppreference](https://en.cppreference.com/w/cpp/error/exception/what)
    virtual const char* what();
  };
  /// Creates a new instance of std::shared_ptr whose stored pointer is obtained from r's stored pointer using a cast expression.
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/shared_ptr/pointer_cast)
  std::shared_ptr<T> const_pointer_cast(const std::shared_ptr<U>& r);
  /// Creates a new instance of std::shared_ptr whose stored pointer is obtained from r's stored pointer using a cast expression.
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/shared_ptr/pointer_cast)
  std::shared_ptr<T> const_pointer_cast(std::shared_ptr<U>&& r);
  /// Creates a T object initialized with the arguments in args at given address location.
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/construct_at)
  T* construct_at(T* location, Args&&... args);
  /// Informs the garbage collector or leak detector that the specified memory region (n bytes beginning at the byte pointed to by p) contains no traceable pointers. If any part of the region is within an allocated object, the entire region must be contained in the same object.
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/gc/declare_no_pointers)
  void declare_no_pointers(char *p, std::size_t n);
  /// Declares the object referenced by the pointer p reachable. 
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/gc/declare_reachable)
  void declare_reachable(void* p);
  /// std::default_delete is the default destruction policy used by std::unique_ptr when no deleter is specified. Specializations of default_delete are empty classes on typical implementations, and used in the empty base class optimization.
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/default_delete)
  class default_delete {
  };
  /// Destroys the objects in the range [first, last), as if by for (; first != last; ++first) std::destroy_at(std::addressof(*first));
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/destroy)
  void destroy(ForwardIt first, ForwardIt last);
  /// Destroys the objects in the range [first, last), as if by for (; first != last; ++first) std::destroy_at(std::addressof(*first));
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/destroy)
  void destroy(ExecutionPolicy&& policy, ForwardIt first, ForwardIt last);
  /// If T is not an array type, calls the destructor of the object pointed to by p, as if by p->~T().
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/destroy_at)
  void destroy_at(T* p);
  /// Destroys the n objects in the range starting at first, as if by for (; n > 0; (void) ++first, --n) std::destroy_at(std::addressof(*first));
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/destroy_n)
  ForwardIt destroy_n(ForwardIt first, Size n);
  /// Destroys the n objects in the range starting at first, as if by for (; n > 0; (void) ++first, --n) std::destroy_at(std::addressof(*first));
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/destroy_n)
  ForwardIt destroy_n(ExecutionPolicy&& policy, ForwardIt first, Size n);
  /// Creates a new instance of std::shared_ptr whose stored pointer is obtained from r's stored pointer using a cast expression.
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/shared_ptr/pointer_cast)
  std::shared_ptr<T> dynamic_pointer_cast(const std::shared_ptr<U>& r);
  /// Creates a new instance of std::shared_ptr whose stored pointer is obtained from r's stored pointer using a cast expression.
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/shared_ptr/pointer_cast)
  std::shared_ptr<T> dynamic_pointer_cast(std::shared_ptr<U>&& r);
  /// std::enable_shared_from_this allows an object t that is currently managed by a std::shared_ptr named pt to safely generate additional std::shared_ptr instances pt1, pt2 etc. that all share ownership of t with pt.
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/enable_shared_from_this)
  class enable_shared_from_this {
    /// Returns a std::shared_ptr<T> that shares ownership of *this with all existing std::shared_ptr that refer to *this.
    /// [cppreference](https://en.cppreference.com/w/cpp/memory/enable_shared_from_this/shared_from_this)
    std::shared_ptr<T> shared_from_this();
    /// Returns a std::weak_ptr<T> that tracks ownership of *this by all existing std::shared_ptr that refer to *this.
    /// [cppreference](https://en.cppreference.com/w/cpp/memory/enable_shared_from_this/weak_from_this)
    std::weak_ptr<T> weak_from_this();
  };
  /// Access to the p's deleter. If the shared pointer p owns a deleter of type cv-unqualified Deleter (e.g. if it was created with one of the constructors that take a deleter as a parameter), then returns a pointer to the deleter. Otherwise, returns a null pointer.
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/shared_ptr/get_deleter)
  Deleter* get_deleter(const std::shared_ptr<T>& p);
  /// Obtains the implementation-defined pointer safety model, which is a value of type std::pointer_safety.
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/gc/get_pointer_safety)
  std::pointer_safety get_pointer_safety();
  /// If count is negative or zero, does nothing.
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/get_temporary_buffer)
  std::pair<T*, std::ptrdiff_t> get_temporary_buffer(std::ptrdiff_t count);
  /// Returns an inout_ptr_t with deduced template arguments that captures arguments for resetting by reference.
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/inout_ptr_t/inout_ptr)
  auto inout_ptr(Smart& s, Args&&... args);
  /// inout_ptr_t is used to adapt types such as smart pointers for foreign functions that reset ownership via a Pointer* (usually T** for some object type T) or void** parameter.
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/inout_ptr_t)
  class inout_ptr_t;
  /// Creates an object of the given type T by means of uses-allocator construction.
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/make_obj_using_allocator)
  T make_obj_using_allocator(const Alloc& alloc, Args&&... args);
  /// Constructs an object of type T and wraps it in a std::shared_ptr using args as the parameter list for the constructor of T. 
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/shared_ptr/make_shared)
  shared_ptr<T> make_shared(Args&&... args);
  /// Constructs an object of type T and wraps it in a std::shared_ptr using args as the parameter list for the constructor of T. 
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/shared_ptr/make_shared)
  shared_ptr<T> make_shared(std::size_t N);
  /// Constructs an object of type T and wraps it in a std::shared_ptr using args as the parameter list for the constructor of T. 
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/shared_ptr/make_shared)
  shared_ptr<T> make_shared();
  /// Constructs an object of type T and wraps it in a std::shared_ptr using args as the parameter list for the constructor of T. 
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/shared_ptr/make_shared)
  shared_ptr<T> make_shared(std::size_t N, const std::remove_extent_t<T>& u);
  /// Constructs an object of type T and wraps it in a std::shared_ptr using args as the parameter list for the constructor of T. 
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/shared_ptr/make_shared)
  shared_ptr<T> make_shared(const std::remove_extent_t<T>& u);
  /// Constructs an object of type T and wraps it in a std::shared_ptr using args as the parameter list for the constructor of T. 
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/shared_ptr/make_shared)
  shared_ptr<T> make_shared_for_overwrite();
  /// Constructs an object of type T and wraps it in a std::shared_ptr using args as the parameter list for the constructor of T. 
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/shared_ptr/make_shared)
  shared_ptr<T> make_shared_for_overwrite(std::size_t N);
  /// Constructs an object of type T and wraps it in a std::unique_ptr.
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/unique_ptr/make_unique)
  unique_ptr<T> make_unique(Args&&... args);
  /// Constructs an object of type T and wraps it in a std::unique_ptr.
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/unique_ptr/make_unique)
  unique_ptr<T> make_unique(std::size_t size);
  /// Constructs an object of type T and wraps it in a std::unique_ptr.
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/unique_ptr/make_unique)
  unique_ptr<T> make_unique_for_overwrite();
  /// Constructs an object of type T and wraps it in a std::unique_ptr.
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/unique_ptr/make_unique)
  unique_ptr<T> make_unique_for_overwrite(std::size_t size);
  /// Constructs an object of type T and wraps it in a std::unique_ptr.
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/unique_ptr/make_unique)
  /* unspecified */ make_unique_for_overwrite(Args&&... args);
  /// Returns an std::out_ptr_t with deduced template arguments that captures arguments for resetting by reference.
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/out_ptr_t/out_ptr)
  auto out_ptr(Smart& s, Args&&... args);
  /// out_ptr_t is used to adapt types such as smart pointers for foreign functions that output their results via a Pointer* (usually T** for some object type T) or void** parameter.
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/out_ptr_t)
  class out_ptr_t;
  /// This function object provides owner-based (as opposed to value-based) mixed-type ordering of both std::weak_ptr and std::shared_ptr. 
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/owner_less)
  class owner_less {
  };
  /// The scoped enumeration type pointer_safety lists the pointer safety modes supported by C++.
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/gc/pointer_safety)
  class pointer_safety {
  };
  /// The pointer_traits class template provides the standardized way to access certain properties of pointer-like types (fancy pointers, such as boost::interprocess::offset_ptr). The standard template std::allocator_traits relies on pointer_traits to determine the defaults for various typedefs required by Allocator.
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/pointer_traits)
  class pointer_traits {
    /// Constructs a dereferenceable pointer or pointer-like object ("fancy pointer") to its argument.
    /// [cppreference](https://en.cppreference.com/w/cpp/memory/pointer_traits/pointer_to)
    static pointer pointer_to(element_type& r);
    /// Constructs a raw pointer that references the same object as its pointer-like ("fancy pointer") argument.
    /// [cppreference](https://en.cppreference.com/w/cpp/memory/pointer_traits/to_address)
    static element_type* to_address(pointer p);
  };
  /// Include `<memory>` to use `std::preferred`.
  class preferred;
  /// The output iterator std::raw_storage_iterator makes it possible for standard algorithms to store results in uninitialized memory. 
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/raw_storage_iterator)
  class raw_storage_iterator {
  };
  /// Creates a new instance of std::shared_ptr whose stored pointer is obtained from r's stored pointer using a cast expression.
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/shared_ptr/pointer_cast)
  std::shared_ptr<T> reinterpret_pointer_cast(const std::shared_ptr<U>& r);
  /// Creates a new instance of std::shared_ptr whose stored pointer is obtained from r's stored pointer using a cast expression.
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/shared_ptr/pointer_cast)
  std::shared_ptr<T> reinterpret_pointer_cast(std::shared_ptr<U>&& r);
  /// Include `<memory>` to use `std::relaxed`.
  class relaxed;
  /// Deallocates the storage referenced by p.
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/return_temporary_buffer)
  void return_temporary_buffer(T* p);
  /// std::shared_ptr is a smart pointer that retains shared ownership of an object through a pointer. Several shared_ptr objects may own the same object. The object is destroyed and its memory deallocated when either of the following happens:
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/shared_ptr)
  class shared_ptr {
    /// Returns the stored pointer.
    /// [cppreference](https://en.cppreference.com/w/cpp/memory/shared_ptr/get)
    T* get();
    /// Checks whether this shared_ptr precedes other in implementation defined owner-based (as opposed to value-based) order. 
    /// [cppreference](https://en.cppreference.com/w/cpp/memory/shared_ptr/owner_before)
    bool owner_before(const shared_ptr<Y>& other);
    /// Checks whether this shared_ptr precedes other in implementation defined owner-based (as opposed to value-based) order. 
    /// [cppreference](https://en.cppreference.com/w/cpp/memory/shared_ptr/owner_before)
    bool owner_before(const std::weak_ptr<Y>& other);
    /// Replaces the managed object with an object pointed to by ptr. 
    /// [cppreference](https://en.cppreference.com/w/cpp/memory/shared_ptr/reset)
    void reset();
    /// Replaces the managed object with an object pointed to by ptr. 
    /// [cppreference](https://en.cppreference.com/w/cpp/memory/shared_ptr/reset)
    void reset(Y* ptr);
    /// Replaces the managed object with an object pointed to by ptr. 
    /// [cppreference](https://en.cppreference.com/w/cpp/memory/shared_ptr/reset)
    void reset(Y* ptr, Deleter d);
    /// Replaces the managed object with an object pointed to by ptr. 
    /// [cppreference](https://en.cppreference.com/w/cpp/memory/shared_ptr/reset)
    void reset(Y* ptr, Deleter d, Alloc alloc);
    /// Exchanges the stored pointer values and the ownerships of *this and r. Reference counts, if any, are not adjusted.
    /// [cppreference](https://en.cppreference.com/w/cpp/memory/shared_ptr/swap)
    void swap(shared_ptr& r);
    /// Checks if *this is the only shared_ptr instance managing the current object, i.e. whether use_count() == 1.
    /// [cppreference](https://en.cppreference.com/w/cpp/memory/shared_ptr/unique)
    bool unique();
    /// Returns the number of different shared_ptr instances (*this included) managing the current object. If there is no managed object, ​0​ is returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/memory/shared_ptr/use_count)
    long use_count();
  };
  /// 1-4) Implicitly creates a complete object of type T (whose address is p) and objects nested within it. 
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/start_lifetime_as)
  T* start_lifetime_as(void* p);
  /// 1-4) Implicitly creates a complete object of type T (whose address is p) and objects nested within it. 
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/start_lifetime_as)
  const T* start_lifetime_as(const void* p);
  /// 1-4) Implicitly creates a complete object of type T (whose address is p) and objects nested within it. 
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/start_lifetime_as)
  volatile T* start_lifetime_as(volatile void* p);
  /// 1-4) Implicitly creates a complete object of type T (whose address is p) and objects nested within it. 
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/start_lifetime_as)
  const volatile T* start_lifetime_as(const volatile void* p);
  /// Creates a new instance of std::shared_ptr whose stored pointer is obtained from r's stored pointer using a cast expression.
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/shared_ptr/pointer_cast)
  std::shared_ptr<T> static_pointer_cast(const std::shared_ptr<U>& r);
  /// Creates a new instance of std::shared_ptr whose stored pointer is obtained from r's stored pointer using a cast expression.
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/shared_ptr/pointer_cast)
  std::shared_ptr<T> static_pointer_cast(std::shared_ptr<U>&& r);
  /// Include `<memory>` to use `std::strict`.
  class strict;
  /// Obtain the address represented by p without forming a reference to the object pointed to by p.
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/to_address)
  auto to_address(const Ptr& p);
  /// Obtain the address represented by p without forming a reference to the object pointed to by p.
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/to_address)
  T* to_address(T* p);
  /// Unregisters a range earlier registered with std::declare_no_pointers().
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/gc/undeclare_no_pointers)
  void undeclare_no_pointers(char *p, std::size_t n);
  /// Removes the reachable status of the object, referenced by the pointer p, if it was previously set by std::declare_reachable. 
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/gc/undeclare_reachable)
  T* undeclare_reachable(T* p);
  /// Creates an object of the given type T by means of uses-allocator construction at the uninitialized memory location indicated by p.
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/uninitialized_construct_using_allocator)
  T* uninitialized_construct_using_allocator(T* p, const Alloc& alloc, Args&&... args);
  /// Copies elements from the range [first, last) to an uninitialized memory area beginning at d_first as if by for (; first != last; ++d_first, (void) ++first) ::new (voidify(*d_first)) typename std::iterator_traits<NoThrowForwardIt>::value_type(*first);
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/uninitialized_copy)
  NoThrowForwardIt uninitialized_copy(InputIt first, InputIt last, NoThrowForwardIt d_first);
  /// Copies elements from the range [first, last) to an uninitialized memory area beginning at d_first as if by for (; first != last; ++d_first, (void) ++first) ::new (voidify(*d_first)) typename std::iterator_traits<NoThrowForwardIt>::value_type(*first);
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/uninitialized_copy)
  NoThrowForwardIt uninitialized_copy(ExecutionPolicy&& policy, ForwardIt first, ForwardIt last, NoThrowForwardIt d_first);
  /// Copies count elements from a range beginning at first to an uninitialized memory area beginning at d_first as if by for (; count > 0; ++d_first, (void) ++first, --count) ::new (voidify(*d_first)) typename std::iterator_traits<NoThrowForwardIt>::value_type(*first);
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/uninitialized_copy_n)
  NoThrowForwardIt uninitialized_copy_n(InputIt first, Size count, NoThrowForwardIt d_first);
  /// Copies count elements from a range beginning at first to an uninitialized memory area beginning at d_first as if by for (; count > 0; ++d_first, (void) ++first, --count) ::new (voidify(*d_first)) typename std::iterator_traits<NoThrowForwardIt>::value_type(*first);
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/uninitialized_copy_n)
  NoThrowForwardIt uninitialized_copy_n(ExecutionPolicy&& policy, ForwardIt first, Size count, NoThrowForwardIt d_first);
  /// Constructs objects of type typename std::iterator_traits<NoThrowForwardIt>::value_type in the uninitialized memory area [first, last) by default-initialization, as if by for (; first != last; ++first) ::new (voidify(*first)) typename std::iterator_traits<NoThrowForwardIt>::value_type;
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/uninitialized_default_construct)
  void uninitialized_default_construct(NoThrowForwardIt first, NoThrowForwardIt last);
  /// Constructs objects of type typename std::iterator_traits<NoThrowForwardIt>::value_type in the uninitialized memory area [first, last) by default-initialization, as if by for (; first != last; ++first) ::new (voidify(*first)) typename std::iterator_traits<NoThrowForwardIt>::value_type;
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/uninitialized_default_construct)
  void uninitialized_default_construct(ExecutionPolicy&& policy, NoThrowForwardIt first, NoThrowForwardIt last);
  /// Constructs objects of type typename std::iterator_traits<NoThrowForwardIt>::value_type in the uninitialized memory area first + [​0​, count) by default-initialization, as if by for (; count > 0; (void)++first, --count) ::new (voidify(*first)) typename std::iterator_traits<NoThrowForwardIt>::value_type; return first;
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/uninitialized_default_construct_n)
  NoThrowForwardIt uninitialized_default_construct_n(NoThrowForwardIt first, Size count);
  /// Constructs objects of type typename std::iterator_traits<NoThrowForwardIt>::value_type in the uninitialized memory area first + [​0​, count) by default-initialization, as if by for (; count > 0; (void)++first, --count) ::new (voidify(*first)) typename std::iterator_traits<NoThrowForwardIt>::value_type; return first;
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/uninitialized_default_construct_n)
  NoThrowForwardIt uninitialized_default_construct_n(ExecutionPolicy&& policy, NoThrowForwardIt first, Size count);
  /// Copies value to an uninitialized memory area [first, last) as if by for (; first != last; ++first) ::new (voidify(*first)) typename std::iterator_traits<NoThrowForwardIt>::value_type(value);
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/uninitialized_fill)
  void uninitialized_fill(NoThrowForwardIt first, NoThrowForwardIt last, const T& value);
  /// Copies value to an uninitialized memory area [first, last) as if by for (; first != last; ++first) ::new (voidify(*first)) typename std::iterator_traits<NoThrowForwardIt>::value_type(value);
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/uninitialized_fill)
  void uninitialized_fill(ExecutionPolicy&& policy, NoThrowForwardIt first, NoThrowForwardIt last, const T& value);
  /// Copies value to an uninitialized memory area first + [​0​, count) as if by for (; count--; ++first) ::new (voidify(*first)) typename std::iterator_traits<NoThrowForwardIt>::value_type(value); return first;
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/uninitialized_fill_n)
  NoThrowForwardIt uninitialized_fill_n(NoThrowForwardIt first, Size count, const T& value);
  /// Copies value to an uninitialized memory area first + [​0​, count) as if by for (; count--; ++first) ::new (voidify(*first)) typename std::iterator_traits<NoThrowForwardIt>::value_type(value); return first;
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/uninitialized_fill_n)
  NoThrowForwardIt uninitialized_fill_n(ExecutionPolicy&& policy, NoThrowForwardIt first, Size count, const T& value);
  /// Copies the elements from [first, last) (using move semantics if supported) to an uninitialized memory area beginning at d_first as if by for (; first != last; ++d_first, (void) ++first) ::new (voidify(*d_first)) typename std::iterator_traits<NoThrowForwardIt>::value_type(/* value */); return d_first;
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/uninitialized_move)
  NoThrowForwardIt uninitialized_move(InputIt first, InputIt last, NoThrowForwardIt d_first);
  /// Copies the elements from [first, last) (using move semantics if supported) to an uninitialized memory area beginning at d_first as if by for (; first != last; ++d_first, (void) ++first) ::new (voidify(*d_first)) typename std::iterator_traits<NoThrowForwardIt>::value_type(/* value */); return d_first;
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/uninitialized_move)
  NoThrowForwardIt uninitialized_move(ExecutionPolicy&& policy, ForwardIt first, ForwardIt last, NoThrowForwardIt d_first);
  /// Copies the elements from first + [​0​, count) (using move semantics if supported) to an uninitialized memory area beginning at d_first as if by for (; count > 0; ++d_first, (void) ++first, --count) ::new (voidify(*d_first)) typename std::iterator_traits<NoThrowForwardIt>::value_type(/* value */); return {first, d_first};
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/uninitialized_move_n)
  std::pair<InputIt, NoThrowForwardIt> uninitialized_move_n(InputIt first, Size count, NoThrowForwardIt d_first);
  /// Copies the elements from first + [​0​, count) (using move semantics if supported) to an uninitialized memory area beginning at d_first as if by for (; count > 0; ++d_first, (void) ++first, --count) ::new (voidify(*d_first)) typename std::iterator_traits<NoThrowForwardIt>::value_type(/* value */); return {first, d_first};
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/uninitialized_move_n)
  std::pair<ForwardIt, NoThrowForwardIt> uninitialized_move_n(ExecutionPolicy&& policy, ForwardIt first, Size count, NoThrowForwardIt d_first);
  /// Constructs objects of type typename std::iterator_traits<NoThrowForwardIt>::value_type in the uninitialized memory area [first, last) by value-initialization, as if by for (; first != last; ++first) ::new (voidify(*first)) typename std::iterator_traits<NoThrowForwardIt>::value_type();
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/uninitialized_value_construct)
  void uninitialized_value_construct(NoThrowForwardIt first, NoThrowForwardIt last);
  /// Constructs objects of type typename std::iterator_traits<NoThrowForwardIt>::value_type in the uninitialized memory area [first, last) by value-initialization, as if by for (; first != last; ++first) ::new (voidify(*first)) typename std::iterator_traits<NoThrowForwardIt>::value_type();
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/uninitialized_value_construct)
  void uninitialized_value_construct(ExecutionPolicy&& policy, NoThrowForwardIt first, NoThrowForwardIt last);
  /// Constructs objects of type typename std::iterator_traits<NoThrowForwardIt>::value_type in the uninitialized memory area first + [​0​, count) by value-initialization, as if by for (; count > 0; (void)++first, --count) ::new (voidify(*first)) typename std::iterator_traits<NoThrowForwardIt>::value_type(); return first;
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/uninitialized_value_construct_n)
  NoThrowForwardIt uninitialized_value_construct_n(NoThrowForwardIt first, Size count);
  /// Constructs objects of type typename std::iterator_traits<NoThrowForwardIt>::value_type in the uninitialized memory area first + [​0​, count) by value-initialization, as if by for (; count > 0; (void)++first, --count) ::new (voidify(*first)) typename std::iterator_traits<NoThrowForwardIt>::value_type(); return first;
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/uninitialized_value_construct_n)
  NoThrowForwardIt uninitialized_value_construct_n(ExecutionPolicy&& policy, NoThrowForwardIt first, Size count);
  /// std::unique_ptr is a smart pointer that owns (is responsible for) and manages another object via a pointer and subsequently disposes of that object when the unique_ptr goes out of scope.
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/unique_ptr)
  class unique_ptr {
    /// Returns a pointer to the managed object or nullptr if no object is owned.
    /// [cppreference](https://en.cppreference.com/w/cpp/memory/unique_ptr/get)
    pointer get();
    /// Returns the deleter object which would be used for destruction of the managed object.
    /// [cppreference](https://en.cppreference.com/w/cpp/memory/unique_ptr/get_deleter)
    Deleter& get_deleter();
    /// Releases the ownership of the managed object, if any.
    /// [cppreference](https://en.cppreference.com/w/cpp/memory/unique_ptr/release)
    pointer release();
    /// Replaces the managed object.
    /// [cppreference](https://en.cppreference.com/w/cpp/memory/unique_ptr/reset)
    void reset(pointer ptr = pointer());
    /// Replaces the managed object.
    /// [cppreference](https://en.cppreference.com/w/cpp/memory/unique_ptr/reset)
    void reset(U ptr);
    /// Replaces the managed object.
    /// [cppreference](https://en.cppreference.com/w/cpp/memory/unique_ptr/reset)
    void reset(std::nullptr_t = nullptr);
    /// Swaps the managed objects and associated deleters of *this and another unique_ptr object other.
    /// [cppreference](https://en.cppreference.com/w/cpp/memory/unique_ptr/swap)
    void swap(unique_ptr& other);
  };
  /// If T has a nested type allocator_type which is convertible from Alloc, the member constant value is true. Otherwise value is false.
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/uses_allocator)
  class uses_allocator {
  };
  /// Prepares the argument list needed to create an object of the given type T by means of uses-allocator construction.
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/uses_allocator_construction_args)
  auto uses_allocator_construction_args(const Alloc& alloc, Args&&... args);
  /// Prepares the argument list needed to create an object of the given type T by means of uses-allocator construction.
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/uses_allocator_construction_args)
  auto uses_allocator_construction_args(const Alloc& alloc, std::piecewise_construct_t, Tuple1&& x, Tuple2&& y);
  /// Prepares the argument list needed to create an object of the given type T by means of uses-allocator construction.
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/uses_allocator_construction_args)
  auto uses_allocator_construction_args(const Alloc& alloc);
  /// Prepares the argument list needed to create an object of the given type T by means of uses-allocator construction.
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/uses_allocator_construction_args)
  auto uses_allocator_construction_args(const Alloc& alloc, U&& u, V&& v);
  /// Prepares the argument list needed to create an object of the given type T by means of uses-allocator construction.
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/uses_allocator_construction_args)
  auto uses_allocator_construction_args(const Alloc& alloc, std::pair<U, V>& pr);
  /// Prepares the argument list needed to create an object of the given type T by means of uses-allocator construction.
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/uses_allocator_construction_args)
  auto uses_allocator_construction_args(const Alloc& alloc, const std::pair<U, V>& pr);
  /// Prepares the argument list needed to create an object of the given type T by means of uses-allocator construction.
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/uses_allocator_construction_args)
  auto uses_allocator_construction_args(const Alloc& alloc, std::pair<U, V>&& pr);
  /// Prepares the argument list needed to create an object of the given type T by means of uses-allocator construction.
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/uses_allocator_construction_args)
  auto uses_allocator_construction_args(const Alloc& alloc, const std::pair<U, V>&& pr);
  /// Prepares the argument list needed to create an object of the given type T by means of uses-allocator construction.
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/uses_allocator_construction_args)
  auto uses_allocator_construction_args(const Alloc& alloc, NonPair&& non_pair);
  /// If T has a nested type allocator_type which is convertible from Alloc, the member constant value is true. Otherwise value is false.
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/uses_allocator)
  extern auto uses_allocator_v;
  /// std::weak_ptr is a smart pointer that holds a non-owning ("weak") reference to an object that is managed by std::shared_ptr. It must be converted to std::shared_ptr in order to access the referenced object.
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/weak_ptr)
  class weak_ptr {
    /// Equivalent to use_count() == 0. The destructor for the managed object may not yet have been called, but this object's destruction is imminent (or may have already happened).
    /// [cppreference](https://en.cppreference.com/w/cpp/memory/weak_ptr/expired)
    bool expired();
    /// Creates a new std::shared_ptr that shares ownership of the managed object. If there is no managed object, i.e. *this is empty, then the returned shared_ptr also is empty.
    /// [cppreference](https://en.cppreference.com/w/cpp/memory/weak_ptr/lock)
    std::shared_ptr<T> lock();
    /// Checks whether this weak_ptr precedes other in implementation defined owner-based (as opposed to value-based) order. 
    /// [cppreference](https://en.cppreference.com/w/cpp/memory/weak_ptr/owner_before)
    bool owner_before(const weak_ptr<Y>& other);
    /// Checks whether this weak_ptr precedes other in implementation defined owner-based (as opposed to value-based) order. 
    /// [cppreference](https://en.cppreference.com/w/cpp/memory/weak_ptr/owner_before)
    bool owner_before(const std::shared_ptr<Y>& other);
    /// Releases the reference to the managed object. After the call *this manages no object.
    /// [cppreference](https://en.cppreference.com/w/cpp/memory/weak_ptr/reset)
    void reset();
    /// Exchanges the stored pointer values and the ownerships of *this and r. Reference counts, if any, are not adjusted.
    /// [cppreference](https://en.cppreference.com/w/cpp/memory/weak_ptr/swap)
    void swap(weak_ptr& r);
    /// Returns the number of shared_ptr instances that share ownership of the managed object, or ​0​ if the managed object has already been deleted, i.e. *this is empty.
    /// [cppreference](https://en.cppreference.com/w/cpp/memory/weak_ptr/use_count)
    long use_count();
  };
}
/// Qualify names in `std::ranges` after including `<memory>`.
namespace std {
  /// Qualify names in `std::ranges` after including `<memory>`.
  namespace ranges {
    /// Creates a T object initialized with the arguments in args at given address location.
    /// [cppreference](https://en.cppreference.com/w/cpp/memory/ranges/construct_at)
    T* construct_at(T* location, Args&&... args);
    /// Destroys the objects in the range [first, last), as if by for (; first != last; ++first) std::ranges::destroy_at(std::addressof(*first)); return first;
    /// [cppreference](https://en.cppreference.com/w/cpp/memory/ranges/destroy)
    requires std::destructible<std::iter_value_t<I>> constexpr I destroy(I first, S last);
    /// Destroys the objects in the range [first, last), as if by for (; first != last; ++first) std::ranges::destroy_at(std::addressof(*first)); return first;
    /// [cppreference](https://en.cppreference.com/w/cpp/memory/ranges/destroy)
    requires std::destructible<ranges::range_value_t<R>> constexpr ranges::borrowed_iterator_t<R> destroy(R&& r);
    /// If T is not an array type, calls the destructor of the object pointed to by p, as if by p->~T(). Otherwise, recursively destroys elements of *p in order, as if by calling std::destroy(std::begin(*p), std::end(*p)).
    /// [cppreference](https://en.cppreference.com/w/cpp/memory/ranges/destroy_at)
    void destroy_at(T* p);
    /// Destroys the n objects in the range starting at first, equivalent to
    /// [cppreference](https://en.cppreference.com/w/cpp/memory/ranges/destroy_n)
    requires std::destructible<std::iter_value_t<I>> constexpr I destroy_n(I first, std::iter_difference_t<I> n);
    /// Let \(\scriptsize N\)N be ranges::min(ranges::distance(ifirst, ilast), ranges::distance(ofirst, olast)).
    /// [cppreference](https://en.cppreference.com/w/cpp/memory/ranges/uninitialized_copy)
    requires std::constructible_from<std::iter_value_t<O>, std::iter_reference_t<I>> uninitialized_copy_result<I, O> uninitialized_copy(I ifirst, S1 ilast, O ofirst, S2 olast);
    /// Let \(\scriptsize N\)N be ranges::min(ranges::distance(ifirst, ilast), ranges::distance(ofirst, olast)).
    /// [cppreference](https://en.cppreference.com/w/cpp/memory/ranges/uninitialized_copy)
    requires std::constructible_from<ranges::range_value_t<OR>, ranges::range_reference_t<IR>> uninitialized_copy_result<ranges::borrowed_iterator_t<IR>, ranges::borrowed_iterator_t<OR>> uninitialized_copy(IR&& in_range, OR&& out_range);
    /// Let \(\scriptsize N\)N be ranges::min(count, ranges::distance(ofirst, olast)).
    /// [cppreference](https://en.cppreference.com/w/cpp/memory/ranges/uninitialized_copy_n)
    requires std::constructible_from<std::iter_value_t<O>, std::iter_reference_t<I>> uninitialized_copy_n_result<I, O> uninitialized_copy_n(I ifirst, std::iter_difference_t<I> count, O ofirst, S olast);
    /// Include `<memory>` to use `std::ranges::uninitialized_copy_n_result`.
    class uninitialized_copy_n_result;
    /// Include `<memory>` to use `std::ranges::uninitialized_copy_result`.
    class uninitialized_copy_result;
    /// Constructs objects of type std::iter_value_t<I> in the uninitialized memory area [first, last) by default-initialization, as if by for (; first != last; ++first) ::new (voidify(*first)) std::remove_reference_t<std::iter_reference_t<I>>; return first;
    /// [cppreference](https://en.cppreference.com/w/cpp/memory/ranges/uninitialized_default_construct)
    requires std::default_initializable<std::iter_value_t<I>> I uninitialized_default_construct(I first, S last);
    /// Constructs objects of type std::iter_value_t<I> in the uninitialized memory area [first, last) by default-initialization, as if by for (; first != last; ++first) ::new (voidify(*first)) std::remove_reference_t<std::iter_reference_t<I>>; return first;
    /// [cppreference](https://en.cppreference.com/w/cpp/memory/ranges/uninitialized_default_construct)
    requires std::default_initializable<ranges::range_value_t<R>> ranges::borrowed_iterator_t<R> uninitialized_default_construct(R&& r);
    /// Constructs objects of type std::iter_value_t<I> in the uninitialized memory area first + [​0​, count) by default-initialization, as if by return ranges::uninitialized_default_construct(std::counted_iterator(first, count), std::default_sentinel).base();
    /// [cppreference](https://en.cppreference.com/w/cpp/memory/ranges/uninitialized_default_construct_n)
    requires std::default_initializable<std::iter_value_t<I>> I uninitialized_default_construct_n(I first, std::iter_difference_t<I> count);
    /// Copies value to an uninitialized memory area [first, last) as if by for (; first != last; ++first) ::new (voidify(*first)) std::remove_reference_t<std::iter_reference_t<I>>(value); return first;
    /// [cppreference](https://en.cppreference.com/w/cpp/memory/ranges/uninitialized_fill)
    requires std::constructible_from<std::iter_value_t<I>, const T&> I uninitialized_fill(I first, S last, const T& value);
    /// Copies value to an uninitialized memory area [first, last) as if by for (; first != last; ++first) ::new (voidify(*first)) std::remove_reference_t<std::iter_reference_t<I>>(value); return first;
    /// [cppreference](https://en.cppreference.com/w/cpp/memory/ranges/uninitialized_fill)
    requires std::constructible_from<ranges::range_value_t<R>, const T&> ranges::borrowed_iterator_t<R> uninitialized_fill(R&& r, const T& value);
    /// Copies value to an uninitialized memory area first + [​0​, count) as if by return ranges::uninitialized_fill(std::counted_iterator(first, count), std::default_sentinel, value).base();
    /// [cppreference](https://en.cppreference.com/w/cpp/memory/ranges/uninitialized_fill_n)
    requires std::constructible_from<std::iter_value_t<I>, const T&> I uninitialized_fill_n(I first, std::iter_difference_t<I> count, const T& value);
    /// Let \(\scriptsize N\)N be ranges::min(ranges::distance(ifirst, ilast), ranges::distance(ofirst, olast)).
    /// [cppreference](https://en.cppreference.com/w/cpp/memory/ranges/uninitialized_move)
    requires std::constructible_from<std::iter_value_t<O>, std::iter_rvalue_reference_t<I>> uninitialized_move_result<I, O> uninitialized_move(I ifirst, S1 ilast, O ofirst, S2 olast);
    /// Let \(\scriptsize N\)N be ranges::min(ranges::distance(ifirst, ilast), ranges::distance(ofirst, olast)).
    /// [cppreference](https://en.cppreference.com/w/cpp/memory/ranges/uninitialized_move)
    requires std::constructible_from <ranges::range_value_t<OR>, ranges::range_rvalue_reference_t<IR>> uninitialized_move_result<ranges::borrowed_iterator_t<IR>, ranges::borrowed_iterator_t<OR>> uninitialized_move(IR&& in_range, OR&& out_range);
    /// Let \(\scriptsize N\)N be ranges::min(count, ranges::distance(ofirst, olast)).
    /// [cppreference](https://en.cppreference.com/w/cpp/memory/ranges/uninitialized_move_n)
    requires std::constructible_from<std::iter_value_t<O>, std::iter_rvalue_reference_t<I>> uninitialized_move_n_result<I, O> uninitialized_move_n(I ifirst, std::iter_difference_t<I> count, O ofirst, S olast);
    /// Include `<memory>` to use `std::ranges::uninitialized_move_n_result`.
    class uninitialized_move_n_result;
    /// Include `<memory>` to use `std::ranges::uninitialized_move_result`.
    class uninitialized_move_result;
    /// Constructs objects of type std::iter_value_t<I> in the uninitialized memory area [first, last) by value-initialization, as if by for (; first != last; ++first) ::new (voidify(*first)) std::remove_reference_t<std::iter_reference_t<I>>(); return first;
    /// [cppreference](https://en.cppreference.com/w/cpp/memory/ranges/uninitialized_value_construct)
    requires std::default_initializable<std::iter_value_t<I>> I uninitialized_value_construct(I first, S last);
    /// Constructs objects of type std::iter_value_t<I> in the uninitialized memory area [first, last) by value-initialization, as if by for (; first != last; ++first) ::new (voidify(*first)) std::remove_reference_t<std::iter_reference_t<I>>(); return first;
    /// [cppreference](https://en.cppreference.com/w/cpp/memory/ranges/uninitialized_value_construct)
    requires std::default_initializable<ranges::range_value_t<R>> ranges::borrowed_iterator_t<R> uninitialized_value_construct(R&& r);
    /// Constructs objects of type std::iter_value_t<I> in the uninitialized memory area first + [​0​, count) by value-initialization, as if by return ranges::uninitialized_value_construct(std::counted_iterator(first, count), std::default_sentinel).base();
    /// [cppreference](https://en.cppreference.com/w/cpp/memory/ranges/uninitialized_value_construct_n)
    requires std::default_initializable<std::iter_value_t<I>> I uninitialized_value_construct_n(I first, std::iter_difference_t<I> count);
  }
}
