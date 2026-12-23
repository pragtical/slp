/// Qualify names in `std` after including `<semaphore>`.
namespace std {
  /// A counting_semaphore is a lightweight synchronization primitive that can control access to a shared resource. Unlike a std::mutex, a counting_semaphore allows more than one concurrent access to the same resource, for at least LeastMaxValue concurrent accessors. The program is ill-formed if LeastMaxValue is negative.
  /// [cppreference](https://en.cppreference.com/w/cpp/thread/counting_semaphore)
  class binary_semaphore {
    /// Atomically decrements the internal counter by 1 if it is greater than ​0​; otherwise blocks until it is greater than ​0​ and can successfully decrement the internal counter.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/counting_semaphore/acquire)
    void acquire();
    /// Atomically increments the internal counter by the value of update. Any thread(s) waiting for the counter to be greater than ​0​, such as due to being blocked in acquire, will subsequently be unblocked.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/counting_semaphore/release)
    void release(std::ptrdiff_t update = 1);
    /// Tries to atomically decrement the internal counter by 1 if it is greater than ​0​; no blocking occurs regardless.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/counting_semaphore/try_acquire)
    bool try_acquire();
    /// Tries to atomically decrement the internal counter by 1 if it is greater than ​0​; otherwise blocks until it is greater than ​0​ and can successfully decrement the internal counter, or the rel_time duration has been exceeded.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/counting_semaphore/try_acquire_for)
    bool try_acquire_for(const std::chrono::duration<Rep, Period>& rel_time);
    /// Tries to atomically decrement the internal counter by 1 if it is greater than ​0​; otherwise blocks until it is greater than ​0​ and can successfully decrement the internal counter, or the abs_time time point has been passed.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/counting_semaphore/try_acquire_until)
    bool try_acquire_until(const std::chrono::time_point<Clock, Duration>& abs_time);
  };
  /// A counting_semaphore is a lightweight synchronization primitive that can control access to a shared resource. Unlike a std::mutex, a counting_semaphore allows more than one concurrent access to the same resource, for at least LeastMaxValue concurrent accessors. The program is ill-formed if LeastMaxValue is negative.
  /// [cppreference](https://en.cppreference.com/w/cpp/thread/counting_semaphore)
  class counting_semaphore {
    /// Atomically decrements the internal counter by 1 if it is greater than ​0​; otherwise blocks until it is greater than ​0​ and can successfully decrement the internal counter.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/counting_semaphore/acquire)
    void acquire();
    /// Atomically increments the internal counter by the value of update. Any thread(s) waiting for the counter to be greater than ​0​, such as due to being blocked in acquire, will subsequently be unblocked.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/counting_semaphore/release)
    void release(std::ptrdiff_t update = 1);
    /// Tries to atomically decrement the internal counter by 1 if it is greater than ​0​; no blocking occurs regardless.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/counting_semaphore/try_acquire)
    bool try_acquire();
    /// Tries to atomically decrement the internal counter by 1 if it is greater than ​0​; otherwise blocks until it is greater than ​0​ and can successfully decrement the internal counter, or the rel_time duration has been exceeded.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/counting_semaphore/try_acquire_for)
    bool try_acquire_for(const std::chrono::duration<Rep, Period>& rel_time);
    /// Tries to atomically decrement the internal counter by 1 if it is greater than ​0​; otherwise blocks until it is greater than ​0​ and can successfully decrement the internal counter, or the abs_time time point has been passed.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/counting_semaphore/try_acquire_until)
    bool try_acquire_until(const std::chrono::time_point<Clock, Duration>& abs_time);
  };
}
