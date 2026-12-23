// The `sync.pool` module provides a convenient way to run identical tasks over an array of items *in parallel*, without worrying about thread synchronization, waitgroups, mutexes etc.., you just need to supply a callback function, that will be called once per each item in your input array.
module pool
  // No result constant used by `sync.pool`. Refer to the named constant so the value follows the selected target.
  pub const no_result

  // get_item - called by the worker callback.
  // Retrieves a type safe instance of the currently processed item
  pub fn (s PoolProcessor) get_item(idx int) T

  // get_item_ptr returns the raw pointer for an item at `idx`.
  pub fn (s PoolProcessor) get_item_ptr(idx int) voidptr

  // get_result - called by the main thread to get a specific result.
  // Retrieves a type safe instance of the produced result.
  pub fn (s PoolProcessor) get_result(idx int) T

  // get_result_pointers returns the raw result pointers in input order.
  pub fn (s PoolProcessor) get_result_pointers() []voidptr

  // get_results - get a list of type safe results in the main thread.
  pub fn (s PoolProcessor) get_results() []T

  // get_results_ref - get a list of type safe results in the main thread.
  pub fn (s PoolProcessor) get_results_ref() []&T

  // get_shared_context - can be called in each worker callback, to get
  // the context set by pool.set_shared_context
  pub fn (s PoolProcessor) get_shared_context() voidptr

  // get_thread_context - returns a pointer, that was set with
  // pool.set_thread_context . This pointer is private to each thread.
  pub fn (s PoolProcessor) get_thread_context(idx int) voidptr

  // set_max_jobs gives you the ability to override the number
  // of jobs *after* the PoolProcessor had been created already.
  pub fn (s PoolProcessor) set_max_jobs(njobs int)

  // set_shared_context - can be called during the setup so that you can
  // provide a context that is shared between all worker threads, like
  // common options/settings.
  pub fn (s PoolProcessor) set_shared_context(context voidptr)

  // set_thread_context - can be called during the setup at the start of
  // each worker callback, so that the worker callback can have some thread
  // local storage area where it can write/read information that is private
  // to the given thread, without worrying that it will get overwritten by
  // another thread
  pub fn (s PoolProcessor) set_thread_context(idx int, context voidptr)

  // work_on_items receives a list of items of type T,
  // then starts a work pool of pool.njobs threads, each running
  // pool.thread_cb in a loop, until all items in the list,
  // are processed.
  // When pool.njobs is 0, the number of jobs is determined
  // by the number of available cores on the system.
  // work_on_items returns *after* all threads finish.
  // You can optionally call get_results after that.
  pub fn (s PoolProcessor) work_on_items(items []T)
  // Work on pointers using the `sync.pool` API. Use `PoolProcessor.work_on_pointers` with the pool processor state.
  pub fn (s PoolProcessor) work_on_pointers(items []voidptr)

  // new_pool_processor returns a new PoolProcessor instance.
  // The parameters of new_pool_processor are:
  // - `context.maxjobs`: when 0 (the default), the PoolProcessor will use a
  //   number of threads, that is optimal for your system to process your items.
  // - `context.callback`: this should be a callback function, that each worker
  //   thread in the pool will run for each item.
  //
  // The callback function will receive as parameters:
  // 1. the PoolProcessor instance, so it can call
  //    `p.get_item[int](idx)` to get the actual item at index idx
  // 2. `idx` - the index of the currently processed item
  // 3. `task_id` - the index of the worker thread in which the callback
  //    function is running.
  pub fn new_pool_processor(context PoolProcessorConfig) &PoolProcessor
  // Represents pool processor in `sync.pool`. Returned by `pool.new_pool_processor()`.
  pub struct PoolProcessor {
  }
  // Options for pool processor in `sync.pool`. Pass to `pool.new_pool_processor()`.
  pub struct PoolProcessorConfig {
  pub:
    // Set callback when constructing `PoolProcessorConfig`. Defaults to `empty_cb`. Used by `new_pool_processor()`.
    callback ThreadCB
    // Set maxjobs when constructing `PoolProcessorConfig`. Used by `new_pool_processor()`.
    maxjobs int
  }
  // Represents thread cb in `sync.pool`. Refer to the type as `ThreadCB` in declarations that use this module.
  pub type ThreadCB
