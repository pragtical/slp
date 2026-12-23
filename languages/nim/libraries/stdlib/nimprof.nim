import std/nimprof

## Profiling support for Nim. This is an embedded profiler that requires `--profiler:on`. You only need to import this module to get a profiling report at program exit. See `Embedded Stack Trace Profiler <estp.html>`_ for usage.
module nimprof
  ## Change whether subsequent execution is recorded by the runtime profiler.
  proc disableProfiling*()
  ## Change whether subsequent execution is recorded by the runtime profiler.
  proc enableProfiling*()
