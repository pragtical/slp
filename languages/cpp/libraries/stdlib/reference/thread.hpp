/// Qualify names in `std` after including `<thread>`.
namespace std {
  /// The class jthread represents a single thread of execution. It has the same general behavior as std::thread, except that jthread automatically rejoins on destruction, and can be cancelled/stopped in certain situations.
  /// [cppreference](https://en.cppreference.com/w/cpp/thread/jthread)
  class jthread {
    /// Separates the thread of execution from the jthread object, allowing execution to continue independently. Any allocated resources will be freed once the thread exits.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/jthread/detach)
    void detach();
    /// Returns a value of std::jthread::id (which is a type alias for std::thread::id) identifying the thread associated with *this.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/jthread/get_id)
    std::jthread::id get_id();
    /// Returns a std::stop_source associated with the same shared stop-state as held internally by the jthread object.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/jthread/get_stop_source)
    std::stop_source get_stop_source();
    /// Returns a std::stop_token associated with the same shared stop-state held internally by the jthread object.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/jthread/get_stop_token)
    std::stop_token get_stop_token();
    /// Returns the number of concurrent threads supported by the implementation. The value should be considered only a hint.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/jthread/hardware_concurrency)
    static unsigned int hardware_concurrency();
    /// Blocks the current thread until the thread identified by *this finishes its execution.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/jthread/join)
    void join();
    /// Checks if the std::jthread object identifies an active thread of execution. Specifically, returns true if get_id() != std::jthread::id(). So a default constructed jthread is not joinable.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/jthread/joinable)
    bool joinable();
    /// Returns the implementation defined underlying thread handle.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/jthread/native_handle)
    native_handle_type native_handle();
    /// Issues a stop request to the internal stop-state, if it has not yet already had stop requested.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/jthread/request_stop)
    bool request_stop();
    /// Exchanges the underlying handles of two jthread objects.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/jthread/swap)
    void swap(std::jthread& other);
  };
  /// The class thread represents a single thread of execution. Threads allow multiple functions to execute concurrently.
  /// [cppreference](https://en.cppreference.com/w/cpp/thread/thread)
  class thread {
    /// Separates the thread of execution from the thread object, allowing execution to continue independently. Any allocated resources will be freed once the thread exits.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/thread/detach)
    void detach();
    /// Returns a value of std::thread::id identifying the thread associated with *this.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/thread/get_id)
    std::thread::id get_id();
    /// Returns the number of concurrent threads supported by the implementation. The value should be considered only a hint.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/thread/hardware_concurrency)
    static unsigned int hardware_concurrency();
    /// Blocks the current thread until the thread identified by *this finishes its execution.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/thread/join)
    void join();
    /// Checks if the std::thread object identifies an active thread of execution. Specifically, returns true if get_id() != std::thread::id(). So a default constructed thread is not joinable.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/thread/joinable)
    bool joinable();
    /// Returns the implementation defined underlying thread handle.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/thread/native_handle)
    native_handle_type native_handle();
    /// Exchanges the underlying handles of two thread objects.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/thread/swap)
    void swap(std::thread& other);
  };
}
/// Qualify names in `std::this_thread` after including `<thread>`.
namespace std {
  /// Qualify names in `std::this_thread` after including `<thread>`.
  namespace this_thread {
    /// Returns the id of the current thread.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/get_id)
    std::thread::id get_id();
    /// Blocks the execution of the current thread for at least the specified sleep_duration.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/sleep_for)
    void sleep_for(const std::chrono::duration<Rep, Period>& sleep_duration);
    /// Blocks the execution of the current thread until specified sleep_time has been reached.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/sleep_until)
    void sleep_until(const std::chrono::time_point<Clock, Duration>& sleep_time);
    /// Provides a hint to the implementation to reschedule the execution of threads, allowing other threads to run.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/yield)
    void yield();
  }
}
