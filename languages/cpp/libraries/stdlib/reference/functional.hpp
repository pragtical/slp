/// Qualify names in `std` after including `<functional>`.
namespace std {
  /// std::bad_function_call is the type of the exception thrown by std::function::operator() if the function wrapper has no target.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/functional/bad_function_call)
  class bad_function_call {
    /// Returns the explanatory string.
    /// [cppreference](https://en.cppreference.com/w/cpp/error/exception/what)
    virtual const char* what();
  };
  /// std::binary_function is a base class for creating function objects with two arguments.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/functional/binary_function)
  class binary_function {
  };
  /// std::binary_negate is a wrapper function object returning the complement of the binary predicate it holds.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/functional/binary_negate)
  class binary_negate {
  };
  /// The function template std::bind generates a forwarding call wrapper for f. Calling this wrapper is equivalent to invoking f with some of its arguments bound to args.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/functional/bind)
  /* unspecified */ bind(F&& f, Args&&... args);
  /// Binds a given argument x to a first or second parameter of the given binary function object f. That is, stores x within the resulting wrapper, which, if called, passes x as the first or the second parameter of f.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/functional/bind12)
  std::binder1st<F> bind1st(const F& f, const T& x);
  /// Binds a given argument x to a first or second parameter of the given binary function object f. That is, stores x within the resulting wrapper, which, if called, passes x as the first or the second parameter of f.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/functional/bind12)
  std::binder2nd<F> bind2nd(const F& f, const T& x);
  /// Function templates std::bind_front and std::bind_back generate a perfect forwarding call wrapper which allows to invoke the callable target with its (1,2) first or (3,4) last sizeof...(Args) parameters bound to args.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/functional/bind_front)
  /* unspecified */ bind_back(F&& f, Args&&... args);
  /// Function templates std::bind_front and std::bind_back generate a perfect forwarding call wrapper which allows to invoke the callable target with its (1,2) first or (3,4) last sizeof...(Args) parameters bound to args.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/functional/bind_front)
  /* unspecified */ bind_back(Args&&... args);
  /// Function templates std::bind_front and std::bind_back generate a perfect forwarding call wrapper which allows to invoke the callable target with its (1,2) first or (3,4) last sizeof...(Args) parameters bound to args.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/functional/bind_front)
  /* unspecified */ bind_front(F&& f, Args&&... args);
  /// Function templates std::bind_front and std::bind_back generate a perfect forwarding call wrapper which allows to invoke the callable target with its (1,2) first or (3,4) last sizeof...(Args) parameters bound to args.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/functional/bind_front)
  /* unspecified */ bind_front(Args&&... args);
  /// A function object that binds an argument to a binary function.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/functional/binder12)
  class binder1st {
  };
  /// A function object that binds an argument to a binary function.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/functional/binder12)
  class binder2nd {
  };
  /// Function object for performing bitwise AND. Effectively calls operator& on type T.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/functional/bit_and)
  class bit_and {
  };
  /// Function object for performing bitwise NOT. Effectively calls operator~ on type T.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/functional/bit_not)
  class bit_not {
  };
  /// Function object for performing bitwise OR. Effectively calls operator| on type T.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/functional/bit_or)
  class bit_or {
  };
  /// Function object for performing bitwise XOR. Effectively calls operator^ on type T.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/functional/bit_xor)
  class bit_xor {
  };
  /// A searcher suitable for use with the Searcher overload of std::search that implements the Boyer-Moore-Horspool string searching algorithm.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/functional/boyer_moore_horspool_searcher)
  class boyer_moore_horspool_searcher {
  };
  /// A searcher suitable for use with the Searcher overload of std::search that implements the Boyer-Moore string searching algorithm.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/functional/boyer_moore_searcher)
  class boyer_moore_searcher {
  };
  /// Wrapper around a member function pointer. The class instance whose member function to call is passed as a reference to the operator().
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/functional/mem_fun_ref_t)
  class const_mem_fun1_ref_t {
  };
  /// Wrapper around a member function pointer. The class instance whose member function to call is passed as a pointer to the operator().
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/functional/mem_fun_t)
  class const_mem_fun1_t {
  };
  /// Wrapper around a member function pointer. The class instance whose member function to call is passed as a reference to the operator().
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/functional/mem_fun_ref_t)
  class const_mem_fun_ref_t {
  };
  /// Wrapper around a member function pointer. The class instance whose member function to call is passed as a pointer to the operator().
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/functional/mem_fun_t)
  class const_mem_fun_t {
  };
  /// Class template std::copyable_function is a general-purpose polymorphic function wrapper. std::copyable_function objects can store and invoke any CopyConstructible Callable target — functions, lambda expressions, bind expressions, or other function objects, as well as pointers to member functions and pointers to member objects.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/functional/copyable_function)
  class copyable_function;
  /// Function templates ref and cref are helper functions that generate an object of type std::reference_wrapper, using template argument deduction to determine the template argument of the result.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/functional/ref)
  std::reference_wrapper<const T> cref(const T& t);
  /// Function templates ref and cref are helper functions that generate an object of type std::reference_wrapper, using template argument deduction to determine the template argument of the result.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/functional/ref)
  std::reference_wrapper<const T> cref(std::reference_wrapper<T> t);
  /// Function templates ref and cref are helper functions that generate an object of type std::reference_wrapper, using template argument deduction to determine the template argument of the result.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/functional/ref)
  void cref(const T&&);
  /// A class suitable for use with Searcher overload of std::search that delegates the search operation to the pre-C++17 standard library's std::search.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/functional/default_searcher)
  class default_searcher {
  };
  /// Function object for performing division. Effectively calls operator/ on two instances of type T.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/functional/divides)
  class divides {
  };
  /// Function object for performing comparisons. Unless specialised, invokes operator== on type T.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/functional/equal_to)
  class equal_to {
  };
  /// Class template std::function is a general-purpose polymorphic function wrapper. Instances of std::function can store, copy, and invoke any CopyConstructible Callable target -- functions (via pointers thereto), lambda expressions, bind expressions, or other function objects, as well as pointers to member functions and pointers to data members.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/functional/function)
  class function {
    /// Initializes the target with f. The alloc is used to allocate memory for any internal data structures that the function might use.
    /// [cppreference](https://en.cppreference.com/w/cpp/utility/functional/function/assign)
    void assign(F&& f, const Alloc& alloc);
    /// Exchanges the stored callable objects of *this and other.
    /// [cppreference](https://en.cppreference.com/w/cpp/utility/functional/function/swap)
    void swap(function& other);
    /// Returns a pointer to the stored callable function target.
    /// [cppreference](https://en.cppreference.com/w/cpp/utility/functional/function/target)
    T* target();
    /// Returns the type of the stored function.
    /// [cppreference](https://en.cppreference.com/w/cpp/utility/functional/function/target_type)
    const std::type_info& target_type();
  };
  /// Class template std::function_ref is a non-owning function wrapper. 
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/functional/function_ref)
  class function_ref;
  /// Function object for performing comparisons. The main template invokes operator> on type T.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/functional/greater)
  class greater {
  };
  /// Function object for performing comparisons. The main template invokes operator>= on type T.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/functional/greater_equal)
  class greater_equal {
  };
  /// std::identity is a function object type whose operator() returns its argument unchanged.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/functional/identity)
  class identity {
  };
  /// Invoke the Callable object f with the parameters args as by INVOKE(std::forward<F>(f), std::forward<Args>(args)...). This overload participates in overload resolution only if std::is_invocable_v<F, Args...> is true.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/functional/invoke)
  std::invoke_result_t<F, Args...> invoke(F&& f, Args&&... args);
  /// Invoke the Callable object f with the parameters args as by INVOKE(std::forward<F>(f), std::forward<Args>(args)...). This overload participates in overload resolution only if std::is_invocable_v<F, Args...> is true.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/functional/invoke)
  R invoke_r(F&& f, Args&&... args);
  /// If T is a type produced by a call to std::bind (but not std::bind_front or std::bind_back), this template is derived from std::true_type. For any other type (unless user-specialized), this template is derived from std::false_type.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/functional/is_bind_expression)
  class is_bind_expression {
  };
  /// If T is a type produced by a call to std::bind (but not std::bind_front or std::bind_back), this template is derived from std::true_type. For any other type (unless user-specialized), this template is derived from std::false_type.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/functional/is_bind_expression)
  extern auto is_bind_expression_v;
  /// If T is the type of a standard placeholder (_1, _2, _3, ...), then this template is derived from std::integral_constant<int, 1>, std::integral_constant<int, 2>, std::integral_constant<int, 3>, respectively.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/functional/is_placeholder)
  class is_placeholder {
  };
  /// If T is the type of a standard placeholder (_1, _2, _3, ...), then this template is derived from std::integral_constant<int, 1>, std::integral_constant<int, 2>, std::integral_constant<int, 3>, respectively.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/functional/is_placeholder)
  extern auto is_placeholder_v;
  /// Function object for performing comparisons. The main template invokes operator< on type T.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/functional/less)
  class less {
  };
  /// Function object for performing comparisons. The main template invokes operator<= on type T.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/functional/less_equal)
  class less_equal {
  };
  /// Function object for performing logical AND (logical conjunction). Effectively calls operator&& on type T.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/functional/logical_and)
  class logical_and {
  };
  /// Function object for performing logical NOT (logical negation). Effectively calls operator! for type T.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/functional/logical_not)
  class logical_not {
  };
  /// Function object for performing logical OR (logical disjunction). Effectively calls operator|| on type T.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/functional/logical_or)
  class logical_or {
  };
  /// Function template std::mem_fn generates wrapper objects for pointers to members, which can store, copy, and invoke a pointer to member. Both references and pointers (including smart pointers) to an object can be used when invoking a std::mem_fn.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/functional/mem_fn)
  /* unspecified */ mem_fn(M T::* pm);
  /// Creates a member function wrapper object, deducing the target type from the template arguments. The wrapper object expects a pointer to an object of type T as the first parameter to its operator().
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/functional/mem_fun)
  std::mem_fun_t<Res,T> mem_fun(Res (T::*f)());
  /// Creates a member function wrapper object, deducing the target type from the template arguments. The wrapper object expects a pointer to an object of type T as the first parameter to its operator().
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/functional/mem_fun)
  std::const_mem_fun_t<Res,T> mem_fun(Res (T::*f)() const);
  /// Creates a member function wrapper object, deducing the target type from the template arguments. The wrapper object expects a pointer to an object of type T as the first parameter to its operator().
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/functional/mem_fun)
  std::mem_fun1_t<Res,T,Arg> mem_fun(Res (T::*f)(Arg));
  /// Creates a member function wrapper object, deducing the target type from the template arguments. The wrapper object expects a pointer to an object of type T as the first parameter to its operator().
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/functional/mem_fun)
  std::const_mem_fun1_t<Res,T,Arg> mem_fun(Res (T::*f)(Arg) const);
  /// Wrapper around a member function pointer. The class instance whose member function to call is passed as a reference to the operator().
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/functional/mem_fun_ref_t)
  class mem_fun1_ref_t {
  };
  /// Wrapper around a member function pointer. The class instance whose member function to call is passed as a pointer to the operator().
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/functional/mem_fun_t)
  class mem_fun1_t {
  };
  /// Creates a member function wrapper object, deducing the target type from the template arguments. The wrapper object expects a reference to an object of type T as the first parameter to its operator().
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/functional/mem_fun_ref)
  std::mem_fun_ref_t<Res,T> mem_fun_ref(Res (T::*f)());
  /// Creates a member function wrapper object, deducing the target type from the template arguments. The wrapper object expects a reference to an object of type T as the first parameter to its operator().
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/functional/mem_fun_ref)
  std::const_mem_fun_ref_t<Res,T> mem_fun_ref(Res (T::*f)() const);
  /// Creates a member function wrapper object, deducing the target type from the template arguments. The wrapper object expects a reference to an object of type T as the first parameter to its operator().
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/functional/mem_fun_ref)
  std::mem_fun1_ref_t<Res,T,Arg> mem_fun_ref(Res (T::*f)(Arg));
  /// Creates a member function wrapper object, deducing the target type from the template arguments. The wrapper object expects a reference to an object of type T as the first parameter to its operator().
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/functional/mem_fun_ref)
  std::const_mem_fun1_ref_t<Res,T,Arg> mem_fun_ref(Res (T::*f)(Arg) const);
  /// Wrapper around a member function pointer. The class instance whose member function to call is passed as a reference to the operator().
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/functional/mem_fun_ref_t)
  class mem_fun_ref_t {
  };
  /// Wrapper around a member function pointer. The class instance whose member function to call is passed as a pointer to the operator().
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/functional/mem_fun_t)
  class mem_fun_t {
  };
  /// Function object for performing subtraction. Effectively calls operator- on two instances of type T.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/functional/minus)
  class minus {
  };
  /// Function object for computing remainders of divisions. Implements operator% for type T.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/functional/modulus)
  class modulus {
  };
  /// Class template std::move_only_function is a general-purpose polymorphic function wrapper. 
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/functional/move_only_function)
  class move_only_function;
  /// Function object for performing multiplication. Effectively calls operator* on two instances of type T.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/functional/multiplies)
  class multiplies {
  };
  /// Function object for performing negation. Effectively calls operator- on an instance of type T.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/functional/negate)
  class negate {
  };
  /// std::not1 is a helper function to create a function object that returns the complement of the unary predicate function passed. The function object created is of type std::unary_negate<Predicate>.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/functional/not1)
  std::unary_negate<Predicate> not1(const Predicate& pred);
  /// std::not2 is a helper function to create a function object that returns the complement of the binary predicate function passed. The function object created is of type std::binary_negate<Predicate>.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/functional/not2)
  std::binary_negate<Predicate> not2(const Predicate& pred);
  /// Function object for performing comparisons. Unless specialised, invokes operator!= on type T.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/functional/not_equal_to)
  class not_equal_to {
  };
  /// Creates a forwarding call wrapper that returns the negation of the callable object it holds.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/functional/not_fn)
  /* unspecified */ not_fn(F&& f);
  /// Creates a forwarding call wrapper that returns the negation of the callable object it holds.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/functional/not_fn)
  /* unspecified */ not_fn();
  /// Include `<functional>` to use `std::op`.
  class op;
  /// Function object for performing addition. Effectively calls operator+ on two instances of type T.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/functional/plus)
  class plus {
  };
  /// Creates a function wrapper object (either std::pointer_to_unary_function or std::pointer_to_binary_function), deducing the target type from the template arguments.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/functional/ptr_fun)
  std::pointer_to_unary_function<Arg,Result> ptr_fun(Result (*f)(Arg));
  /// Creates a function wrapper object (either std::pointer_to_unary_function or std::pointer_to_binary_function), deducing the target type from the template arguments.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/functional/ptr_fun)
  std::pointer_to_binary_function<Arg1,Arg2,Result> ptr_fun(Result (*f)(Arg1, Arg2));
  /// Function templates ref and cref are helper functions that generate an object of type std::reference_wrapper, using template argument deduction to determine the template argument of the result.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/functional/ref)
  std::reference_wrapper<T> ref(T& t);
  /// Function templates ref and cref are helper functions that generate an object of type std::reference_wrapper, using template argument deduction to determine the template argument of the result.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/functional/ref)
  std::reference_wrapper<T> ref(std::reference_wrapper<T> t);
  /// Function templates ref and cref are helper functions that generate an object of type std::reference_wrapper, using template argument deduction to determine the template argument of the result.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/functional/ref)
  void ref(const T&&);
  /// std::reference_wrapper is a class template that wraps a reference in a copyable, assignable object.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/functional/reference_wrapper)
  class reference_wrapper {
    /// Returns the stored reference.
    /// [cppreference](https://en.cppreference.com/w/cpp/utility/functional/reference_wrapper/get)
    T& get();
  };
  /// std::unary_function is a base class for creating function objects with one argument.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/functional/unary_function)
  class unary_function {
  };
  /// std::unary_negate is a wrapper function object returning the complement of the unary predicate it holds.
  /// [cppreference](https://en.cppreference.com/w/cpp/utility/functional/unary_negate)
  class unary_negate {
  };
}
/// Qualify names in `std::ranges` after including `<functional>`.
namespace std {
  /// Qualify names in `std::ranges` after including `<functional>`.
  namespace ranges {
    /// Function object for performing comparisons. The parameter types of the function call operator (but not the return type) are deduced from the arguments.
    /// [cppreference](https://en.cppreference.com/w/cpp/utility/functional/ranges/equal_to)
    class equal_to {
    };
    /// Function object for performing comparisons. Deduces the parameter types of the function call operator from the arguments (but not the return type).
    /// [cppreference](https://en.cppreference.com/w/cpp/utility/functional/ranges/greater)
    class greater {
    };
    /// Function object for performing comparisons. Deduces the parameter types of the function call operator from the arguments (but not the return type).
    /// [cppreference](https://en.cppreference.com/w/cpp/utility/functional/ranges/greater_equal)
    class greater_equal {
    };
    /// Function object for performing comparisons. Deduces the parameter types of the function call operator from the arguments (but not the return type).
    /// [cppreference](https://en.cppreference.com/w/cpp/utility/functional/ranges/less)
    class less {
    };
    /// Function object for performing comparisons. Deduces the parameter types of the function call operator from the arguments (but not the return type).
    /// [cppreference](https://en.cppreference.com/w/cpp/utility/functional/ranges/less_equal)
    class less_equal {
    };
    /// Function object for performing comparisons. Deduces the parameter types of the function call operator from the arguments (but not the return type).
    /// [cppreference](https://en.cppreference.com/w/cpp/utility/functional/ranges/not_equal_to)
    class not_equal_to {
    };
  }
}
