/// Qualify names in `std` after including `<stop_token>`.
namespace std {
  /// Empty tag type intended for use as a placeholder in std::stop_source non-default constructor, that makes the constructed std::stop_source empty with no associated stop-state.
  /// [cppreference](https://en.cppreference.com/w/cpp/thread/stop_source/nostopstate_t)
  class nostopstate;
  /// Empty tag type intended for use as a placeholder in std::stop_source non-default constructor, that makes the constructed std::stop_source empty with no associated stop-state.
  /// [cppreference](https://en.cppreference.com/w/cpp/thread/stop_source/nostopstate_t)
  class nostopstate_t {
  };
  /// The stop_callback class template provides an RAII object type that registers a callback function for an associated std::stop_token object, such that the callback function will be invoked when the std::stop_token's associated std::stop_source is requested to stop.
  /// [cppreference](https://en.cppreference.com/w/cpp/thread/stop_callback)
  class stop_callback {
  };
  /// The stop_source class provides the means to issue a stop request, such as for std::jthread cancellation. 
  /// [cppreference](https://en.cppreference.com/w/cpp/thread/stop_source)
  class stop_source {
    /// Returns a stop_token object associated with the stop_source's stop-state, if the stop_source has stop-state; otherwise returns a default-constructed (empty) stop_token.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/stop_source/get_token)
    std::stop_token get_token();
    /// Issues a stop request to the stop-state, if the stop_source object has a stop-state and it has not yet already had stop requested.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/stop_source/request_stop)
    bool request_stop();
    /// Checks if the stop_source object has a stop-state.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/stop_source/stop_possible)
    bool stop_possible();
    /// Checks if the stop_source object has a stop-state and that state has received a stop request.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/stop_source/stop_requested)
    bool stop_requested();
    /// Exchanges the stop-state of *this and other.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/stop_source/swap)
    void swap(std::stop_source& other);
  };
  /// The stop_token class provides the means to check if a stop request has been made or can be made, for its associated std::stop_source object. It is essentially a thread-safe "view" of the associated stop-state.
  /// [cppreference](https://en.cppreference.com/w/cpp/thread/stop_token)
  class stop_token {
    /// Checks if the stop_token object has associated stop-state, and that state either has already had a stop requested or it has associated std::stop_source object(s).
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/stop_token/stop_possible)
    bool stop_possible();
    /// Checks if the stop_token object has associated stop-state and that state has received a stop request. A default constructed stop_token has no associated stop-state, and thus has not had stop requested.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/stop_token/stop_requested)
    bool stop_requested();
    /// Exchanges the associated stop-state of *this and other.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/stop_token/swap)
    void swap(std::stop_token& other);
  };
}
