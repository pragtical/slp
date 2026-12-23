/// Qualify names in `std` after including `<coroutine>`.
namespace std {
  /// The class template coroutine_handle can be used to refer to a suspended or executing coroutine. Every specialization of coroutine_handle is a LiteralType.
  /// [cppreference](https://en.cppreference.com/w/cpp/coroutine/coroutine_handle)
  class coroutine_handle {
    /// Returns the underlying address of the coroutine_handle. The return value is non-null if and only if the current value of the coroutine_handle is obtained from a promise object of a coroutine.
    /// [cppreference](https://en.cppreference.com/w/cpp/coroutine/coroutine_handle/address)
    void* address();
    /// Destroys the coroutine state of the coroutine to which *this refers, or does nothing if the coroutine is a no-op coroutine.
    /// [cppreference](https://en.cppreference.com/w/cpp/coroutine/coroutine_handle/destroy)
    void destroy();
    /// Checks if a suspended coroutine is suspended at its final suspend point.
    /// [cppreference](https://en.cppreference.com/w/cpp/coroutine/coroutine_handle/done)
    bool done();
    /// Creates a coroutine_handle from a null pointer value or an underlying address of another coroutine_handle. The underlying address of return value is addr.
    /// [cppreference](https://en.cppreference.com/w/cpp/coroutine/coroutine_handle/from_address)
    static constexpr coroutine_handle from_address(void *addr);
    /// Creates a coroutine_handle from the promise object of a coroutine. The created coroutine_handle refers the coroutine, and promise() returns a reference to p.
    /// [cppreference](https://en.cppreference.com/w/cpp/coroutine/coroutine_handle/from_promise)
    static coroutine_handle from_promise(Promise& p);
    /// Obtains a reference to the promise object.
    /// [cppreference](https://en.cppreference.com/w/cpp/coroutine/coroutine_handle/promise)
    Promise& promise();
    /// Resumes the execution of the coroutine to which *this refers, or does nothing if the coroutine is a no-op coroutine.
    /// [cppreference](https://en.cppreference.com/w/cpp/coroutine/coroutine_handle/resume)
    auto resume(...);
  };
  /// Determines the promise type from the return type and parameter types of a coroutine. The standard library implementation provides a publicly accessible member type promise_type same as R::promise_type if the qualified-id is valid and denotes a type. Otherwise, it has no such member.
  /// [cppreference](https://en.cppreference.com/w/cpp/coroutine/coroutine_traits)
  class coroutine_traits {
  };
  /// Returns a coroutine handle referring to a no-op coroutine.
  /// [cppreference](https://en.cppreference.com/w/cpp/coroutine/noop_coroutine)
  std::noop_coroutine_handle noop_coroutine();
  /// The class template coroutine_handle can be used to refer to a suspended or executing coroutine. Every specialization of coroutine_handle is a LiteralType.
  /// [cppreference](https://en.cppreference.com/w/cpp/coroutine/coroutine_handle)
  class noop_coroutine_handle {
  };
  /// noop_coroutine_promise is the promise type of no-op coroutines.
  /// [cppreference](https://en.cppreference.com/w/cpp/coroutine/noop_coroutine_promise)
  class noop_coroutine_promise {
  };
  /// suspend_always is an empty class which can be used to indicate that an await expression always suspends and does not produce a value.
  /// [cppreference](https://en.cppreference.com/w/cpp/coroutine/suspend_always)
  class suspend_always {
    /// suspend_always is an empty class which can be used to indicate that an await expression always suspends and does not produce a value.
    /// [cppreference](https://en.cppreference.com/w/cpp/coroutine/suspend_always)
    auto await_ready(...);
    /// suspend_always is an empty class which can be used to indicate that an await expression always suspends and does not produce a value.
    /// [cppreference](https://en.cppreference.com/w/cpp/coroutine/suspend_always)
    auto await_resume(...);
    /// suspend_always is an empty class which can be used to indicate that an await expression always suspends and does not produce a value.
    /// [cppreference](https://en.cppreference.com/w/cpp/coroutine/suspend_always)
    auto await_suspend(...);
  };
  /// suspend_never is an empty class which can be used to indicate that an await expression never suspends and does not produce a value.
  /// [cppreference](https://en.cppreference.com/w/cpp/coroutine/suspend_never)
  class suspend_never {
    /// suspend_never is an empty class which can be used to indicate that an await expression never suspends and does not produce a value.
    /// [cppreference](https://en.cppreference.com/w/cpp/coroutine/suspend_never)
    auto await_ready(...);
    /// suspend_never is an empty class which can be used to indicate that an await expression never suspends and does not produce a value.
    /// [cppreference](https://en.cppreference.com/w/cpp/coroutine/suspend_never)
    auto await_resume(...);
    /// suspend_never is an empty class which can be used to indicate that an await expression never suspends and does not produce a value.
    /// [cppreference](https://en.cppreference.com/w/cpp/coroutine/suspend_never)
    auto await_suspend(...);
  };
}
