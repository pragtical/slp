use std::task::Wake;

/// The implementation of waking a task on an executor.
impl Wake {

  /// Wake this task.
  pub fn wake(self: Arc<Self>) -> () { unimplemented!() }

  /// Wake this task without consuming the waker.
  pub fn wake_by_ref(self: &Arc<Self>) -> () { unimplemented!() }

}
