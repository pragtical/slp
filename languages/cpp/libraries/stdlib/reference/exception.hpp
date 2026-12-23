/// Qualify names in `std` after including `<exception>`.
namespace std {
  /// std::bad_exception is the type of the exception thrown by the C++ runtime in the following situations:
  /// [cppreference](https://en.cppreference.com/w/cpp/error/bad_exception)
  class bad_exception {
  };
  /// If called during exception handling (typically, in a catch clause), captures the current exception object and creates an std::exception_ptr that holds either a copy or a reference to that exception object (depending on the implementation). The referenced object remains valid at least as long as there is an exception_ptr object that refers to it.
  /// [cppreference](https://en.cppreference.com/w/cpp/error/current_exception)
  std::exception_ptr current_exception();
  /// Provides consistent interface to handle errors through the throw expression.
  /// [cppreference](https://en.cppreference.com/w/cpp/error/exception)
  class exception {
    /// Returns the explanatory string.
    /// [cppreference](https://en.cppreference.com/w/cpp/error/exception/what)
    virtual const char* what();
  };
  /// std::exception_ptr is a nullable pointer-like type that manages an exception object which has been thrown and captured with std::current_exception. An instance of std::exception_ptr may be passed to another function, possibly on another thread, where the exception may be rethrown and handled with a catch clause.
  /// [cppreference](https://en.cppreference.com/w/cpp/error/exception_ptr)
  class exception_ptr {
  };
  /// Returns the currently installed std::terminate_handler, which may be a null pointer.
  /// [cppreference](https://en.cppreference.com/w/cpp/error/get_terminate)
  std::terminate_handler get_terminate();
  /// Returns the currently installed std::unexpected_handler, which may be a null pointer.
  /// [cppreference](https://en.cppreference.com/w/cpp/error/get_unexpected)
  std::unexpected_handler get_unexpected();
  /// Creates an std::exception_ptr that holds a reference to a copy of e. This is done as if executing the following code:
  /// [cppreference](https://en.cppreference.com/w/cpp/error/make_exception_ptr)
  std::exception_ptr make_exception_ptr(E e);
  /// std::nested_exception is a polymorphic mixin class which can capture and store the current exception, making it possible to nest exceptions of arbitrary types within each other.
  /// [cppreference](https://en.cppreference.com/w/cpp/error/nested_exception)
  class nested_exception {
    /// Returns a pointer to the stored exception, if any.
    /// [cppreference](https://en.cppreference.com/w/cpp/error/nested_exception/nested_ptr)
    std::exception_ptr nested_ptr();
    /// Rethrows the stored exception. If there is no stored exceptions (i.e. nested_ptr() returns null pointer), then std::terminate is called.
    /// [cppreference](https://en.cppreference.com/w/cpp/error/nested_exception/rethrow_nested)
    void rethrow_nested();
  };
  /// Throws the previously captured exception object referred-to by the exception pointer p, or a copy of that object.
  /// [cppreference](https://en.cppreference.com/w/cpp/error/rethrow_exception)
  void rethrow_exception(std::exception_ptr p);
  /// If E is not a polymorphic class type, or if std::nested_exception is an inaccessible or ambiguous base class of E, there is no effect.
  /// [cppreference](https://en.cppreference.com/w/cpp/error/rethrow_if_nested)
  void rethrow_if_nested(const E& e);
  /// Makes f the new global terminate handler function and returns the previously installed std::terminate_handler. f shall terminate execution of the program without returning to its caller, otherwise the behavior is undefined.
  /// [cppreference](https://en.cppreference.com/w/cpp/error/set_terminate)
  std::terminate_handler set_terminate(std::terminate_handler f);
  /// Makes f the new global std::unexpected_handler and returns the previously installed std::unexpected_handler.
  /// [cppreference](https://en.cppreference.com/w/cpp/error/set_unexpected)
  std::unexpected_handler set_unexpected(std::unexpected_handler f);
  /// std::terminate() is called by the C++ runtime when the program cannot continue for any of the following reasons:
  /// [cppreference](https://en.cppreference.com/w/cpp/error/terminate)
  void terminate();
  /// std::terminate_handler is the function pointer type (pointer to function that takes no arguments and returns void), which is installed and queried by the functions std::set_terminate and std::get_terminate and called by std::terminate.
  /// [cppreference](https://en.cppreference.com/w/cpp/error/terminate_handler)
  class terminate_handler {
  };
  /// If std::decay<T>::type is a non-final non-union class type that is neither std::nested_exception nor derived from std::nested_exception, throws an exception of an unspecified type that is publicly derived from both std::nested_exception and from std::decay<T>::type, and constructed from std::forward<T>(t). 
  /// [cppreference](https://en.cppreference.com/w/cpp/error/throw_with_nested)
  void throw_with_nested(T&& t);
  /// Detects if the current thread has a live exception object, that is, an exception has been thrown or rethrown and not yet entered a matching catch clause, std::terminate or std::unexpected. In other words, std::uncaught_exception detects if stack unwinding is currently in progress.
  /// [cppreference](https://en.cppreference.com/w/cpp/error/uncaught_exception)
  bool uncaught_exception();
  /// Detects if the current thread has a live exception object, that is, an exception has been thrown or rethrown and not yet entered a matching catch clause, std::terminate or std::unexpected. In other words, std::uncaught_exception detects if stack unwinding is currently in progress.
  /// [cppreference](https://en.cppreference.com/w/cpp/error/uncaught_exception)
  int uncaught_exceptions();
  /// std::unexpected_handler is the function pointer type (pointer to function that takes no arguments and returns void), which is installed and queried by the functions std::set_unexpected and std::get_unexpected and called by std::unexpected.
  /// [cppreference](https://en.cppreference.com/w/cpp/error/unexpected_handler)
  class unexpected_handler {
  };
}
