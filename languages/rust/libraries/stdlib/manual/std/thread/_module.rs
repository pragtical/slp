use std::thread::add_spawn_hook;
/// Registers a function to run for every newly thread spawned.
pub fn add_spawn_hook(hook: F) -> () { unimplemented!() }

use std::thread::available_parallelism;
/// Returns an estimate of the default amount of parallelism a program should use.
pub fn available_parallelism() -> Result<NonZero<usize>> { unimplemented!() }

use std::thread::current;
/// Gets a handle to the thread that invokes it.
pub fn current() -> Thread { unimplemented!() }

use std::thread::current_id;
/// Gets the unique identifier of the thread which invokes it.
pub fn current_id() -> ThreadId { unimplemented!() }

use std::thread::panicking;
/// Determines whether the current thread is panicking.
pub fn panicking() -> bool { unimplemented!() }

use std::thread::park;
/// Blocks unless or until the current thread’s token is made available.
pub fn park() -> () { unimplemented!() }

use std::thread::park_timeout;
/// Blocks unless or until the current thread’s token is made available or the specified duration has been reached (may wake spuriously).
pub fn park_timeout(dur: Duration) -> () { unimplemented!() }

use std::thread::park_timeout_ms;
/// replaced by std::thread::park_timeout
pub fn park_timeout_ms(ms: u32) -> () { unimplemented!() }

use std::thread::scope;
/// Creates a scope for spawning scoped threads.
pub fn scope(f: F) -> Twhere F: for<'scope> FnOnce(&'scope Scope<'scope, 'env>) -> T, { unimplemented!() }

use std::thread::sleep;
/// Puts the current thread to sleep for at least the specified amount of time.
pub fn sleep(dur: Duration) -> () { unimplemented!() }

use std::thread::sleep_ms;
/// replaced by std::thread::sleep
pub fn sleep_ms(ms: u32) -> () { unimplemented!() }

use std::thread::sleep_until;
/// Puts the current thread to sleep until the specified deadline has passed.
pub fn sleep_until(deadline: Instant) -> () { unimplemented!() }

use std::thread::spawn;
/// Spawns a new thread, returning a JoinHandle for it.
pub fn spawn(f: F) -> JoinHandle<T>where F: FnOnce() -> T + Send + 'static, T: Send + 'static, { unimplemented!() }

use std::thread::yield_now;
/// Cooperatively gives up a timeslice to the OS scheduler.
pub fn yield_now() -> () { unimplemented!() }
