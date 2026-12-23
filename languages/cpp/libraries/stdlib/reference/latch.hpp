/// Qualify names in `std` after including `<latch>`.
namespace std {
  /// The latch class is a downward counter of type std::ptrdiff_t which can be used to synchronize threads. The value of the counter is initialized on creation. Threads may block on the latch until the counter is decremented to zero. There is no possibility to increase or reset the counter, which makes the latch a single-use barrier.
  /// [cppreference](https://en.cppreference.com/w/cpp/thread/latch)
  class latch {
    /// Atomically decrements the internal counter by n and (if necessary) blocks the calling thread until the counter reaches zero. Equivalent to count_down(n); wait();.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/latch/arrive_and_wait)
    void arrive_and_wait(std::ptrdiff_t n = 1);
    /// Atomically decrements the internal counter by n without blocking the caller.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/latch/count_down)
    void count_down(std::ptrdiff_t n = 1);
    /// Returns true only if the internal counter has reached zero. This function may spuriously return false with very low probability even if the internal counter has reached zero.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/latch/try_wait)
    bool try_wait();
    /// Blocks the calling thread until the internal counter reaches ​0​. If it is zero already, returns immediately.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/latch/wait)
    void wait();
  };
}
