/// **C23** Test the revision after including `<stdatomic.h>`. C23 sets this
/// macro to `202311L`.
#define __STDC_VERSION_STDATOMIC_H__

/// **C11** Atomic counterpart of `bool` when the underlying type exists.
/// Initialize before sharing, for example `atomic_bool value = 0;`. Read it
/// with `atomic_load(&value)`.
typedef _Atomic(bool) atomic_bool;

/// **C11** Atomic counterpart of `char` when the underlying type exists.
/// Initialize before sharing, for example `atomic_char value = 0;`. Read it
/// with `atomic_load(&value)`.
typedef _Atomic(char) atomic_char;

/// **C11** Atomic counterpart of `char16_t` when the underlying type exists.
/// Initialize before sharing, for example `atomic_char16_t value = 0;`. Read it
/// with `atomic_load(&value)`.
typedef _Atomic(char16_t) atomic_char16_t;

/// **C11** Atomic counterpart of `char32_t` when the underlying type exists.
/// Initialize before sharing, for example `atomic_char32_t value = 0;`. Read it
/// with `atomic_load(&value)`.
typedef _Atomic(char32_t) atomic_char32_t;

/// **C23** Atomic counterpart of `char8_t` when the underlying type exists.
/// Initialize before sharing, for example `atomic_char8_t value = 0;`. Read it
/// with `atomic_load(&value)`.
typedef _Atomic(char8_t) atomic_char8_t;

/// **C11** Atomic counterpart of `int` when the underlying type exists.
/// Initialize before sharing, for example `atomic_int value = 0;`. Read it with
/// `atomic_load(&value)`.
typedef _Atomic(int) atomic_int;

/// **C11** Atomic counterpart of `int_fast16_t` when the underlying type
/// exists. Initialize before sharing, for example `atomic_int_fast16_t value =
/// 0;`. Read it with `atomic_load(&value)`.
typedef _Atomic(int_fast16_t) atomic_int_fast16_t;

/// **C11** Atomic counterpart of `int_fast32_t` when the underlying type
/// exists. Initialize before sharing, for example `atomic_int_fast32_t value =
/// 0;`. Read it with `atomic_load(&value)`.
typedef _Atomic(int_fast32_t) atomic_int_fast32_t;

/// **C11** Atomic counterpart of `int_fast64_t` when the underlying type
/// exists. Initialize before sharing, for example `atomic_int_fast64_t value =
/// 0;`. Read it with `atomic_load(&value)`.
typedef _Atomic(int_fast64_t) atomic_int_fast64_t;

/// **C11** Atomic counterpart of `int_fast8_t` when the underlying type exists.
/// Initialize before sharing, for example `atomic_int_fast8_t value = 0;`. Read
/// it with `atomic_load(&value)`.
typedef _Atomic(int_fast8_t) atomic_int_fast8_t;

/// **C11** Atomic counterpart of `int_least16_t` when the underlying type
/// exists. Initialize before sharing, for example `atomic_int_least16_t value =
/// 0;`. Read it with `atomic_load(&value)`.
typedef _Atomic(int_least16_t) atomic_int_least16_t;

/// **C11** Atomic counterpart of `int_least32_t` when the underlying type
/// exists. Initialize before sharing, for example `atomic_int_least32_t value =
/// 0;`. Read it with `atomic_load(&value)`.
typedef _Atomic(int_least32_t) atomic_int_least32_t;

/// **C11** Atomic counterpart of `int_least64_t` when the underlying type
/// exists. Initialize before sharing, for example `atomic_int_least64_t value =
/// 0;`. Read it with `atomic_load(&value)`.
typedef _Atomic(int_least64_t) atomic_int_least64_t;

/// **C11** Atomic counterpart of `int_least8_t` when the underlying type
/// exists. Initialize before sharing, for example `atomic_int_least8_t value =
/// 0;`. Read it with `atomic_load(&value)`.
typedef _Atomic(int_least8_t) atomic_int_least8_t;

