/// Include `<mutex>` to use `ONCE_FLAG_INIT`.
#define ONCE_FLAG_INIT
/// Qualify names in `std` after including `<mutex>`.
namespace std {
  /// 1,3,5) The empty class tag types std::defer_lock_t, std::try_to_lock_t and std::adopt_lock_t can be used in the constructor's parameter list for std::unique_lock and std::shared_lock to specify locking strategy.
  /// [cppreference](https://en.cppreference.com/w/cpp/thread/lock_tag_t)
  class adopt_lock;
  /// 1,3,5) The empty class tag types std::defer_lock_t, std::try_to_lock_t and std::adopt_lock_t can be used in the constructor's parameter list for std::unique_lock and std::shared_lock to specify locking strategy.
  /// [cppreference](https://en.cppreference.com/w/cpp/thread/lock_tag_t)
  class adopt_lock_t {
  };
  /// Executes the Callable object f exactly once, even if called concurrently from several threads.
  /// [cppreference](https://en.cppreference.com/w/cpp/thread/call_once)
  void call_once(std::once_flag& flag, Callable&& f, Args&&... args);
  /// 1,3,5) The empty class tag types std::defer_lock_t, std::try_to_lock_t and std::adopt_lock_t can be used in the constructor's parameter list for std::unique_lock and std::shared_lock to specify locking strategy.
  /// [cppreference](https://en.cppreference.com/w/cpp/thread/lock_tag_t)
  class defer_lock;
  /// 1,3,5) The empty class tag types std::defer_lock_t, std::try_to_lock_t and std::adopt_lock_t can be used in the constructor's parameter list for std::unique_lock and std::shared_lock to specify locking strategy.
  /// [cppreference](https://en.cppreference.com/w/cpp/thread/lock_tag_t)
  class defer_lock_t {
  };
  /// Locks the given Lockable objects lock1, lock2, ..., lockn using a deadlock avoidance algorithm to avoid deadlock.
  /// [cppreference](https://en.cppreference.com/w/cpp/thread/lock)
  void lock(Lockable1& lock1, Lockable2& lock2, LockableN&... lockn);
  /// The class lock_guard is a mutex wrapper that provides a convenient RAII-style mechanism for owning a mutex for the duration of a scoped block.
  /// [cppreference](https://en.cppreference.com/w/cpp/thread/lock_guard)
  class lock_guard {
  };
  /// The mutex class is a synchronization primitive that can be used to protect shared data from being simultaneously accessed by multiple threads.
  /// [cppreference](https://en.cppreference.com/w/cpp/thread/mutex)
  class mutex {
    /// Locks the mutex. If another thread has already locked the mutex, a call to lock will block execution until the lock is acquired.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/mutex/lock)
    void lock();
    /// Returns the underlying implementation-defined native handle object.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/mutex/native_handle)
    native_handle_type native_handle();
    /// Tries to lock the mutex. Returns immediately. On successful lock acquisition returns true, otherwise returns false.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/mutex/try_lock)
    bool try_lock();
    /// Unlocks the mutex.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/mutex/unlock)
    void unlock();
  };
  /// The class std::once_flag is a helper structure for std::call_once.
  /// [cppreference](https://en.cppreference.com/w/cpp/thread/once_flag)
  class once_flag {
  };
  /// The recursive_mutex class is a synchronization primitive that can be used to protect shared data from being simultaneously accessed by multiple threads.
  /// [cppreference](https://en.cppreference.com/w/cpp/thread/recursive_mutex)
  class recursive_mutex {
    /// Locks the mutex. If another thread has already locked the mutex, a call to lock will block execution until the lock is acquired.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/recursive_mutex/lock)
    void lock();
    /// Returns the underlying implementation-defined native handle object.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/recursive_mutex/native_handle)
    native_handle_type native_handle();
    /// Tries to lock the mutex. Returns immediately. On successful lock acquisition returns true, otherwise returns false.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/recursive_mutex/try_lock)
    bool try_lock();
    /// Unlocks the mutex if its level of ownership is 1 (there was exactly one more call to lock() than there were calls to unlock() made by this thread), reduces the level of ownership by 1 otherwise.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/recursive_mutex/unlock)
    void unlock();
  };
  /// The recursive_timed_mutex class is a synchronization primitive that can be used to protect shared data from being simultaneously accessed by multiple threads.
  /// [cppreference](https://en.cppreference.com/w/cpp/thread/recursive_timed_mutex)
  class recursive_timed_mutex {
    /// Locks the mutex. If another thread has already locked the mutex, a call to lock will block execution until the lock is acquired.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/recursive_timed_mutex/lock)
    void lock();
    /// Returns the underlying implementation-defined native handle object.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/recursive_timed_mutex/native_handle)
    native_handle_type native_handle();
    /// Tries to lock the mutex. Returns immediately. On successful lock acquisition returns true, otherwise returns false.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/recursive_timed_mutex/try_lock)
    bool try_lock();
    /// Tries to lock the mutex. Blocks until the specified duration timeout_duration has elapsed (timeout) or the lock is acquired (owns the mutex), whichever comes first. On successful lock acquisition returns true, otherwise returns false.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/recursive_timed_mutex/try_lock_for)
    bool try_lock_for(const std::chrono::duration<Rep, Period>& timeout_duration);
    /// Tries to lock the mutex. Blocks until specified timeout_time has been reached (timeout) or the lock is acquired (owns the mutex), whichever comes first. On successful lock acquisition returns true, otherwise returns false.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/recursive_timed_mutex/try_lock_until)
    bool try_lock_until(const std::chrono::time_point<Clock, Duration>& timeout_time);
    /// Unlocks the mutex if its level of ownership is 1 (there was exactly one more call to lock() than there were calls to unlock() made by this thread), reduces the level of ownership by 1 otherwise.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/recursive_timed_mutex/unlock)
    void unlock();
  };
  /// The class scoped_lock is a mutex wrapper that provides a convenient RAII-style mechanism for owning zero or more mutexes for the duration of a scoped block.
  /// [cppreference](https://en.cppreference.com/w/cpp/thread/scoped_lock)
  class scoped_lock {
  };
  /// The timed_mutex class is a synchronization primitive that can be used to protect shared data from being simultaneously accessed by multiple threads.
  /// [cppreference](https://en.cppreference.com/w/cpp/thread/timed_mutex)
  class timed_mutex {
    /// Locks the mutex. If another thread has already locked the mutex, a call to lock will block execution until the lock is acquired.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/timed_mutex/lock)
    void lock();
    /// Returns the underlying implementation-defined native handle object.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/timed_mutex/native_handle)
    native_handle_type native_handle();
    /// Tries to lock the mutex. Returns immediately. On successful lock acquisition returns true, otherwise returns false.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/timed_mutex/try_lock)
    bool try_lock();
    /// Tries to lock the mutex. Blocks until the specified duration timeout_duration has elapsed (timeout) or the lock is acquired (owns the mutex), whichever comes first. On successful lock acquisition returns true, otherwise returns false.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/timed_mutex/try_lock_for)
    bool try_lock_for(const std::chrono::duration<Rep, Period>& timeout_duration);
    /// Tries to lock the mutex. Blocks until specified timeout_time has been reached (timeout) or the lock is acquired (owns the mutex), whichever comes first. On successful lock acquisition returns true, otherwise returns false.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/timed_mutex/try_lock_until)
    bool try_lock_until(const std::chrono::time_point<Clock, Duration>& timeout_time);
    /// Unlocks the mutex.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/timed_mutex/unlock)
    void unlock();
  };
  /// Tries to lock each of the given Lockable objects lock1, lock2, ..., lockn by calling try_lock in order beginning with the first.
  /// [cppreference](https://en.cppreference.com/w/cpp/thread/try_lock)
  int try_lock(Lockable1& lock1, Lockable2& lock2, LockableN&... lockn);
  /// 1,3,5) The empty class tag types std::defer_lock_t, std::try_to_lock_t and std::adopt_lock_t can be used in the constructor's parameter list for std::unique_lock and std::shared_lock to specify locking strategy.
  /// [cppreference](https://en.cppreference.com/w/cpp/thread/lock_tag_t)
  class try_to_lock;
  /// 1,3,5) The empty class tag types std::defer_lock_t, std::try_to_lock_t and std::adopt_lock_t can be used in the constructor's parameter list for std::unique_lock and std::shared_lock to specify locking strategy.
  /// [cppreference](https://en.cppreference.com/w/cpp/thread/lock_tag_t)
  class try_to_lock_t {
  };
  /// The class unique_lock is a general-purpose mutex ownership wrapper allowing deferred locking, time-constrained attempts at locking, recursive locking, transfer of lock ownership, and use with condition variables.
  /// [cppreference](https://en.cppreference.com/w/cpp/thread/unique_lock)
  class unique_lock {
    /// Locks (i.e., takes ownership of) the associated mutex. Effectively calls mutex()->lock().
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/unique_lock/lock)
    void lock();
    /// Returns a pointer to the associated mutex, or a null pointer if there is no associated mutex.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/unique_lock/mutex)
    mutex_type* mutex();
    /// Checks whether *this owns a locked mutex or not.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/unique_lock/owns_lock)
    bool owns_lock();
    /// Breaks the association of the associated mutex, if any, and *this.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/unique_lock/release)
    mutex_type* release();
    /// Exchanges the internal states of the lock objects.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/unique_lock/swap)
    void swap(unique_lock& other);
    /// Tries to lock (i.e., takes ownership of) the associated mutex without blocking. Effectively calls mutex()->try_lock().
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/unique_lock/try_lock)
    bool try_lock();
    /// Tries to lock (i.e., takes ownership of) the associated mutex. Blocks until specified timeout_duration has elapsed or the lock is acquired, whichever comes first. On successful lock acquisition returns true, otherwise returns false. Effectively calls mutex()->try_lock_for(timeout_duration).
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/unique_lock/try_lock_for)
    bool try_lock_for(const std::chrono::duration<Rep, Period>& timeout_duration);
    /// Tries to lock (i.e., takes ownership of) the associated mutex. Blocks until specified timeout_time has been reached or the lock is acquired, whichever comes first. On successful lock acquisition returns true, otherwise returns false. May block for longer than timeout_time until has been reached.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/unique_lock/try_lock_until)
    bool try_lock_until(const std::chrono::time_point<Clock, Duration>& timeout_time);
    /// Unlocks (i.e., releases ownership of) the associated mutex.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/unique_lock/unlock)
    void unlock();
  };
}
