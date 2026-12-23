import std/options

## This module implements types which encapsulate an optional value.
module options

  ## Can be used to convert a pointer type (`ptr`, `pointer`, `ref` or `proc`) to an option type. It converts `nil` to `none(T)`. When `T` is no pointer type, this is equivalent to `some(val)`.
  proc option*(val: sink T): Option[T]

  ## Returns an `Option` that has the value `val`.
  proc some*(val: sink T): Option[T]

  ## Returns an `Option` for this type that has no value.
  proc none*(T: typedesc): Option[T]

  ## Checks if an `Option` contains a value.
  proc isSome*(self: Option[T]): bool

  ## Checks if an `Option` is empty.
  proc isNone*(self: Option[T]): bool

  ## Returns the content of an `Option`. If it has no value, an `UnpackDefect` exception is raised.
  proc get*(self: Option[T]): lent T

  ## Returns the content of the `Option` or `otherwise` if the `Option` has no value.
  proc get*(self: Option[T], otherwise: T): T

  ## Returns the content of the `var Option` mutably. If it has no value, an `UnpackDefect` exception is raised.
  proc get*(self: var Option[T]): var T

  ## Applies a `callback` function to the value of the `Option`, if it has one.
  proc map*(self: Option[T], callback: proc (input: T))

  ## Applies a `callback` function to the value of the `Option` and returns an `Option` containing the new value.
  proc map*(self: Option[T], callback: proc (input: T): R): Option[R]

  ## Remove one level of structure in a nested `Option`.
  proc flatten*(self: Option[Option[T]]): Option[T]

  ## Applies a `callback` to the value of the `Option`.
  proc filter*(self: Option[T], callback: proc (input: T): bool): Option[T]

  ## Returns the value of a `some`. The behavior is undefined for `none`.
  proc unsafeGet*(self: Option[T]): lent T