/// **C11** Atomic counterpart of `intmax_t` when the underlying type exists.
/// Initialize before sharing, for example `atomic_intmax_t value = 0;`. Read it
/// with `atomic_load(&value)`.
typedef _Atomic(intmax_t) atomic_intmax_t;

/// **C11** Atomic counterpart of `intptr_t` when the underlying type exists.
/// Initialize before sharing, for example `atomic_intptr_t value = 0;`. Read it
/// with `atomic_load(&value)`.
typedef _Atomic(intptr_t) atomic_intptr_t;

/// **C11** Atomic counterpart of `long long` when the underlying type exists.
/// Initialize before sharing, for example `atomic_llong value = 0;`. Read it
/// with `atomic_load(&value)`.
typedef _Atomic(long long) atomic_llong;

/// **C11** Atomic counterpart of `long` when the underlying type exists.
/// Initialize before sharing, for example `atomic_long value = 0;`. Read it
/// with `atomic_load(&value)`.
typedef _Atomic(long) atomic_long;

/// **C11** Atomic counterpart of `ptrdiff_t` when the underlying type exists.
/// Initialize before sharing, for example `atomic_ptrdiff_t value = 0;`. Read
/// it with `atomic_load(&value)`.
typedef _Atomic(ptrdiff_t) atomic_ptrdiff_t;

/// **C11** Atomic counterpart of `signed char` when the underlying type exists.
/// Initialize before sharing, for example `atomic_schar value = 0;`. Read it
/// with `atomic_load(&value)`.
typedef _Atomic(signed char) atomic_schar;

/// **C11** Atomic counterpart of `short` when the underlying type exists.
/// Initialize before sharing, for example `atomic_short value = 0;`. Read it
/// with `atomic_load(&value)`.
typedef _Atomic(short) atomic_short;

/// **C11** Atomic counterpart of `size_t` when the underlying type exists.
/// Initialize before sharing, for example `atomic_size_t value = 0;`. Read it
/// with `atomic_load(&value)`.
typedef _Atomic(size_t) atomic_size_t;

/// **C11** Atomic counterpart of `unsigned char` when the underlying type
/// exists. Initialize before sharing, for example `atomic_uchar value = 0;`.
/// Read it with `atomic_load(&value)`.
typedef _Atomic(unsigned char) atomic_uchar;

/// **C11** Atomic counterpart of `unsigned int` when the underlying type
/// exists. Initialize before sharing, for example `atomic_uint value = 0;`.
/// Read it with `atomic_load(&value)`.
typedef _Atomic(unsigned int) atomic_uint;

/// **C11** Atomic counterpart of `uint_fast16_t` when the underlying type
/// exists. Initialize before sharing, for example `atomic_uint_fast16_t value =
/// 0;`. Read it with `atomic_load(&value)`.
typedef _Atomic(uint_fast16_t) atomic_uint_fast16_t;

/// **C11** Atomic counterpart of `uint_fast32_t` when the underlying type
/// exists. Initialize before sharing, for example `atomic_uint_fast32_t value =
/// 0;`. Read it with `atomic_load(&value)`.
typedef _Atomic(uint_fast32_t) atomic_uint_fast32_t;

/// **C11** Atomic counterpart of `uint_fast64_t` when the underlying type
/// exists. Initialize before sharing, for example `atomic_uint_fast64_t value =
/// 0;`. Read it with `atomic_load(&value)`.
typedef _Atomic(uint_fast64_t) atomic_uint_fast64_t;

/// **C11** Atomic counterpart of `uint_fast8_t` when the underlying type
/// exists. Initialize before sharing, for example `atomic_uint_fast8_t value =
/// 0;`. Read it with `atomic_load(&value)`.
typedef _Atomic(uint_fast8_t) atomic_uint_fast8_t;

