import std/wrapnils

## This module allows evaluating expressions safely against the following conditions: * nil dereferences * field accesses with incorrect discriminant in case objects
module wrapnils

  ## See top-level example.
  template fakeDot*(a: Option, b): untyped
