import std/stackframes
## Use `import std/stackframes` for stackframes support. The module provides `procName`, `getPFrame` and `setFrameMsg`.
module stackframes

  ## returns current C/C++ function name
  template procName*(): string

  ## avoids a function call (unlike `getFrame()`)
  template getPFrame*(): PFrame

  ## attach a msg to current `PFrame`. This can be called multiple times in a given PFrame. Noop unless passing --stacktraceMsgs and --stacktrace
  template setFrameMsg*(msg: string, prefix = " ")
