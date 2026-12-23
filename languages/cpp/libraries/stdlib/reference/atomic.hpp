/// Include `<atomic>` to use `ATOMIC_BOOL_LOCK_FREE`.
#define ATOMIC_BOOL_LOCK_FREE
/// Include `<atomic>` to use `ATOMIC_CHAR16_T_LOCK_FREE`.
#define ATOMIC_CHAR16_T_LOCK_FREE
/// Include `<atomic>` to use `ATOMIC_CHAR32_T_LOCK_FREE`.
#define ATOMIC_CHAR32_T_LOCK_FREE
/// Include `<atomic>` to use `ATOMIC_CHAR8_T_LOCK_FREE`.
#define ATOMIC_CHAR8_T_LOCK_FREE
/// Include `<atomic>` to use `ATOMIC_CHAR_LOCK_FREE`.
#define ATOMIC_CHAR_LOCK_FREE
/// Defines the initializer which can be used to initialize std::atomic_flag to clear (false) state in the form std::atomic_flag v = ATOMIC_FLAG_INIT;. It is unspecified if it can be used with other initialization contexts.
/// [cppreference](https://en.cppreference.com/w/cpp/atomic/ATOMIC_FLAG_INIT)
#define ATOMIC_FLAG_INIT
/// Include `<atomic>` to use `ATOMIC_INT_LOCK_FREE`.
#define ATOMIC_INT_LOCK_FREE
/// Include `<atomic>` to use `ATOMIC_LLONG_LOCK_FREE`.
#define ATOMIC_LLONG_LOCK_FREE
/// Include `<atomic>` to use `ATOMIC_LONG_LOCK_FREE`.
#define ATOMIC_LONG_LOCK_FREE
/// Include `<atomic>` to use `ATOMIC_POINTER_LOCK_FREE`.
#define ATOMIC_POINTER_LOCK_FREE
/// Include `<atomic>` to use `ATOMIC_SHORT_LOCK_FREE`.
#define ATOMIC_SHORT_LOCK_FREE
/// Expands to an expression which can be used to initialize an std::atomic object that can be initialized from value. If the atomic object has static storage duration, this initialization is constant initialization.
/// [cppreference](https://en.cppreference.com/w/cpp/atomic/ATOMIC_VAR_INIT)
#define ATOMIC_VAR_INIT(value);
/// Include `<atomic>` to use `ATOMIC_WCHAR_T_LOCK_FREE`.
#define ATOMIC_WCHAR_T_LOCK_FREE
/// Qualify names in `std` after including `<atomic>`.
namespace std {
  /// Atomically compares the object representation(until C++20)value representation(since C++20) of the object pointed to by obj with that of the object pointed to by expected, and if those are bitwise-equal, replaces the former with desired (performs read-modify-write operation). 
  /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_compare_exchange)
  bool atomic_compare_exchange_strong(std::atomic<T>* obj, typename std::atomic<T>::value_type* expected, typename std::atomic<T>::value_type desired);
  /// Atomically compares the object representation(until C++20)value representation(since C++20) of the object pointed to by obj with that of the object pointed to by expected, and if those are bitwise-equal, replaces the former with desired (performs read-modify-write operation). 
  /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_compare_exchange)
  bool atomic_compare_exchange_strong(volatile std::atomic<T>* obj, typename std::atomic<T>::value_type* expected, typename std::atomic<T>::value_type desired);
  /// Atomically compares the object representation(until C++20)value representation(since C++20) of the object pointed to by obj with that of the object pointed to by expected, and if those are bitwise-equal, replaces the former with desired (performs read-modify-write operation). 
  /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_compare_exchange)
  bool atomic_compare_exchange_strong_explicit(std::atomic<T>* obj, typename std::atomic<T>::value_type* expected, typename std::atomic<T>::value_type desired, std::memory_order success, std::memory_order failure);
  /// Atomically compares the object representation(until C++20)value representation(since C++20) of the object pointed to by obj with that of the object pointed to by expected, and if those are bitwise-equal, replaces the former with desired (performs read-modify-write operation). 
  /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_compare_exchange)
  bool atomic_compare_exchange_strong_explicit(volatile std::atomic<T>* obj, typename std::atomic<T>::value_type* expected, typename std::atomic<T>::value_type desired, std::memory_order success, std::memory_order failure);
  /// Atomically compares the object representation(until C++20)value representation(since C++20) of the object pointed to by obj with that of the object pointed to by expected, and if those are bitwise-equal, replaces the former with desired (performs read-modify-write operation). 
  /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_compare_exchange)
  bool atomic_compare_exchange_weak(std::atomic<T>* obj, typename std::atomic<T>::value_type* expected, typename std::atomic<T>::value_type desired);
  /// Atomically compares the object representation(until C++20)value representation(since C++20) of the object pointed to by obj with that of the object pointed to by expected, and if those are bitwise-equal, replaces the former with desired (performs read-modify-write operation). 
  /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_compare_exchange)
  bool atomic_compare_exchange_weak(volatile std::atomic<T>* obj, typename std::atomic<T>::value_type* expected, typename std::atomic<T>::value_type desired);
  /// Atomically compares the object representation(until C++20)value representation(since C++20) of the object pointed to by obj with that of the object pointed to by expected, and if those are bitwise-equal, replaces the former with desired (performs read-modify-write operation). 
  /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_compare_exchange)
  bool atomic_compare_exchange_weak_explicit(std::atomic<T>* obj, typename std::atomic<T>::value_type* expected, typename std::atomic<T>::value_type desired, std::memory_order success, std::memory_order failure);
  /// Atomically compares the object representation(until C++20)value representation(since C++20) of the object pointed to by obj with that of the object pointed to by expected, and if those are bitwise-equal, replaces the former with desired (performs read-modify-write operation). 
  /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_compare_exchange)
  bool atomic_compare_exchange_weak_explicit(volatile std::atomic<T>* obj, typename std::atomic<T>::value_type* expected, typename std::atomic<T>::value_type desired, std::memory_order success, std::memory_order failure);
  /// 1,2) Atomically replaces the value pointed to by obj with the value of desired and returns the value obj held previously, as if by obj->exchange(desired).
  /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_exchange)
  T atomic_exchange(std::atomic<T>* obj, typename std::atomic<T>::value_type desired);
  /// 1,2) Atomically replaces the value pointed to by obj with the value of desired and returns the value obj held previously, as if by obj->exchange(desired).
  /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_exchange)
  T atomic_exchange(volatile std::atomic<T>* obj, typename std::atomic<T>::value_type desired);
  /// 1,2) Atomically replaces the value pointed to by obj with the value of desired and returns the value obj held previously, as if by obj->exchange(desired).
  /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_exchange)
  T atomic_exchange_explicit(std::atomic<T>* obj, typename std::atomic<T>::value_type desired, std::memory_order order);
  /// 1,2) Atomically replaces the value pointed to by obj with the value of desired and returns the value obj held previously, as if by obj->exchange(desired).
  /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_exchange)
  T atomic_exchange_explicit(volatile std::atomic<T>* obj, typename std::atomic<T>::value_type desired, std::memory_order order);
  /// Performs atomic addition. Atomically adds arg to the value pointed to by obj and returns the value obj held previously. The operation is performed as if the following was executed:
  /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_fetch_add)
  T atomic_fetch_add(std::atomic<T>* obj, typename std::atomic<T>::difference_type arg);
  /// Performs atomic addition. Atomically adds arg to the value pointed to by obj and returns the value obj held previously. The operation is performed as if the following was executed:
  /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_fetch_add)
  T atomic_fetch_add(volatile std::atomic<T>* obj, typename std::atomic<T>::difference_type arg);
  /// Performs atomic addition. Atomically adds arg to the value pointed to by obj and returns the value obj held previously. The operation is performed as if the following was executed:
  /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_fetch_add)
  T atomic_fetch_add_explicit(std::atomic<T>* obj, typename std::atomic<T>::difference_type arg, std::memory_order order);
  /// Performs atomic addition. Atomically adds arg to the value pointed to by obj and returns the value obj held previously. The operation is performed as if the following was executed:
  /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_fetch_add)
  T atomic_fetch_add_explicit(volatile std::atomic<T>* obj, typename std::atomic<T>::difference_type arg, std::memory_order order);
  /// Atomically replaces the value pointed by obj with the result of bitwise AND between the old value of obj and arg. Returns the value obj held previously.
  /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_fetch_and)
  T atomic_fetch_and(std::atomic<T>* obj, typename std::atomic<T>::value_type arg);
  /// Atomically replaces the value pointed by obj with the result of bitwise AND between the old value of obj and arg. Returns the value obj held previously.
  /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_fetch_and)
  T atomic_fetch_and(volatile std::atomic<T>* obj, typename std::atomic<T>::value_type arg);
  /// Atomically replaces the value pointed by obj with the result of bitwise AND between the old value of obj and arg. Returns the value obj held previously.
  /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_fetch_and)
  T atomic_fetch_and_explicit(std::atomic<T>* obj, typename std::atomic<T>::value_type arg, std::memory_order order);
  /// Atomically replaces the value pointed by obj with the result of bitwise AND between the old value of obj and arg. Returns the value obj held previously.
  /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_fetch_and)
  T atomic_fetch_and_explicit(volatile std::atomic<T>* obj, typename std::atomic<T>::value_type arg, std::memory_order order);
  /// Atomically replaces the value pointed by obj with the result of std::max between the old value of obj and arg. Returns the value obj held previously. The operation is performed as if the following was executed:
  /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_fetch_max)
  T atomic_fetch_max(std::atomic<T>* obj, typename std::atomic<T>::value_type arg);
  /// Atomically replaces the value pointed by obj with the result of std::max between the old value of obj and arg. Returns the value obj held previously. The operation is performed as if the following was executed:
  /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_fetch_max)
  T atomic_fetch_max(volatile std::atomic<T>* obj, typename std::atomic<T>::value_type arg);
  /// Atomically replaces the value pointed by obj with the result of std::max between the old value of obj and arg. Returns the value obj held previously. The operation is performed as if the following was executed:
  /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_fetch_max)
  T atomic_fetch_max_explicit(std::atomic<T>* obj, typename std::atomic<T>::value_type arg, std::memory_order order);
  /// Atomically replaces the value pointed by obj with the result of std::max between the old value of obj and arg. Returns the value obj held previously. The operation is performed as if the following was executed:
  /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_fetch_max)
  T atomic_fetch_max_explicit(volatile std::atomic<T>* obj, typename std::atomic<T>::value_type arg, std::memory_order order);
  /// Atomically replaces the value pointed by obj with the result of std::min between the old value of obj and arg. Returns the value obj held previously. The operation is performed as if the following was executed:
  /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_fetch_min)
  T atomic_fetch_min(std::atomic<T>* obj, typename std::atomic<T>::value_type arg);
  /// Atomically replaces the value pointed by obj with the result of std::min between the old value of obj and arg. Returns the value obj held previously. The operation is performed as if the following was executed:
  /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_fetch_min)
  T atomic_fetch_min(volatile std::atomic<T>* obj, typename std::atomic<T>::value_type arg);
  /// Atomically replaces the value pointed by obj with the result of std::min between the old value of obj and arg. Returns the value obj held previously. The operation is performed as if the following was executed:
  /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_fetch_min)
  T atomic_fetch_min_explicit(std::atomic<T>* obj, typename std::atomic<T>::value_type arg, std::memory_order order);
  /// Atomically replaces the value pointed by obj with the result of std::min between the old value of obj and arg. Returns the value obj held previously. The operation is performed as if the following was executed:
  /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_fetch_min)
  T atomic_fetch_min_explicit(volatile std::atomic<T>* obj, typename std::atomic<T>::value_type arg, std::memory_order order);
  /// Atomically replaces the value pointed by obj with the result of bitwise OR between the old value of obj and arg. Returns the value obj held previously.
  /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_fetch_or)
  T atomic_fetch_or(std::atomic<T>* obj, typename std::atomic<T>::value_type arg);
  /// Atomically replaces the value pointed by obj with the result of bitwise OR between the old value of obj and arg. Returns the value obj held previously.
  /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_fetch_or)
  T atomic_fetch_or(volatile std::atomic<T>* obj, typename std::atomic<T>::value_type arg);
  /// Atomically replaces the value pointed by obj with the result of bitwise OR between the old value of obj and arg. Returns the value obj held previously.
  /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_fetch_or)
  T atomic_fetch_or_explicit(std::atomic<T>* obj, typename std::atomic<T>::value_type arg, std::memory_order order);
  /// Atomically replaces the value pointed by obj with the result of bitwise OR between the old value of obj and arg. Returns the value obj held previously.
  /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_fetch_or)
  T atomic_fetch_or_explicit(volatile std::atomic<T>* obj, typename std::atomic<T>::value_type arg, std::memory_order order);
  /// Performs atomic subtraction. Atomically subtracts arg from the value pointed to by obj and returns the value obj held previously. The operation is performed as if the following was executed:
  /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_fetch_sub)
  T atomic_fetch_sub(std::atomic<T>* obj, typename std::atomic<T>::difference_type arg);
  /// Performs atomic subtraction. Atomically subtracts arg from the value pointed to by obj and returns the value obj held previously. The operation is performed as if the following was executed:
  /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_fetch_sub)
  T atomic_fetch_sub(volatile std::atomic<T>* obj, typename std::atomic<T>::difference_type arg);
  /// Performs atomic subtraction. Atomically subtracts arg from the value pointed to by obj and returns the value obj held previously. The operation is performed as if the following was executed:
  /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_fetch_sub)
  T atomic_fetch_sub_explicit(std::atomic<T>* obj, typename std::atomic<T>::difference_type arg, std::memory_order order);
  /// Performs atomic subtraction. Atomically subtracts arg from the value pointed to by obj and returns the value obj held previously. The operation is performed as if the following was executed:
  /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_fetch_sub)
  T atomic_fetch_sub_explicit(volatile std::atomic<T>* obj, typename std::atomic<T>::difference_type arg, std::memory_order order);
  /// Atomically replaces the value pointed by obj with the result of bitwise XOR between the old value of obj and arg. Returns the value obj held previously.
  /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_fetch_xor)
  T atomic_fetch_xor(std::atomic<T>* obj, typename std::atomic<T>::value_type arg);
  /// Atomically replaces the value pointed by obj with the result of bitwise XOR between the old value of obj and arg. Returns the value obj held previously.
  /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_fetch_xor)
  T atomic_fetch_xor(volatile std::atomic<T>* obj, typename std::atomic<T>::value_type arg);
  /// Atomically replaces the value pointed by obj with the result of bitwise XOR between the old value of obj and arg. Returns the value obj held previously.
  /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_fetch_xor)
  T atomic_fetch_xor_explicit(std::atomic<T>* obj, typename std::atomic<T>::value_type arg, std::memory_order order);
  /// Atomically replaces the value pointed by obj with the result of bitwise XOR between the old value of obj and arg. Returns the value obj held previously.
  /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_fetch_xor)
  T atomic_fetch_xor_explicit(volatile std::atomic<T>* obj, typename std::atomic<T>::value_type arg, std::memory_order order);
  /// std::atomic_flag is an atomic boolean type. Unlike all specializations of std::atomic, it is guaranteed to be lock-free. Unlike std::atomic<bool>, std::atomic_flag does not provide load or store operations.
  /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_flag)
  class atomic_flag {
    /// Atomically changes the state of a std::atomic_flag to clear (false).
    /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_flag/clear)
    void clear(std::memory_order order = std::memory_order_seq_cst);
    /// Performs atomic notifying operations.
    /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_flag/notify_all)
    void notify_all();
    /// Performs atomic notifying operations.
    /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_flag/notify_one)
    void notify_one();
    /// Atomically reads the value of the *this and returns the value.
    /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_flag/test)
    bool test(std::memory_order order = std::memory_order_seq_cst);
    /// Atomically changes the state of a std::atomic_flag to set (true) and returns the value it held before.
    /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_flag/test_and_set)
    bool test_and_set(std::memory_order order = std::memory_order_seq_cst);
    /// Performs atomic waiting operations. Behaves as if it repeatedly performs the following steps:
    /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_flag/wait)
    void wait(bool old, std::memory_order order = std::memory_order_seq_cst);
  };
  /// Atomically changes the state of the std::atomic_flag pointed to by obj to clear (false).
  /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_flag_clear)
  void atomic_flag_clear(volatile std::atomic_flag* obj);
  /// Atomically changes the state of the std::atomic_flag pointed to by obj to clear (false).
  /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_flag_clear)
  void atomic_flag_clear(std::atomic_flag* obj);
  /// Atomically changes the state of the std::atomic_flag pointed to by obj to clear (false).
  /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_flag_clear)
  void atomic_flag_clear_explicit(volatile std::atomic_flag* obj, std::memory_order order);
  /// Atomically changes the state of the std::atomic_flag pointed to by obj to clear (false).
  /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_flag_clear)
  void atomic_flag_clear_explicit(std::atomic_flag* obj, std::memory_order order);
  /// Performs atomic notifying operations.
  /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_flag_notify_all)
  void atomic_flag_notify_all(std::atomic_flag* object);
  /// Performs atomic notifying operations.
  /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_flag_notify_all)
  void atomic_flag_notify_all(volatile std::atomic_flag* object);
  /// Performs atomic notifying operations.
  /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_flag_notify_one)
  void atomic_flag_notify_one(std::atomic_flag* object);
  /// Performs atomic notifying operations.
  /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_flag_notify_one)
  void atomic_flag_notify_one(volatile std::atomic_flag* object);
  /// Atomically reads the value of the *object and returns the value.
  /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_flag_test)
  bool atomic_flag_test(const volatile std::atomic_flag* object);
  /// Atomically reads the value of the *object and returns the value.
  /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_flag_test)
  bool atomic_flag_test(const std::atomic_flag* object);
  /// Atomically changes the state of a std::atomic_flag pointed to by obj to set (true) and returns the value it held before.
  /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_flag_test_and_set)
  bool atomic_flag_test_and_set(volatile std::atomic_flag* obj);
  /// Atomically changes the state of a std::atomic_flag pointed to by obj to set (true) and returns the value it held before.
  /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_flag_test_and_set)
  bool atomic_flag_test_and_set(std::atomic_flag* obj);
  /// Atomically changes the state of a std::atomic_flag pointed to by obj to set (true) and returns the value it held before.
  /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_flag_test_and_set)
  bool atomic_flag_test_and_set_explicit(volatile std::atomic_flag* obj, std::memory_order order);
  /// Atomically changes the state of a std::atomic_flag pointed to by obj to set (true) and returns the value it held before.
  /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_flag_test_and_set)
  bool atomic_flag_test_and_set_explicit(std::atomic_flag* obj, std::memory_order order);
  /// Atomically reads the value of the *object and returns the value.
  /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_flag_test)
  bool atomic_flag_test_explicit(const volatile std::atomic_flag* object, std::memory_order order);
  /// Atomically reads the value of the *object and returns the value.
  /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_flag_test)
  bool atomic_flag_test_explicit(const std::atomic_flag* object, std::memory_order order);
  /// Performs atomic waiting operations.
  /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_flag_wait)
  void atomic_flag_wait(const atomic_flag* object, bool old);
  /// Performs atomic waiting operations.
  /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_flag_wait)
  void atomic_flag_wait(const volatile atomic_flag* object, bool old);
  /// Performs atomic waiting operations.
  /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_flag_wait)
  void atomic_flag_wait_explicit(const atomic_flag* object, bool old, std::memory_order order);
  /// Performs atomic waiting operations.
  /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_flag_wait)
  void atomic_flag_wait_explicit(const volatile atomic_flag* object, bool old, std::memory_order order);
  /// Initializes the default-constructed atomic object obj with the value desired. The function is not atomic: concurrent access from another thread, even through an atomic operation, is a data race.
  /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_init)
  void atomic_init(std::atomic<T>* obj, typename std::atomic<T>::value_type desired);
  /// Initializes the default-constructed atomic object obj with the value desired. The function is not atomic: concurrent access from another thread, even through an atomic operation, is a data race.
  /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_init)
  void atomic_init(volatile std::atomic<T>* obj, typename std::atomic<T>::value_type desired);
  /// 1,2) Determines if the atomic object pointed to by obj is implemented lock-free, as if by calling obj->is_lock_free(). In any given program execution, the result of the lock-free query is the same for all atomic objects of the same type.
  /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_is_lock_free)
  bool atomic_is_lock_free(const volatile std::atomic<T>* obj);
  /// 1,2) Determines if the atomic object pointed to by obj is implemented lock-free, as if by calling obj->is_lock_free(). In any given program execution, the result of the lock-free query is the same for all atomic objects of the same type.
  /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_is_lock_free)
  bool atomic_is_lock_free(const std::atomic<T>* obj);
  /// 1,2) Atomically obtains the value pointed to by obj as if by obj->load().
  /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_load)
  T atomic_load(const std::atomic<T>* obj);
  /// 1,2) Atomically obtains the value pointed to by obj as if by obj->load().
  /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_load)
  T atomic_load(const volatile std::atomic<T>* obj);
  /// 1,2) Atomically obtains the value pointed to by obj as if by obj->load().
  /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_load)
  T atomic_load_explicit(const std::atomic<T>* obj, std::memory_order order);
  /// 1,2) Atomically obtains the value pointed to by obj as if by obj->load().
  /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_load)
  T atomic_load_explicit(const volatile std::atomic<T>* obj, std::memory_order order);
  /// Performs atomic notifying operations.
  /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_notify_all)
  void atomic_notify_all(std::atomic<T>* object);
  /// Performs atomic notifying operations.
  /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_notify_all)
  void atomic_notify_all(volatile std::atomic<T>* object);
  /// Performs atomic notifying operations.
  /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_notify_one)
  void atomic_notify_one(std::atomic<T>* object);
  /// Performs atomic notifying operations.
  /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_notify_one)
  void atomic_notify_one(volatile std::atomic<T>* object);
  /// The std::atomic_ref class template applies atomic operations to the object it references.
  /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_ref)
  class atomic_ref {
    /// Atomically compares the value representation of the referenced object with that of expected, and if those are bitwise-equal, replaces the former with desired (performs a read-modify-write operation). Otherwise, loads the actual value stored in the referenced object into expected (performs a load operation).
    /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_ref/compare_exchange)
    bool compare_exchange_strong(value_type& expected, value_type desired, std::memory_order success, std::memory_order failure);
    /// Atomically compares the value representation of the referenced object with that of expected, and if those are bitwise-equal, replaces the former with desired (performs a read-modify-write operation). Otherwise, loads the actual value stored in the referenced object into expected (performs a load operation).
    /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_ref/compare_exchange)
    bool compare_exchange_strong(value_type& expected, value_type desired, std::memory_order order = std::memory_order_seq_cst);
    /// Atomically compares the value representation of the referenced object with that of expected, and if those are bitwise-equal, replaces the former with desired (performs a read-modify-write operation). Otherwise, loads the actual value stored in the referenced object into expected (performs a load operation).
    /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_ref/compare_exchange)
    bool compare_exchange_weak(value_type& expected, value_type desired, std::memory_order success, std::memory_order failure);
    /// Atomically compares the value representation of the referenced object with that of expected, and if those are bitwise-equal, replaces the former with desired (performs a read-modify-write operation). Otherwise, loads the actual value stored in the referenced object into expected (performs a load operation).
    /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_ref/compare_exchange)
    bool compare_exchange_weak(value_type& expected, value_type desired, std::memory_order order = std::memory_order_seq_cst);
    /// Atomically replaces the value of the referenced object with desired. The operation is a read-modify-write operation. Memory is affected according to the value of order.
    /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_ref/exchange)
    value_type exchange(value_type desired, std::memory_order order = std::memory_order_seq_cst);
    /// Atomically replaces the current value referenced by *ptr with the result of arithmetic addition of the value and arg. This operation is a read-modify-write operation. Memory is affected according to the value of order.
    /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_ref/fetch_add)
    value_type fetch_add(difference_type arg, std::memory_order order = std::memory_order_seq_cst);
    /// Atomically replaces the current value of the referenced object with the result of bitwise AND of the value and arg. This operation is a read-modify-write operation. Memory is affected according to the value of order.
    /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_ref/fetch_and)
    value_type fetch_and(value_type arg, std::memory_order order = std::memory_order_seq_cst);
    /// Atomically replaces the current value of the referenced object with the result of bitwise OR of the value and arg. This operation is a read-modify-write operation. Memory is affected according to the value of order.
    /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_ref/fetch_or)
    value_type fetch_or(value_type arg, std::memory_order order = std::memory_order_seq_cst);
    /// Atomically replaces the current value of the referenced object with the result of arithmetic subtraction of the value and arg. This operation is a read-modify-write operation. Memory is affected according to the value of order.
    /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_ref/fetch_sub)
    value_type fetch_sub(difference_type arg, std::memory_order order = std::memory_order_seq_cst);
    /// Atomically replaces the current value of the referenced object with the result of bitwise XOR of the value and arg. This operation is a read-modify-write operation. Memory is affected according to the value of order.
    /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_ref/fetch_xor)
    value_type fetch_xor(value_type arg, std::memory_order order = std::memory_order_seq_cst);
    /// Checks whether the atomic operations on this object are lock-free.
    /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_ref/is_lock_free)
    bool is_lock_free();
    /// Atomically loads and returns the current value of the referenced object. Memory is affected according to the value of order.
    /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_ref/load)
    value_type load(std::memory_order order = std::memory_order_seq_cst);
    /// Performs atomic notifying operations.
    /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_ref/notify_all)
    void notify_all();
    /// Performs atomic notifying operations.
    /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_ref/notify_one)
    void notify_one();
    /// Atomically replaces the current value of the referenced object with desired. Memory is affected according to the value of order.
    /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_ref/store)
    void store(value_type desired, std::memory_order order = std::memory_order_seq_cst);
    /// Performs atomic waiting operations. Behaves as if it repeatedly performs the following steps:
    /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_ref/wait)
    void wait(value_type old, std::memory_order order = std::memory_order_seq_cst);
  };
  /// Establishes memory synchronization ordering of non-atomic and relaxed atomic accesses, as instructed by order, between a thread and a signal handler executed on the same thread. 
  /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_signal_fence)
  extern "C" void atomic_signal_fence(std::memory_order order);
  /// 1,2) Atomically replaces the value pointed to by obj with the value of desired as if by obj->store(desired).
  /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_store)
  void atomic_store(std::atomic<T>* obj, typename std::atomic<T>::value_type desired);
  /// 1,2) Atomically replaces the value pointed to by obj with the value of desired as if by obj->store(desired).
  /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_store)
  void atomic_store(volatile std::atomic<T>* obj, typename std::atomic<T>::value_type desired);
  /// 1,2) Atomically replaces the value pointed to by obj with the value of desired as if by obj->store(desired).
  /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_store)
  void atomic_store_explicit(std::atomic<T>* obj, typename std::atomic<T>::value_type desired, std::memory_order order);
  /// 1,2) Atomically replaces the value pointed to by obj with the value of desired as if by obj->store(desired).
  /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_store)
  void atomic_store_explicit(volatile std::atomic<T>* obj, typename std::atomic<T>::value_type desired, std::memory_order order);
  /// Establishes memory synchronization ordering of non-atomic and relaxed atomic accesses, as instructed by order, without an associated atomic operation. Note however, that at least one atomic operation is required to set up the synchronization, as described below.
  /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_thread_fence)
  extern "C" void atomic_thread_fence(std::memory_order order);
  /// Performs atomic waiting operations. Behaves as if it repeatedly performs the following steps:
  /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_wait)
  void atomic_wait(const std::atomic<T>* object, typename std::atomic<T>::value_type old);
  /// Performs atomic waiting operations. Behaves as if it repeatedly performs the following steps:
  /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_wait)
  void atomic_wait(const volatile std::atomic<T>* object, typename std::atomic<T>::value_type old);
  /// Performs atomic waiting operations. Behaves as if it repeatedly performs the following steps:
  /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_wait)
  void atomic_wait_explicit(const std::atomic<T>* object, typename std::atomic<T>::value_type old, std::memory_order order);
  /// Performs atomic waiting operations. Behaves as if it repeatedly performs the following steps:
  /// [cppreference](https://en.cppreference.com/w/cpp/atomic/atomic_wait)
  void atomic_wait_explicit(const volatile std::atomic<T>* object, typename std::atomic<T>::value_type old, std::memory_order order);
  /// Informs the compiler that the dependency tree started by an std::memory_order_consume atomic load operation does not extend past the return value of std::kill_dependency; that is, the argument does not carry a dependency into the return value.
  /// [cppreference](https://en.cppreference.com/w/cpp/atomic/kill_dependency)
  T kill_dependency(T y);
  /// std::memory_order specifies how memory accesses, including regular, non-atomic memory accesses, are to be ordered around an atomic operation. 
  /// [cppreference](https://en.cppreference.com/w/cpp/atomic/memory_order)
  class memory_order;
  /// Include `<atomic>` to use `std::memory_order_acq_rel`.
  class memory_order_acq_rel;
  /// Include `<atomic>` to use `std::memory_order_acquire`.
  class memory_order_acquire;
  /// Include `<atomic>` to use `std::memory_order_consume`.
  class memory_order_consume;
  /// Include `<atomic>` to use `std::memory_order_relaxed`.
  class memory_order_relaxed;
  /// Include `<atomic>` to use `std::memory_order_release`.
  class memory_order_release;
  /// Include `<atomic>` to use `std::memory_order_seq_cst`.
  class memory_order_seq_cst;
}
