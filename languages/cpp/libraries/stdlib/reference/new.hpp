/// Qualify names in `std` after including `<new>`.
namespace std {
  /// Both new-expression and delete-expression, when used with objects whose alignment requirement is greater than __STDCPP_DEFAULT_NEW_ALIGNMENT__, pass that alignment requirement as an argument of type std::align_val_t to the selected allocation/deallocation function.
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/new/align_val_t)
  class align_val_t {
  };
  /// std::bad_alloc is the type of the object thrown as exceptions by the allocation functions to report failure to allocate storage.
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/new/bad_alloc)
  class bad_alloc {
    /// Returns the explanatory string.
    /// [cppreference](https://en.cppreference.com/w/cpp/error/exception/what)
    virtual const char* what();
  };
  /// std::bad_array_new_length is the type of the object thrown as exceptions by the new-expressions to report invalid array lengths if
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/new/bad_array_new_length)
  class bad_array_new_length {
    /// std::bad_alloc is the type of the object thrown as exceptions by the allocation functions to report failure to allocate storage.
    /// [cppreference](https://en.cppreference.com/w/cpp/memory/new/bad_alloc)
    auto what(...);
  };
  /// Tag type used to identify the destroying delete form of operator delete.
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/new/destroying_delete_t)
  class destroying_delete;
  /// Tag type used to identify the destroying delete form of operator delete.
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/new/destroying_delete_t)
  class destroying_delete_t;
  /// Returns the currently installed new-handler, which may be a null pointer.
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/new/get_new_handler)
  std::new_handler get_new_handler();
  /// Minimum offset between two objects to avoid false sharing. Guaranteed to be at least alignof(std::max_align_t) struct keep_apart { alignas(std::hardware_destructive_interference_size) std::atomic<int> cat; alignas(std::hardware_destructive_interference_size) std::atomic<int> dog; };
  /// [cppreference](https://en.cppreference.com/w/cpp/thread/hardware_destructive_interference_size)
  extern auto hardware_constructive_interference_size;
  /// Minimum offset between two objects to avoid false sharing. Guaranteed to be at least alignof(std::max_align_t) struct keep_apart { alignas(std::hardware_destructive_interference_size) std::atomic<int> cat; alignas(std::hardware_destructive_interference_size) std::atomic<int> dog; };
  /// [cppreference](https://en.cppreference.com/w/cpp/thread/hardware_destructive_interference_size)
  extern auto hardware_destructive_interference_size;
  /// Devirtualization fence with respect to p. Returns a pointer to an object at the same address that p represents, while the object can be a new base class subobject whose most derived class is different from that of the original *p object.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/launder)
  T* launder(T* p);
  /// std::new_handler is the function pointer type (pointer to function that takes no arguments and returns void), which is used by the functions std::set_new_handler and std::get_new_handler.
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/new/new_handler)
  class new_handler {
  };
  /// std::nothrow_t is an empty class type used to disambiguate the overloads of throwing and non-throwing allocation functions. std::nothrow is a constant of it.
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/new/nothrow)
  auto nothrow(...);
  /// std::nothrow_t is an empty class type used to disambiguate the overloads of throwing and non-throwing allocation functions. std::nothrow is a constant of it.
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/new/nothrow_t)
  class nothrow_t {
  };
  /// Makes new_p the new global new-handler function and returns the previously installed new-handler.
  /// [cppreference](https://en.cppreference.com/w/cpp/memory/new/set_new_handler)
  std::new_handler set_new_handler(std::new_handler new_p);
}
