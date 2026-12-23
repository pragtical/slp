/// Qualify names in `std` after including `<future>`.
namespace std {
  /// The function template std::async runs the function f asynchronously (potentially in a separate thread which might be a part of a thread pool) and returns a std::future that will eventually hold the result of that function call.
  /// [cppreference](https://en.cppreference.com/w/cpp/thread/async)
  std::future</* see below */> async(F&& f, Args&&... args);
  /// The function template std::async runs the function f asynchronously (potentially in a separate thread which might be a part of a thread pool) and returns a std::future that will eventually hold the result of that function call.
  /// [cppreference](https://en.cppreference.com/w/cpp/thread/async)
  std::future</* see below */> async(std::launch policy, F&& f, Args&&... args);
  /// The class template std::future provides a mechanism to access the result of asynchronous operations:
  /// [cppreference](https://en.cppreference.com/w/cpp/thread/future)
  class future {
    /// The get member function waits (by calling wait()) until the shared state is ready, then retrieves the value stored in the shared state (if any). Right after calling this function, valid() is false.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/future/get)
    T get();
    /// Transfers the shared state of *this, if any, to a std::shared_future object. Multiple std::shared_future objects may reference the same shared state, which is not possible with std::future.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/future/share)
    std::shared_future<T> share();
    /// Checks if the future refers to a shared state.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/future/valid)
    bool valid();
    /// Blocks until the result becomes available. valid() == true after the call.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/future/wait)
    void wait();
    /// Waits for the result to become available. Blocks until specified timeout_duration has elapsed or the result becomes available, whichever comes first. The return value identifies the state of the result.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/future/wait_for)
    std::future_status wait_for(const std::chrono::duration<Rep,Period>& timeout_duration);
    /// wait_until waits for a result to become available. It blocks until specified timeout_time has been reached or the result becomes available, whichever comes first. The return value indicates why wait_until returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/future/wait_until)
    std::future_status wait_until(const std::chrono::time_point<Clock,Duration>& timeout_time);
  };
  /// Obtains a reference to the static error category object for the errors related to futures and promises. The object is required to override the virtual function error_category::name() to return a pointer to the string "future". It is used to identify error codes provided in the exceptions of type std::future_error.
  /// [cppreference](https://en.cppreference.com/w/cpp/thread/future_category)
  const std::error_category& future_category();
  /// The scoped enumeration std::future_errc defines the error codes reported by std::future and related classes in std::future_error exception objects. 
  /// [cppreference](https://en.cppreference.com/w/cpp/thread/future_errc)
  class future_errc {
  };
  /// The class std::future_error defines an exception object that is thrown on failure by the functions in the thread library that deal with asynchronous execution and shared states (std::future, std::promise, etc). Similar to std::system_error, this exception carries an error code compatible with std::error_code.
  /// [cppreference](https://en.cppreference.com/w/cpp/thread/future_error)
  class future_error {
    /// Returns the stored error code.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/future_error/code)
    const std::error_code& code();
    /// Returns the explanatory string.
    /// [cppreference](https://en.cppreference.com/w/cpp/error/exception/what)
    virtual const char* what();
  };
  /// Specifies state of a future as returned by wait_for and wait_until functions of std::future and std::shared_future.
  /// [cppreference](https://en.cppreference.com/w/cpp/thread/future_status)
  class future_status;
  /// std::launch is a BitmaskType. It specifies the launch policy for a task executed by the std::async function.
  /// [cppreference](https://en.cppreference.com/w/cpp/thread/launch)
  class launch;
  /// The class template std::packaged_task wraps any Callable target (function, lambda expression, bind expression, or another function object) so that it can be invoked asynchronously. Its return value or exception thrown is stored in a shared state which can be accessed through std::future objects.
  /// [cppreference](https://en.cppreference.com/w/cpp/thread/packaged_task)
  class packaged_task {
    /// Returns a future which shares the same shared state as *this.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/packaged_task/get_future)
    std::future<R> get_future();
    /// Calls the stored task as if by INVOKE<R>(f, args...), where f is the stored task. The return value of the task or any exception thrown by it is stored in the shared state of *this.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/packaged_task/make_ready_at_thread_exit)
    void make_ready_at_thread_exit(ArgTypes... args);
    /// Resets the state abandoning the results of previous executions. New shared state is constructed.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/packaged_task/reset)
    void reset();
    /// Exchanges the shared states and stored tasks of *this and other.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/packaged_task/swap)
    void swap(packaged_task& other);
    /// Checks whether *this has a shared state.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/packaged_task/valid)
    bool valid();
  };
  /// Base template.
  /// [cppreference](https://en.cppreference.com/w/cpp/thread/promise)
  class promise {
    /// Returns a future object associated with the same shared state as *this.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/promise/get_future)
    std::future<R> get_future();
    /// Atomically stores the exception pointer p into the shared state and makes the state ready.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/promise/set_exception)
    void set_exception(std::exception_ptr p);
    /// Stores the exception pointer p into the shared state without making the state ready immediately. The state is made ready when the current thread exits, after all variables with thread-local storage duration have been destroyed.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/promise/set_exception_at_thread_exit)
    void set_exception_at_thread_exit(std::exception_ptr p);
    /// 1-3) Atomically stores value into the shared state and makes the state ready.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/promise/set_value)
    void set_value(const R& value);
    /// 1-3) Atomically stores value into the shared state and makes the state ready.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/promise/set_value)
    void set_value(R&& value);
    /// 1-3) Atomically stores value into the shared state and makes the state ready.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/promise/set_value)
    void set_value(R& value);
    /// 1-3) Atomically stores value into the shared state and makes the state ready.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/promise/set_value)
    void set_value();
    /// Stores the value into the shared state without making the state ready immediately. The state is made ready when the current thread exits, after all variables with thread-local storage duration have been destroyed.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/promise/set_value_at_thread_exit)
    void set_value_at_thread_exit(const R& value);
    /// Stores the value into the shared state without making the state ready immediately. The state is made ready when the current thread exits, after all variables with thread-local storage duration have been destroyed.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/promise/set_value_at_thread_exit)
    void set_value_at_thread_exit(R&& value);
    /// Stores the value into the shared state without making the state ready immediately. The state is made ready when the current thread exits, after all variables with thread-local storage duration have been destroyed.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/promise/set_value_at_thread_exit)
    void set_value_at_thread_exit(R& value);
    /// Stores the value into the shared state without making the state ready immediately. The state is made ready when the current thread exits, after all variables with thread-local storage duration have been destroyed.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/promise/set_value_at_thread_exit)
    void set_value_at_thread_exit();
    /// Exchanges the shared states of two promise objects.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/promise/swap)
    void swap(promise& other);
  };
  /// The class template std::shared_future provides a mechanism to access the result of asynchronous operations, similar to std::future, except that multiple threads are allowed to wait for the same shared state. 
  /// [cppreference](https://en.cppreference.com/w/cpp/thread/shared_future)
  class shared_future {
    /// The get member function waits (by calling wait()) until the shared state is ready, then retrieves the value stored in the shared state (if any).
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/shared_future/get)
    const T& get();
    /// Checks if the future refers to a shared state.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/shared_future/valid)
    bool valid();
    /// Blocks until the result becomes available. valid() == true after the call.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/shared_future/wait)
    void wait();
    /// Waits for the result to become available. Blocks until specified timeout_duration has elapsed or the result becomes available, whichever comes first. The return value identifies the state of the result.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/shared_future/wait_for)
    std::future_status wait_for(const std::chrono::duration<Rep,Period>& timeout_duration);
    /// wait_until waits for a result to become available. It blocks until specified timeout_time has been reached or the result becomes available, whichever comes first. The return value indicates why wait_until returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/shared_future/wait_until)
    std::future_status wait_until(const std::chrono::time_point<Clock,Duration>& timeout_time);
  };
}
