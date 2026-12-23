use std::panic::abort_on_unwind;
/// Invokes a closure, aborting if the closure unwinds.
pub fn abort_on_unwind(f: F) -> Rwhere F: FnOnce() -> R, { unimplemented!() }

use std::panic::always_abort;
/// Makes all future panics abort directly without running the panic hook or unwinding.
pub fn always_abort() -> () { unimplemented!() }

use std::panic::get_backtrace_style;
/// Checks whether the standard library’s panic hook will capture and print a backtrace.
pub fn get_backtrace_style() -> Option<BacktraceStyle> { unimplemented!() }

use std::panic::panic_any;
/// Panics the current thread with the given message as the panic payload.
pub fn panic_any(msg: M) -> ! { unimplemented!() }

use std::panic::resume_unwind;
/// Triggers a panic without invoking the panic hook.
pub fn resume_unwind(payload: Box<dyn Any + Send>) -> ! { unimplemented!() }

use std::panic::set_backtrace_style;
/// Configures whether the default panic hook will capture and display a backtrace.
pub fn set_backtrace_style(style: BacktraceStyle) -> () { unimplemented!() }

use std::panic::set_hook;
/// Registers a custom panic hook, replacing the previously registered hook.
pub fn set_hook(hook: Box<dyn Fn(&PanicHookInfo<'_>) + Sync + Send + 'static>) -> () { unimplemented!() }

use std::panic::take_hook;
/// Unregisters the current panic hook and returns it, registering the default hook in its place.
pub fn take_hook() -> Box<dyn Fn(&PanicHookInfo<'_>) + Sync + Send + 'static> { unimplemented!() }

use std::panic::update_hook;
/// Atomic combination of take_hook and set_hook. Use this to replace the panic handler with a new panic handler that does something and then executes the old handler.
pub fn update_hook(hook_fn: F) -> () { unimplemented!() }
