/// Qualify names in `std` after including `<execution>`.
namespace std {
  /// Checks whether T is a standard or implementation-defined execution policy type.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/is_execution_policy)
  class is_execution_policy {
  };
  /// Checks whether T is a standard or implementation-defined execution policy type.
  /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/is_execution_policy)
  extern auto is_execution_policy_v;
}
/// Qualify names in `std::execution` after including `<execution>`.
namespace std {
  /// Qualify names in `std::execution` after including `<execution>`.
  namespace execution {
    /// Include `<execution>` to use `std::execution::par`.
    class par;
    /// Include `<execution>` to use `std::execution::par_unseq`.
    class par_unseq;
    /// The execution policy type used as a unique type to disambiguate parallel algorithm overloading and require that a parallel algorithm's execution may not be parallelized. The invocations of element access functions in parallel algorithms invoked with this policy (usually specified as std::execution::seq) are indeterminately sequenced in the calling thread.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/execution_policy_tag_t)
    class parallel_policy {
    };
    /// The execution policy type used as a unique type to disambiguate parallel algorithm overloading and require that a parallel algorithm's execution may not be parallelized. The invocations of element access functions in parallel algorithms invoked with this policy (usually specified as std::execution::seq) are indeterminately sequenced in the calling thread.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/execution_policy_tag_t)
    class parallel_unsequenced_policy {
    };
    /// Include `<execution>` to use `std::execution::seq`.
    class seq;
    /// The execution policy type used as a unique type to disambiguate parallel algorithm overloading and require that a parallel algorithm's execution may not be parallelized. The invocations of element access functions in parallel algorithms invoked with this policy (usually specified as std::execution::seq) are indeterminately sequenced in the calling thread.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/execution_policy_tag_t)
    class sequenced_policy {
    };
    /// Include `<execution>` to use `std::execution::unseq`.
    class unseq;
    /// The execution policy type used as a unique type to disambiguate parallel algorithm overloading and require that a parallel algorithm's execution may not be parallelized. The invocations of element access functions in parallel algorithms invoked with this policy (usually specified as std::execution::seq) are indeterminately sequenced in the calling thread.
    /// [cppreference](https://en.cppreference.com/w/cpp/algorithm/execution_policy_tag_t)
    class unsequenced_policy {
    };
  }
}