/// **C11** Atomic counterpart of `uint_least16_t` when the underlying type
/// exists. Initialize before sharing, for example `atomic_uint_least16_t value
/// = 0;`. Read it with `atomic_load(&value)`.
typedef _Atomic(uint_least16_t) atomic_uint_least16_t;

/// **C11** Atomic counterpart of `uint_least32_t` when the underlying type
/// exists. Initialize before sharing, for example `atomic_uint_least32_t value
/// = 0;`. Read it with `atomic_load(&value)`.
typedef _Atomic(uint_least32_t) atomic_uint_least32_t;

/// **C11** Atomic counterpart of `uint_least64_t` when the underlying type
/// exists. Initialize before sharing, for example `atomic_uint_least64_t value
/// = 0;`. Read it with `atomic_load(&value)`.
typedef _Atomic(uint_least64_t) atomic_uint_least64_t;

/// **C11** Atomic counterpart of `uint_least8_t` when the underlying type
/// exists. Initialize before sharing, for example `atomic_uint_least8_t value =
/// 0;`. Read it with `atomic_load(&value)`.
typedef _Atomic(uint_least8_t) atomic_uint_least8_t;

/// **C11** Atomic counterpart of `uintmax_t` when the underlying type exists.
/// Initialize before sharing, for example `atomic_uintmax_t value = 0;`. Read
/// it with `atomic_load(&value)`.
typedef _Atomic(uintmax_t) atomic_uintmax_t;

/// **C11** Atomic counterpart of `uintptr_t` when the underlying type exists.
/// Initialize before sharing, for example `atomic_uintptr_t value = 0;`. Read
/// it with `atomic_load(&value)`.
typedef _Atomic(uintptr_t) atomic_uintptr_t;

/// **C11** Atomic counterpart of `unsigned long long` when the underlying type
/// exists. Initialize before sharing, for example `atomic_ullong value = 0;`.
/// Read it with `atomic_load(&value)`.
typedef _Atomic(unsigned long long) atomic_ullong;

/// **C11** Atomic counterpart of `unsigned long` when the underlying type
/// exists. Initialize before sharing, for example `atomic_ulong value = 0;`.
/// Read it with `atomic_load(&value)`.
typedef _Atomic(unsigned long) atomic_ulong;

/// **C11** Atomic counterpart of `unsigned short` when the underlying type
/// exists. Initialize before sharing, for example `atomic_ushort value = 0;`.
/// Read it with `atomic_load(&value)`.
typedef _Atomic(unsigned short) atomic_ushort;

/// **C11** Atomic counterpart of `wchar_t` when the underlying type exists.
/// Initialize before sharing, for example `atomic_wchar_t value = 0;`. Read it
/// with `atomic_load(&value)`.
typedef _Atomic(wchar_t) atomic_wchar_t;

/// **C11** Test `ATOMIC_BOOL_LOCK_FREE == 2` for an always lock-free
/// implementation. Zero means never lock-free. With 1, check the actual object
/// using `atomic_is_lock_free`.
#define ATOMIC_BOOL_LOCK_FREE

/// **C11** Test `ATOMIC_CHAR_LOCK_FREE == 2` for an always lock-free
/// implementation. Zero means never lock-free. With 1, check the actual object
/// using `atomic_is_lock_free`.
#define ATOMIC_CHAR_LOCK_FREE

/// **C23** Test `ATOMIC_CHAR8_T_LOCK_FREE == 2` for an always lock-free
/// implementation. Zero means never lock-free. With 1, check the actual object
/// using `atomic_is_lock_free`.
#define ATOMIC_CHAR8_T_LOCK_FREE

/// **C11** Test `ATOMIC_CHAR16_T_LOCK_FREE == 2` for an always lock-free
/// implementation. Zero means never lock-free. With 1, check the actual object
/// using `atomic_is_lock_free`.
#define ATOMIC_CHAR16_T_LOCK_FREE

