import "core:thread"

// Use `import "core:thread"` for thread support. The module provides `create`, `create_and_start`, `create_and_start_with_data` and `create_and_start_with_poly_data`.
package thread
  // Returns `_create(procedure, priority, name)`.
  create :: proc(procedure: Thread_Proc, priority := Thread_Priority.Normal, name: Maybe(string) = nil) -> ^Thread

  // Run a procedure on a different thread.
  create_and_start :: proc(fn: proc(), init_context: Maybe(runtime.Context) = nil, priority := Thread_Priority.Normal, self_cleanup := false, name: Maybe(string) = nil) -> (t: ^Thread)

  // Run a procedure with one pointer parameter on a different thread.
  create_and_start_with_data :: proc(data: rawptr, fn: proc(data: rawptr), init_context: Maybe(runtime.Context) = nil, priority := Thread_Priority.Normal, self_cleanup := false, name: Maybe(string) = nil) -> (t: ^Thread)

  // Run a procedure with one polymorphic parameter on a different thread.
  create_and_start_with_poly_data :: proc(data: $T, fn: proc(data: T), init_context: Maybe(runtime.Context) = nil, priority := Thread_Priority.Normal, self_cleanup := false, name: Maybe(string) = nil) -> (t: ^Thread)

  // Run a procedure with two polymorphic parameters on a different thread.
  create_and_start_with_poly_data2 :: proc(arg1: $T1, arg2: $T2, fn: proc(T1, T2), init_context: Maybe(runtime.Context) = nil, priority := Thread_Priority.Normal, self_cleanup := false, name: Maybe(string) = nil) -> (t: ^Thread)

  // Run a procedure with three polymorphic parameters on a different thread.
  create_and_start_with_poly_data3 :: proc(arg1: $T1, arg2: $T2, arg3: $T3, fn: proc(arg1: T1, arg2: T2, arg3: T3), init_context: Maybe(runtime.Context) = nil, priority := Thread_Priority.Normal, self_cleanup := false, name: Maybe(string) = nil) -> (t: ^Thread)

  // Run a procedure with four polymorphic parameters on a different thread.
  create_and_start_with_poly_data4 :: proc(arg1: $T1, arg2: $T2, arg3: $T3, arg4: $T4, fn: proc(arg1: T1, arg2: T2, arg3: T3, arg4: T4), init_context: Maybe(runtime.Context) = nil, priority := Thread_Priority.Normal, self_cleanup := false, name: Maybe(string) = nil) -> (t: ^Thread)

  // Wait for the thread to finish and free all data associated with it.
  destroy :: proc(thread: ^Thread)

  // Get thread's name/description.
  get_name :: proc(thread: ^Thread = nil, allocator := context.temp_allocator, loc := #caller_location) -> (string, runtime.Allocator_Error)

  // Check if the thread has finished work.
  is_done :: proc(thread: ^Thread) -> bool

  // Wait for the thread to finish work.
  join :: proc(thread: ^Thread)

  // Wait for all threads to finish work.
  join_multiple :: proc(threads: ..^Thread)

  // Add a task to the thread pool.
  pool_add_task :: proc(pool: ^Pool, allocator: mem.Allocator, procedure: Task_Proc, data: rawptr, user_index: int = 0)
  // Pool destroy for `thread`. Usage: `thread.pool_destroy(pool)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/thread/thread_pool.odin#L135)
  pool_destroy :: proc(pool: ^Pool)

  // Mostly for internal use.
  pool_do_work :: proc(pool: ^Pool, task: Task)

  // Process the rest of the tasks, also use this thread for processing, then join all the pool threads.
  pool_finish :: proc(pool: ^Pool)

  // Finish tasks that have already started processing, then shut down all pool threads. Might leave over waiting tasks, any memory allocated for the user data of those tasks will not be freed.
  pool_join :: proc(pool: ^Pool)

  // Remove and return the next completed task, if one is available.
  pool_pop_done :: proc(pool: ^Pool) -> (task: Task, got_task: bool)

  // Mostly for internal use.
  pool_pop_waiting :: proc(pool: ^Pool) -> (task: Task, got_task: bool)

  // Force the pool to stop all of its threads and put it into a state where it will no longer run any more tasks.
  pool_shutdown :: proc(pool: ^Pool, exit_code: int = 1)
  // Pool start for `thread`. Usage: `thread.pool_start(pool)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/thread/thread_pool.odin#L149)
  pool_start :: proc(pool: ^Pool)

  // Forcibly stop all running tasks.
  pool_stop_all_tasks :: proc(pool: ^Pool, exit_code: int = 1)

  // Forcibly stop a running task by its user index.
  pool_stop_task :: proc(pool: ^Pool, user_index: int, exit_code: int = 1) -> bool

  // Run a procedure on a different thread.
  run :: proc(fn: proc(), init_context: Maybe(runtime.Context) = nil, priority := Thread_Priority.Normal, name: Maybe(string) = nil)

  // Run a procedure with one pointer parameter on a different thread.
  run_with_data :: proc(data: rawptr, fn: proc(data: rawptr), init_context: Maybe(runtime.Context) = nil, priority := Thread_Priority.Normal, name: Maybe(string) = nil)

  // Run a procedure with one polymorphic parameter on a different thread.
  run_with_poly_data :: proc(data: $T, fn: proc(data: T), init_context: Maybe(runtime.Context) = nil, priority := Thread_Priority.Normal, name: Maybe(string) = nil)

  // Run a procedure with two polymorphic parameters on a different thread.
  run_with_poly_data2 :: proc(arg1: $T1, arg2: $T2, fn: proc(T1, T2), init_context: Maybe(runtime.Context) = nil, priority := Thread_Priority.Normal, name: Maybe(string) = nil)

  // Run a procedure with three polymorphic parameters on a different thread.
  run_with_poly_data3 :: proc(arg1: $T1, arg2: $T2, arg3: $T3, fn: proc(arg1: T1, arg2: T2, arg3: T3), init_context: Maybe(runtime.Context) = nil, priority := Thread_Priority.Normal, name: Maybe(string) = nil)

  // Run a procedure with four polymorphic parameters on a different thread.
  run_with_poly_data4 :: proc(arg1: $T1, arg2: $T2, arg3: $T3, arg4: $T4, fn: proc(arg1: T1, arg2: T2, arg3: T3, arg4: T4), init_context: Maybe(runtime.Context) = nil, priority := Thread_Priority.Normal, name: Maybe(string) = nil)

  // Start a suspended thread.
  start :: proc(thread: ^Thread)

  // Forcibly terminate a running thread.
  terminate :: proc(thread: ^Thread, exit_code: int)

  // Yield the execution of the current thread to another OS thread or process.
  yield :: proc()
