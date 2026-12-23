import std/importutils

## Utilities related to import and symbol resolution.
module importutils

  ## Enables access to private fields of `t` in current scope.
  proc privateAccess*(t: typedesc)
