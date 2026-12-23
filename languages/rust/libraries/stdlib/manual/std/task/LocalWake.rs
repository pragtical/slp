use std::task::LocalWake;

/// An analogous trait to Wake but used to construct a LocalWaker.
impl LocalWake {

  /// Wake this task.
  pub fn wake(self: Rc<Self>) -> () { unimplemented!() }

  /// Wake this task without consuming the local waker.
  pub fn wake_by_ref(self: &Rc<Self>) -> () { unimplemented!() }

}
