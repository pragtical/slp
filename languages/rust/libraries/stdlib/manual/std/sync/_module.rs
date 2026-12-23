use std::sync::compiler_fence;
/// An atomic fence for synchronization within a single thread.
pub fn compiler_fence(order: Ordering) -> () { unimplemented!() }

use std::sync::fence;
/// An atomic fence.
pub fn fence(order: Ordering) -> () { unimplemented!() }

use std::sync::spin_loop_hint;
/// use hint::spin_loop instead
pub fn spin_loop_hint() -> () { unimplemented!() }

use std::sync::channel;
/// Creates a new asynchronous channel, returning the sender/receiver halves.
pub fn channel() -> (Sender<T>, Receiver<T>) { unimplemented!() }

use std::sync::sync_channel;
/// Creates a new synchronous, bounded channel.
pub fn sync_channel(cap: usize) -> (Sender<T>, Receiver<T>) { unimplemented!() }

use std::sync::channel;
/// Creates a new asynchronous channel, returning the sender/receiver halves.
pub fn channel() -> (Sender<T>, Receiver<T>) { unimplemented!() }

use std::sync::sync_channel;
/// Creates a new synchronous, bounded channel.
pub fn sync_channel(bound: usize) -> (SyncSender<T>, Receiver<T>) { unimplemented!() }

use std::sync::channel;
/// Creates a new oneshot channel, returning the sender/receiver halves.
pub fn channel() -> (Sender<T>, Receiver<T>) { unimplemented!() }