/// **C11** Test `ATOMIC_CHAR32_T_LOCK_FREE == 2` for an always lock-free
/// implementation. Zero means never lock-free. With 1, check the actual object
/// using `atomic_is_lock_free`.
#define ATOMIC_CHAR32_T_LOCK_FREE

/// **C11** Test `ATOMIC_WCHAR_T_LOCK_FREE == 2` for an always lock-free
/// implementation. Zero means never lock-free. With 1, check the actual object
/// using `atomic_is_lock_free`.
#define ATOMIC_WCHAR_T_LOCK_FREE

/// **C11** Test `ATOMIC_SHORT_LOCK_FREE == 2` for an always lock-free
/// implementation. Zero means never lock-free. With 1, check the actual object
/// using `atomic_is_lock_free`.
#define ATOMIC_SHORT_LOCK_FREE

/// **C11** Test `ATOMIC_INT_LOCK_FREE == 2` for an always lock-free
/// implementation. Zero means never lock-free. With 1, check the actual object
/// using `atomic_is_lock_free`.
#define ATOMIC_INT_LOCK_FREE

/// **C11** Test `ATOMIC_LONG_LOCK_FREE == 2` for an always lock-free
/// implementation. Zero means never lock-free. With 1, check the actual object
/// using `atomic_is_lock_free`.
#define ATOMIC_LONG_LOCK_FREE

/// **C11** Test `ATOMIC_LLONG_LOCK_FREE == 2` for an always lock-free
/// implementation. Zero means never lock-free. With 1, check the actual object
/// using `atomic_is_lock_free`.
#define ATOMIC_LLONG_LOCK_FREE

/// **C11** Test `ATOMIC_POINTER_LOCK_FREE == 2` for an always lock-free
/// implementation. Zero means never lock-free. With 1, check the actual object
/// using `atomic_is_lock_free`.
#define ATOMIC_POINTER_LOCK_FREE

/// **C11** Lock-free flag. Start with `atomic_flag flag = ATOMIC_FLAG_INIT;`
/// and use the flag operations to change it.
typedef struct atomic_flag atomic_flag;

/// **C11** Initialize an `atomic_flag` to the clear state. Use
/// `atomic_flag_clear` to reset an existing flag.
#define ATOMIC_FLAG_INIT

/// **C11–C17** Initialize an atomic object at its declaration. Deprecated in
/// C17 and removed in C23. Use `atomic_int count = 0;` instead.
#define ATOMIC_VAR_INIT(value)

/// **C11** Choose synchronization for an explicit atomic operation. The
/// ordinary forms use `memory_order_seq_cst`.
typedef enum memory_order {

/// Keep the update atomic without synchronizing unrelated memory. Useful for an
/// independent counter.
  memory_order_relaxed,

/// Order dependent operations after a consuming load. Prefer acquire if more
/// than the dependency must be ordered.
  memory_order_consume,

/// Use for a load that observes a matching release before accessing the
/// published data.
  memory_order_acquire,

/// Use for a store that publishes preceding writes to an acquiring reader.
  memory_order_release,

/// Combine acquire and release on a read-modify-write operation such as an
/// exchange.
  memory_order_acq_rel,

/// Participate in the single order of sequentially consistent operations. This
/// is the default ordering.
  memory_order_seq_cst,

} memory_order;

/// **C11** Initialize an atomic `A` from its ordinary value type `C`. Call
/// before other threads access the object. Initialization itself is not atomic.
void atomic_init(volatile A *object, C value);

/// **C11** Return `y` without propagating a dependency from a consume load. Use
/// only when the dependent ordering is unnecessary.
#define kill_dependency(y)

/// **C11** Order memory operations across threads in conjunction with atomic
/// accesses. A relaxed fence has no effect.
void atomic_thread_fence(memory_order order);

/// **C11** Order accesses between a thread and a signal handler executing on
/// that thread. This does not synchronize separate threads.
void atomic_signal_fence(memory_order order);

