/// Qualify names in `std` after including `<shared_mutex>`.
namespace std {
  /// The class shared_lock is a general-purpose shared mutex ownership wrapper allowing deferred locking, timed locking and transfer of lock ownership. Locking a shared_lock locks the associated shared mutex in shared mode (to lock it in exclusive mode, std::unique_lock can be used).
  /// [cppreference](https://en.cppreference.com/w/cpp/thread/shared_lock)
  class shared_lock {
    /// Locks the associated mutex in shared mode. Effectively calls mutex()->lock_shared().
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/shared_lock/lock)
    void lock();
    /// Returns a pointer to the associated mutex, or a null pointer if there is no associated mutex.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/shared_lock/mutex)
    mutex_type* mutex();
    /// Checks whether *this owns a locked mutex or not.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/shared_lock/owns_lock)
    bool owns_lock();
    /// Breaks the association of the associated mutex, if any, and *this.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/shared_lock/release)
    mutex_type* release();
    /// Exchanges the internal states of the lock objects.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/shared_lock/swap)
    void swap(shared_lock<Mutex>& other);
    /// Tries to lock the associated mutex in shared mode without blocking. Effectively calls mutex()->try_lock_shared().
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/shared_lock/try_lock)
    bool try_lock();
    /// Tries to lock the associated mutex in shared mode. Blocks until specified timeout_duration has elapsed or the lock is acquired, whichever comes first. On successful lock acquisition returns true, otherwise returns false. Effectively calls mutex()->try_lock_shared_for(timeout_duration).
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/shared_lock/try_lock_for)
    bool try_lock_for(const std::chrono::duration<Rep,Period>& timeout_duration);
    /// Tries to lock the associated mutex in shared mode. Blocks until specified timeout_time has been reached or the lock is acquired, whichever comes first. On successful lock acquisition returns true, otherwise returns false. May block for longer than until timeout_time has been reached.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/shared_lock/try_lock_until)
    bool try_lock_until(const std::chrono::time_point<Clock,Duration>& timeout_time);
    /// Unlocks the associated mutex from shared mode. Effectively calls mutex()->unlock_shared().
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/shared_lock/unlock)
    void unlock();
  };
  /// The shared_mutex class is a synchronization primitive that can be used to protect shared data from being simultaneously accessed by multiple threads. In contrast to other mutex types which facilitate exclusive access, a shared_mutex has two levels of access:
  /// [cppreference](https://en.cppreference.com/w/cpp/thread/shared_mutex)
  class shared_mutex {
    /// Acquires an exclusive ownership of the shared_mutex. If another thread is holding an exclusive lock or a shared lock on the same shared_mutex the a call to lock will block execution until all such locks are released. While shared_mutex is locked in an exclusive mode, no other lock of any kind can also be held.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/shared_mutex/lock)
    void lock();
    /// Acquires shared ownership of the mutex. If another thread is holding the mutex in exclusive ownership, a call to lock_shared will block execution until shared ownership can be acquired.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/shared_mutex/lock_shared)
    void lock_shared();
    /// Returns the underlying implementation-defined native handle object.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/shared_mutex/native_handle)
    native_handle_type native_handle();
    /// Tries to lock the mutex. Returns immediately. On successful lock acquisition returns true, otherwise returns false.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/shared_mutex/try_lock)
    bool try_lock();
    /// Tries to lock the mutex in shared mode. Returns immediately. On successful lock acquisition returns true, otherwise returns false.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/shared_mutex/try_lock_shared)
    bool try_lock_shared();
    /// Unlocks the mutex.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/shared_mutex/unlock)
    void unlock();
    /// Releases the mutex from shared ownership by the calling thread.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/shared_mutex/unlock_shared)
    void unlock_shared();
  };
  /// The shared_timed_mutex class is a synchronization primitive that can be used to protect shared data from being simultaneously accessed by multiple threads. In contrast to other mutex types which facilitate exclusive access, a shared_timed_mutex has two levels of access:
  /// [cppreference](https://en.cppreference.com/w/cpp/thread/shared_timed_mutex)
  class shared_timed_mutex {
    /// Locks the mutex. If another thread has already locked the mutex, a call to lock will block execution until the lock is acquired.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/shared_timed_mutex/lock)
    void lock();
    /// Acquires shared ownership of the mutex. If another thread is holding the mutex in exclusive ownership, a call to lock_shared will block execution until shared ownership can be acquired.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/shared_timed_mutex/lock_shared)
    void lock_shared();
    /// Tries to lock the mutex. Returns immediately. On successful lock acquisition returns true, otherwise returns false.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/shared_timed_mutex/try_lock)
    bool try_lock();
    /// Tries to lock the mutex. Blocks until the specified duration timeout_duration has elapsed (timeout) or the lock is acquired (owns the mutex), whichever comes first. On successful lock acquisition returns true, otherwise returns false.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/shared_timed_mutex/try_lock_for)
    bool try_lock_for(const std::chrono::duration<Rep, Period>& timeout_duration);
    /// Tries to lock the mutex in shared mode. Returns immediately. On successful lock acquisition returns true, otherwise returns false.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/shared_timed_mutex/try_lock_shared)
    bool try_lock_shared();
    /// Tries to lock the mutex in shared mode. Blocks until specified timeout_duration has elapsed or the shared lock is acquired, whichever comes first. On successful lock acquisition returns true, otherwise returns false.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/shared_timed_mutex/try_lock_shared_for)
    bool try_lock_shared_for(const std::chrono::duration<Rep,Period>& timeout_duration);
    /// Tries to lock the mutex in shared mode. Blocks until specified timeout_time has been reached or the lock is acquired, whichever comes first. On successful lock acquisition returns true, otherwise returns false.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/shared_timed_mutex/try_lock_shared_until)
    bool try_lock_shared_until(const std::chrono::time_point<Clock,Duration>& timeout_time);
    /// Tries to lock the mutex. Blocks until specified timeout_time has been reached (timeout) or the lock is acquired (owns the mutex), whichever comes first. On successful lock acquisition returns true, otherwise returns false.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/shared_timed_mutex/try_lock_until)
    bool try_lock_until(const std::chrono::time_point<Clock, Duration>& timeout_time);
    /// Unlocks the mutex.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/shared_timed_mutex/unlock)
    void unlock();
    /// Releases the mutex from shared ownership by the calling thread.
    /// [cppreference](https://en.cppreference.com/w/cpp/thread/shared_timed_mutex/unlock_shared)
    void unlock_shared();
  };
}
