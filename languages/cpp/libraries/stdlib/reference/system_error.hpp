/// Qualify names in `std` after including `<system_error>`.
namespace std {
  /// The scoped enumeration std::errc defines the values of portable error conditions that correspond to the POSIX error codes.
  /// [cppreference](https://en.cppreference.com/w/cpp/error/errc)
  class errc {
  };
  /// std::error_category serves as the base class for specific error category types, such as std::system_category, std::iostream_category, etc. 
  /// [cppreference](https://en.cppreference.com/w/cpp/error/error_category)
  class error_category {
    /// Returns the error condition for the given error value.
    /// [cppreference](https://en.cppreference.com/w/cpp/error/error_category/default_error_condition)
    virtual std::error_condition default_error_condition(int val);
    /// Checks whether error code is equivalent to an error condition for the error category represented by *this.
    /// [cppreference](https://en.cppreference.com/w/cpp/error/error_category/equivalent)
    virtual bool equivalent(int code, const std::error_condition& condition);
    /// Checks whether error code is equivalent to an error condition for the error category represented by *this.
    /// [cppreference](https://en.cppreference.com/w/cpp/error/error_category/equivalent)
    virtual bool equivalent(const std::error_code& code, int condition);
    /// Returns a string describing the given error condition for the error category represented by *this.
    /// [cppreference](https://en.cppreference.com/w/cpp/error/error_category/message)
    virtual std::string message(int condition);
    /// Returns a pointer to a null-terminated byte string that specifies the name of the error category.
    /// [cppreference](https://en.cppreference.com/w/cpp/error/error_category/name)
    virtual const char* name();
  };
  /// std::error_code represents a platform-dependent error code value. 
  /// [cppreference](https://en.cppreference.com/w/cpp/error/error_code)
  class error_code {
    /// Replaces the contents with error code value val and corresponding category cat.
    /// [cppreference](https://en.cppreference.com/w/cpp/error/error_code/assign)
    void assign(int val, const error_category& cat);
    /// Returns the error category of the error code.
    /// [cppreference](https://en.cppreference.com/w/cpp/error/error_code/category)
    const std::error_category& category();
    /// Replaces the error code and error category with default values.
    /// [cppreference](https://en.cppreference.com/w/cpp/error/error_code/clear)
    void clear();
    /// Returns the default error condition for the current error value.
    /// [cppreference](https://en.cppreference.com/w/cpp/error/error_code/default_error_condition)
    std::error_condition default_error_condition();
    /// Returns the message corresponding to the current error code value and category.
    /// [cppreference](https://en.cppreference.com/w/cpp/error/error_code/message)
    std::string message();
    /// Returns the platform dependent error code value.
    /// [cppreference](https://en.cppreference.com/w/cpp/error/error_code/value)
    int value();
  };
  /// std::error_condition holds a platform-independent value identifying an error condition. Like std::error_code, it is uniquely identified by an integer value and a std::error_category, but unlike std::error_code, the value is not platform-dependent.
  /// [cppreference](https://en.cppreference.com/w/cpp/error/error_condition)
  class error_condition {
    /// Assigns contents to an error condition. Sets the error value to val and error category to cat.
    /// [cppreference](https://en.cppreference.com/w/cpp/error/error_condition/assign)
    void assign(int val, const error_category& cat);
    /// Returns the stored error category.
    /// [cppreference](https://en.cppreference.com/w/cpp/error/error_condition/category)
    const error_category& category();
    /// Clears the state of the error condition. Sets the error value to ​0​ and error category to std::generic_category.
    /// [cppreference](https://en.cppreference.com/w/cpp/error/error_condition/clear)
    void clear();
    /// Returns an explanatory message for the stored error value and error category. Effectively calls category().message(value()).
    /// [cppreference](https://en.cppreference.com/w/cpp/error/error_condition/message)
    std::string message();
    /// Returns the stored error value.
    /// [cppreference](https://en.cppreference.com/w/cpp/error/error_condition/value)
    int value();
  };
  /// Obtains a reference to the static error category object for generic errors. The object is required to override the virtual function error_category::name() to return a pointer to the string "generic". It is used to identify error conditions that correspond to the POSIX errno codes.
  /// [cppreference](https://en.cppreference.com/w/cpp/error/generic_category)
  const std::error_category& generic_category();
  /// If T is an error code enumeration (such as std::io_errc and std::future_errc), this template provides the member constant value equal true. For any other type, value is false.
  /// [cppreference](https://en.cppreference.com/w/cpp/error/error_code/is_error_code_enum)
  class is_error_code_enum {
  };
  /// If T is an error condition enum (such as std::errc), this template provides the member constant value equal true. For any other type, value is false.
  /// [cppreference](https://en.cppreference.com/w/cpp/error/error_condition/is_error_condition_enum)
  class is_error_condition_enum {
  };
  /// If T is an error condition enum (such as std::errc), this template provides the member constant value equal true. For any other type, value is false.
  /// [cppreference](https://en.cppreference.com/w/cpp/error/error_condition/is_error_condition_enum)
  extern auto is_error_condition_enum_v;
  /// Obtains a reference to the static error category object for errors reported by the operating system. 
  /// [cppreference](https://en.cppreference.com/w/cpp/error/system_category)
  const std::error_category& system_category();
  /// std::system_error is the type of the exception thrown by various library functions (typically the functions that interface with the OS facilities, e.g. the constructor of std::thread) when the exception has an associated std::error_code, which may be reported.
  /// [cppreference](https://en.cppreference.com/w/cpp/error/system_error)
  class system_error {
    /// Returns the stored error code.
    /// [cppreference](https://en.cppreference.com/w/cpp/error/system_error/code)
    const std::error_code& code();
    /// Returns the explanatory string.
    /// [cppreference](https://en.cppreference.com/w/cpp/error/exception/what)
    virtual const char* what();
  };
}