/// **C11** Test whether operations on this atomic object are lock-free. For
/// example, check `atomic_is_lock_free(&count)` before choosing a fast path.
bool atomic_is_lock_free(const volatile A *object);

/// **C11** Replace the value. Use relaxed, release or sequentially consistent
/// ordering. Uses sequential consistency. `A` is atomic and `C` is its ordinary
/// value type. Try `atomic_store(&count, 0)`.
void atomic_store(volatile A *object, C desired);

/// **C11** Replace the value. Use relaxed, release or sequentially consistent
/// ordering. `A` is atomic and `C` is its ordinary value type. Try
/// `atomic_store_explicit(&count, 0, memory_order_relaxed)`.
void atomic_store_explicit(volatile A *object, C desired, memory_order order);

/// **C11** Return the current value. Release and acquire-release are invalid
/// for loads. Uses sequential consistency. `A` is atomic and `C` is its
/// ordinary value type. Try `atomic_load(&count)`.
C atomic_load(const volatile A *object);

/// **C11** Return the current value. Release and acquire-release are invalid
/// for loads. `A` is atomic and `C` is its ordinary value type. Try
/// `atomic_load_explicit(&count, memory_order_relaxed)`.
C atomic_load_explicit(const volatile A *object, memory_order order);

/// **C11** Store the new value and return the previous value as a single
/// operation. Uses sequential consistency. `A` is atomic and `C` is its
/// ordinary value type. Try `atomic_exchange(&count, 0)`.
C atomic_exchange(volatile A *object, C desired);

/// **C11** Store the new value and return the previous value as a single
/// operation. `A` is atomic and `C` is its ordinary value type. Try
/// `atomic_exchange_explicit(&count, 0, memory_order_relaxed)`.
C atomic_exchange_explicit(volatile A *object, C desired, memory_order order);

/// **C11** Set the flag and return whether it was already set. Uses sequential
/// consistency. Try `atomic_flag_test_and_set(&flag)`.
bool atomic_flag_test_and_set(volatile atomic_flag *object);

/// **C11** Set the flag and return whether it was already set. Try
/// `atomic_flag_test_and_set_explicit(&flag, memory_order_relaxed)`.
bool atomic_flag_test_and_set_explicit(volatile atomic_flag *object, memory_order order);

/// **C11** Reset the flag. Use relaxed, release or sequentially consistent
/// ordering. Uses sequential consistency. Try `atomic_flag_clear(&flag)`.
void atomic_flag_clear(volatile atomic_flag *object);

/// **C11** Reset the flag. Use relaxed, release or sequentially consistent
/// ordering. Try `atomic_flag_clear_explicit(&flag, memory_order_relaxed)`.
void atomic_flag_clear_explicit(volatile atomic_flag *object, memory_order order);

/// **C11** Atomically add the operand and return the **old** value. Use a
/// non-Boolean atomic integer. Uses sequential consistency. `A` is atomic and
/// `C` is its ordinary value type. Try `atomic_fetch_add(&count, 1)`.
C atomic_fetch_add(volatile A *object, M operand);

/// **C11** Atomically add the operand and return the **old** value. Use a
/// non-Boolean atomic integer. `A` is atomic and `C` is its ordinary value
/// type. Try `atomic_fetch_add_explicit(&count, 1, memory_order_relaxed)`.
C atomic_fetch_add_explicit(volatile A *object, M operand, memory_order order);

/// **C11** Atomically subtract the operand and return the **old** value. Use a
/// non-Boolean atomic integer. Uses sequential consistency. `A` is atomic and
/// `C` is its ordinary value type. Try `atomic_fetch_sub(&count, 1)`.
C atomic_fetch_sub(volatile A *object, M operand);

/// **C11** Atomically subtract the operand and return the **old** value. Use a
/// non-Boolean atomic integer. `A` is atomic and `C` is its ordinary value
/// type. Try `atomic_fetch_sub_explicit(&count, 1, memory_order_relaxed)`.
C atomic_fetch_sub_explicit(volatile A *object, M operand, memory_order order);

