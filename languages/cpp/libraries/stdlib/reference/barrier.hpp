/// Qualify names in `std` after including `<barrier>`.
namespace std {
  /// The class template std::barrier provides a thread-coordination mechanism that blocks a group of threads of known size until all threads in that group have reached the barrier. 
  /// [cppreference](https://en.cppreference.com/w/cpp/thread/barrier)
  class barrier {
    /// Constructs an arrival_token object associated with the phase synchronization point for the current phase. Then, decrements the expected count by n.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/barrier/arrive)
    arrival_token arrive(std::ptrdiff_t n = 1);
    /// Decrements the initial expected count for all subsequent phases by one, and then decrements the expected count for the current phase by one.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/barrier/arrive_and_drop)
    void arrive_and_drop();
    /// Atomically decrements the expected count by 1, then blocks at the synchronization point for the current phase until the phase completion step of the current phase is run. Equivalent to wait(arrive());.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/barrier/arrive_and_wait)
    void arrive_and_wait();
    /// If arrival is associated with the phase synchronization point for the current phase of *this, blocks at the synchronization point associated with arrival until the phase completion step of the synchronization point's phase is run.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/barrier/wait)
    void wait(arrival_token&& arrival);
  };
}
