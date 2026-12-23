/// Standard library namespace. Include the appropriate header and qualify names with
/// `std::`.
namespace std {
  /// Construct an object with shared ownership. The object is released with its last owning
  /// pointer.
  std::shared_ptr<T> make_shared(Args&&... args);
  /// Construct an object under exclusive ownership. Move the result to transfer ownership.
  std::unique_ptr<T> make_unique(Args&&... args);
  /// Share ownership using a reference count. Use `weak_ptr` for non-owning back references.
  class shared_ptr {
    /// Borrow the stored pointer. The smart pointer retains ownership.
    T* get();
    /// Release the current value and leave the receiver empty.
    void reset();
  };
  /// Manage an object with one owner. Destruction invokes its deleter unless ownership was
  /// released.
  class unique_ptr {
    /// Borrow the stored pointer. The smart pointer retains ownership.
    T* get();
    /// Release the current value and leave the receiver empty.
    void reset();
  };
}
