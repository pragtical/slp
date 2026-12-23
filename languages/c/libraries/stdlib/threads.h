/// Start a C11 thread when the implementation provides thread support.
int thrd_create(thrd_t *thread, thrd_start_t func, void *arg);
/// Wait for a thread to finish and optionally retrieve its exit code. Join a joinable
/// thread only once.
int thrd_join(thrd_t thread, int *result);
/// Identify the calling thread. Use `thrd_equal` to compare thread identifiers.
thrd_t thrd_current();
/// Give other runnable threads an opportunity to run. This provides no synchronization
/// guarantee.
void thrd_yield();
/// Initialize a mutex before sharing it. Check for `thrd_success` and pair with
/// `mtx_destroy`.
int mtx_init(mtx_t *mutex, int type);
/// Block until the mutex is held by this thread. Pair successful acquisition with
/// `mtx_unlock`.
int mtx_lock(mtx_t *mutex);
/// Release a mutex held by the current thread so another thread may acquire it.
int mtx_unlock(mtx_t *mutex);
/// Release mutex resources when no thread holds or waits for the mutex.
void mtx_destroy(mtx_t *mutex);
