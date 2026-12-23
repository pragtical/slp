/// Qualify names in `std` after including `<condition_variable>`.
namespace std {
  /// std::condition_variable is a synchronization primitive used with a std::mutex to block one or more threads until another thread both modifies a shared variable (the condition) and notifies the std::condition_variable.
  /// [cppreference](https://en.cppreference.com/w/cpp/thread/condition_variable)
  class condition_variable {
    /// Accesses the native handle of *this.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/condition_variable/native_handle)
    native_handle_type native_handle();
    /// Unblocks all threads currently waiting for *this.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/condition_variable/notify_all)
    void notify_all();
    /// If any threads are waiting on *this, calling notify_one unblocks one of the waiting threads.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/condition_variable/notify_one)
    void notify_one();
    /// wait causes the current thread to block until the condition variable is notified or a spurious wakeup occurs. pred can be optionally provided to detect spurious wakeup.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/condition_variable/wait)
    void wait(std::unique_lock<std::mutex>& lock);
    /// wait causes the current thread to block until the condition variable is notified or a spurious wakeup occurs. pred can be optionally provided to detect spurious wakeup.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/condition_variable/wait)
    void wait(std::unique_lock<std::mutex>& lock, Predicate pred);
    /// wait_for causes the current thread to block until the condition variable is notified, the given duration has been elapsed, or a spurious wakeup occurs. pred can be optionally provided to detect spurious wakeup.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/condition_variable/wait_for)
    std::cv_status wait_for(std::unique_lock<std::mutex>& lock, const std::chrono::duration<Rep, Period>& rel_time);
    /// wait_for causes the current thread to block until the condition variable is notified, the given duration has been elapsed, or a spurious wakeup occurs. pred can be optionally provided to detect spurious wakeup.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/condition_variable/wait_for)
    bool wait_for(std::unique_lock<std::mutex>& lock, const std::chrono::duration<Rep, Period>& rel_time, Predicate pred);
    /// wait_until causes the current thread to block until the condition variable is notified, the given time point has been reached, or a spurious wakeup occurs. pred can be optionally provided to detect spurious wakeup.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/condition_variable/wait_until)
    std::cv_status wait_until(std::unique_lock<std::mutex>& lock, const std::chrono::time_point<Clock, Duration>& abs_time);
    /// wait_until causes the current thread to block until the condition variable is notified, the given time point has been reached, or a spurious wakeup occurs. pred can be optionally provided to detect spurious wakeup.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/condition_variable/wait_until)
    bool wait_until(std::unique_lock<std::mutex>& lock, const std::chrono::time_point<Clock, Duration>& abs_time, Predicate pred);
  };
  /// The condition_variable_any class is a generalization of std::condition_variable. Whereas std::condition_variable works only on std::unique_lock<std::mutex>, condition_variable_any can operate on any lock that meets the BasicLockable requirements.
  /// [cppreference](https://en.cppreference.com/w/cpp/thread/condition_variable_any)
  class condition_variable_any {
    /// Unblocks all threads currently waiting for *this.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/condition_variable_any/notify_all)
    void notify_all();
    /// If any threads are waiting on *this, calling notify_one unblocks one of the waiting threads.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/condition_variable_any/notify_one)
    void notify_one();
    /// wait causes the current thread to block until the condition variable is notified or a spurious wakeup occurs. pred can be optionally provided to detect spurious wakeup.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/condition_variable_any/wait)
    void wait(Lock& lock);
    /// wait causes the current thread to block until the condition variable is notified or a spurious wakeup occurs. pred can be optionally provided to detect spurious wakeup.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/condition_variable_any/wait)
    void wait(Lock& lock, Predicate pred);
    /// wait causes the current thread to block until the condition variable is notified or a spurious wakeup occurs. pred can be optionally provided to detect spurious wakeup.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/condition_variable_any/wait)
    bool wait(Lock& lock, std::stop_token stoken, Predicate pred);
    /// wait_for causes the current thread to block until the condition variable is notified, the given duration has been elapsed, or a spurious wakeup occurs. pred can be optionally provided to detect spurious wakeup.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/condition_variable_any/wait_for)
    std::cv_status wait_for(Lock& lock, const std::chrono::duration<Rep, Period>& rel_time);
    /// wait_for causes the current thread to block until the condition variable is notified, the given duration has been elapsed, or a spurious wakeup occurs. pred can be optionally provided to detect spurious wakeup.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/condition_variable_any/wait_for)
    bool wait_for(Lock& lock, const std::chrono::duration<Rep, Period>& rel_time, Predicate pred);
    /// wait_for causes the current thread to block until the condition variable is notified, the given duration has been elapsed, or a spurious wakeup occurs. pred can be optionally provided to detect spurious wakeup.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/condition_variable_any/wait_for)
    bool wait_for(Lock& lock, std::stop_token stoken, const std::chrono::duration<Rep, Period>& rel_time, Predicate pred);
    /// wait_until causes the current thread to block until the condition variable is notified, the given duration has been elapsed, or a spurious wakeup occurs. pred can be optionally provided to detect spurious wakeup.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/condition_variable_any/wait_until)
    std::cv_status wait_until(Lock& lock, const std::chrono::time_point<Clock, Duration>& abs_time);
    /// wait_until causes the current thread to block until the condition variable is notified, the given duration has been elapsed, or a spurious wakeup occurs. pred can be optionally provided to detect spurious wakeup.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/condition_variable_any/wait_until)
    bool wait_until(Lock& lock, const std::chrono::time_point<Clock, Duration>& abs_time, Predicate pred);
    /// wait_until causes the current thread to block until the condition variable is notified, the given duration has been elapsed, or a spurious wakeup occurs. pred can be optionally provided to detect spurious wakeup.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/condition_variable_any/wait_until)
    bool wait_until(Lock& lock, std::stop_token stoken, const std::chrono::time_point<Clock, Duration>& abs_time, Predicate pred);
  };
  /// The scoped enumeration std::cv_status describes whether a timed wait returned because of timeout or not.
  /// [cppreference](https://en.cppreference.com/w/cpp/thread/cv_status)
  extern auto cv_status;
  /// notify_all_at_thread_exit provides a mechanism to notify other threads that a given thread has completely finished, including destroying all thread_local objects. It operates as follows:
  /// [cppreference](https://en.cppreference.com/w/cpp/thread/notify_all_at_thread_exit)
  void notify_all_at_thread_exit(std::condition_variable& cond, std::unique_lock<std::mutex> lk);
}
