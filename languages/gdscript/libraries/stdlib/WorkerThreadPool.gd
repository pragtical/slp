## A singleton that allocates some `Thread`s on startup, used to offload tasks to these threads.
class WorkerThreadPool extends Object:

  ## Adds `action` as a group task to be executed by the worker threads. The `Callable` will be called a number of times based on `elements`, with the first thread calling it with the value `0` as a parameter, and each consecutive execution incrementing this value by 1 until it reaches `element - 1`.
  func add_group_task(action: Callable, elements: int, tasks_needed: int = -1, high_priority: bool = false, description: String = "") -> int: pass

  ## Adds `action` as a task to be executed by a worker thread. `high_priority` determines if the task has a high priority or a low priority (default). You can optionally provide a `description` to help with debugging.
  func add_task(action: Callable, high_priority: bool = false, description: String = "") -> int: pass

  ## Returns the task group ID of the current thread calling this method, or `-1` if invalid or the current thread is not part of a task group.
  func get_caller_group_id() -> int: pass

  ## Returns the task ID of the current thread calling this method, or `-1` if the task is a group task, invalid or the current thread is not part of the thread pool (e.g. the main thread).
  func get_caller_task_id() -> int: pass

  ## Returns how many times the `Callable` of the group task with the given ID has already been executed by the worker threads.
  func get_group_processed_element_count(group_id: int) -> int: pass

  ## Returns `true` if the group task with the given ID is completed.
  func is_group_task_completed(group_id: int) -> bool: pass

  ## Returns `true` if the task with the given ID is completed.
  func is_task_completed(task_id: int) -> bool: pass

  ## Pauses the thread that calls this method until the group task with the given ID is completed.
  func wait_for_group_task_completion(group_id: int) -> void: pass

  ## Pauses the thread that calls this method until the task with the given ID is completed.
  func wait_for_task_completion(task_id: int) -> int: pass
