/// Qualify names in `std` after including `<stdexcept>`.
namespace std {
  /// Defines a type of object to be thrown as exception. It may be used by the implementation to report domain errors, that is, situations where the inputs are outside of the domain on which an operation is defined.
  /// [cppreference](https://en.cppreference.com/w/cpp/error/domain_error)
  class domain_error {
    /// Returns the explanatory string.
    /// [cppreference](https://en.cppreference.com/w/cpp/error/exception/what)
    virtual const char* what();
  };
  /// Defines a type of object to be thrown as exception. It reports errors that arise because an argument value has not been accepted.
  /// [cppreference](https://en.cppreference.com/w/cpp/error/invalid_argument)
  class invalid_argument {
    /// Returns the explanatory string.
    /// [cppreference](https://en.cppreference.com/w/cpp/error/exception/what)
    virtual const char* what();
  };
  /// Defines a type of object to be thrown as exception. It reports errors that result from attempts to exceed implementation defined length limits for some object.
  /// [cppreference](https://en.cppreference.com/w/cpp/error/length_error)
  class length_error {
    /// Returns the explanatory string.
    /// [cppreference](https://en.cppreference.com/w/cpp/error/exception/what)
    virtual const char* what();
  };
  /// Defines a type of object to be thrown as exception. It reports errors that are a consequence of faulty logic within the program such as violating logical preconditions or class invariants and may be preventable.
  /// [cppreference](https://en.cppreference.com/w/cpp/error/logic_error)
  class logic_error {
    /// Returns the explanatory string.
    /// [cppreference](https://en.cppreference.com/w/cpp/error/exception/what)
    virtual const char* what();
  };
  /// Defines a type of object to be thrown as exception. It reports errors that are consequence of attempt to access elements out of defined range.
  /// [cppreference](https://en.cppreference.com/w/cpp/error/out_of_range)
  class out_of_range {
    /// Returns the explanatory string.
    /// [cppreference](https://en.cppreference.com/w/cpp/error/exception/what)
    virtual const char* what();
  };
  /// Defines a type of object to be thrown as exception. It can be used to report arithmetic overflow errors (that is, situations where a result of a computation is too large for the destination type).
  /// [cppreference](https://en.cppreference.com/w/cpp/error/overflow_error)
  class overflow_error {
    /// Returns the explanatory string.
    /// [cppreference](https://en.cppreference.com/w/cpp/error/exception/what)
    virtual const char* what();
  };
  /// Defines a type of object to be thrown as exception. It can be used to report range errors (that is, situations where a result of a computation cannot be represented by the destination type).
  /// [cppreference](https://en.cppreference.com/w/cpp/error/range_error)
  class range_error {
    /// Returns the explanatory string.
    /// [cppreference](https://en.cppreference.com/w/cpp/error/exception/what)
    virtual const char* what();
  };
  /// Defines a type of object to be thrown as exception. It reports errors that are due to events beyond the scope of the program and cannot be easily predicted.
  /// [cppreference](https://en.cppreference.com/w/cpp/error/runtime_error)
  class runtime_error {
    /// Returns the explanatory string.
    /// [cppreference](https://en.cppreference.com/w/cpp/error/exception/what)
    virtual const char* what();
  };
  /// Defines a type of object to be thrown as exception. It may be used to report arithmetic underflow errors (that is, situations where the result of a computation is a subnormal floating-point value).
  /// [cppreference](https://en.cppreference.com/w/cpp/error/underflow_error)
  class underflow_error {
    /// Returns the explanatory string.
    /// [cppreference](https://en.cppreference.com/w/cpp/error/exception/what)
    virtual const char* what();
  };
}