/// **C11** Atomically clear bits absent from the mask and return the **old**
/// value. Use a non-Boolean atomic integer. Uses sequential consistency. `A` is
/// atomic and `C` is its ordinary value type. Try `atomic_fetch_and(&count,
/// 1)`.
C atomic_fetch_and(volatile A *object, M operand);

/// **C11** Atomically clear bits absent from the mask and return the **old**
/// value. Use a non-Boolean atomic integer. `A` is atomic and `C` is its
/// ordinary value type. Try `atomic_fetch_and_explicit(&count, 1,
/// memory_order_relaxed)`.
C atomic_fetch_and_explicit(volatile A *object, M operand, memory_order order);

/// **C11** Atomically set the bits in the mask and return the **old** value.
/// Use a non-Boolean atomic integer. Uses sequential consistency. `A` is atomic
/// and `C` is its ordinary value type. Try `atomic_fetch_or(&count, 1)`.
C atomic_fetch_or(volatile A *object, M operand);

/// **C11** Atomically set the bits in the mask and return the **old** value.
/// Use a non-Boolean atomic integer. `A` is atomic and `C` is its ordinary
/// value type. Try `atomic_fetch_or_explicit(&count, 1, memory_order_relaxed)`.
C atomic_fetch_or_explicit(volatile A *object, M operand, memory_order order);

/// **C11** Atomically toggle the bits in the mask and return the **old** value.
/// Use a non-Boolean atomic integer. Uses sequential consistency. `A` is atomic
/// and `C` is its ordinary value type. Try `atomic_fetch_xor(&count, 1)`.
C atomic_fetch_xor(volatile A *object, M operand);

/// **C11** Atomically toggle the bits in the mask and return the **old** value.
/// Use a non-Boolean atomic integer. `A` is atomic and `C` is its ordinary
/// value type. Try `atomic_fetch_xor_explicit(&count, 1,
/// memory_order_relaxed)`.
C atomic_fetch_xor_explicit(volatile A *object, M operand, memory_order order);

/// **C11** Store `desired` on a match and return true. Otherwise update
/// `*expected` with the observed value. Use for a single attempt without
/// spurious failure. Uses sequential consistency. `A` is atomic and `C` is its
/// ordinary value type. Try `atomic_compare_exchange_strong(&count, &old, 1)`.
bool atomic_compare_exchange_strong(volatile A *object, C *expected, C desired);

/// **C11** Store `desired` on a match and return true. Otherwise update
/// `*expected` with the observed value. Use for a single attempt without
/// spurious failure. Failure ordering must not release or be stronger than
/// success. `A` is atomic and `C` is its ordinary value type. Try
/// `atomic_compare_exchange_strong_explicit(&count, &old, 1,
/// memory_order_acq_rel, memory_order_acquire)`.
bool atomic_compare_exchange_strong_explicit(volatile A *object, C *expected, C desired, memory_order success, memory_order failure);

/// **C11** Store `desired` on a match and return true. Otherwise update
/// `*expected` with the observed value. May fail spuriously. Retry in a loop.
/// Uses sequential consistency. `A` is atomic and `C` is its ordinary value
/// type. Try `atomic_compare_exchange_weak(&count, &old, 1)`.
bool atomic_compare_exchange_weak(volatile A *object, C *expected, C desired);

/// **C11** Store `desired` on a match and return true. Otherwise update
/// `*expected` with the observed value. May fail spuriously. Retry in a loop.
/// Failure ordering must not release or be stronger than success. `A` is atomic
/// and `C` is its ordinary value type. Try
/// `atomic_compare_exchange_weak_explicit(&count, &old, 1,
/// memory_order_acq_rel, memory_order_acquire)`.
bool atomic_compare_exchange_weak_explicit(volatile A *object, C *expected, C desired, memory_order success, memory_order failure);
