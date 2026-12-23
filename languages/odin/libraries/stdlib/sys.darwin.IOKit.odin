import "core:sys/darwin/IOKit"

// Use `import "core:sys/darwin/IOKit"` for IO kit support. The module provides `AsyncCallback`, `AsyncCallback0`, `AsyncCallback1` and `AsyncCallback2`.
package darwin_IOKit
  // Callback invoked by `IOKit` for async. Keep the context pointer valid until the callback is unregistered.
  AsyncCallback :: proc( refcon: rawptr, result: Return, args: ^rawptr, numArgs: cffi.uint32_t )
  // Async callback0 for `sys.darwin.IOKit`. Usage: `darwin_IOKit.AsyncCallback0(result)`.
  AsyncCallback0 :: proc( refcon: rawptr, result: Return )
  // Async callback1 for `sys.darwin.IOKit`. Usage: `darwin_IOKit.AsyncCallback1(result, arg0)`.
  AsyncCallback1 :: proc( refcon: rawptr, result: Return, arg0: rawptr )
  // Async callback2 for `sys.darwin.IOKit`. Usage: `darwin_IOKit.AsyncCallback2(result, arg0, arg1)`.
  AsyncCallback2 :: proc( refcon: rawptr, result: Return, arg0: rawptr, arg1: rawptr )
  // Callback invoked by `IOKit` for service interest. Keep the context pointer valid until the callback is unregistered.
  ServiceInterestCallback :: proc( refcon: rawptr, service: service_t, messageType: cffi.uint32_t, messageArgument: rawptr )
  // Callback invoked by `IOKit` for service matching. Keep the context pointer valid until the callback is unregistered.
  ServiceMatchingCallback :: proc( refcon: rawptr, iterator: iterator_t )
