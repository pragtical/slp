import std/typetraits

## This module defines compile-time reflection procs for working with types.
module typetraits

  ## Returns the name of `t`.
  proc name*(t: typedesc): string

  ## Returns the arity of `t`. This is the number of "type" components or the number of generic parameters a given type `t` has.
  proc arity*(t: typedesc): int

  ## Accepts an instantiated generic type and returns its uninstantiated form. A compile-time error will be produced if the supplied type is not generic.
  proc genericHead*(t: typedesc): typedesc

  ## This trait is similar to `genericHead <#genericHead,typedesc>`_, but instead of producing an error for non-generic types, it will just return them unmodified.
  proc stripGenericParams*(t: typedesc): typedesc

  ## Returns true if `t` is safe to use for `copyMem`:idx:.
  proc supportsCopyMem*(t: typedesc): bool

  ## Returns true if `t` has a valid default value.
  proc hasDefaultValue*(t: typedesc): bool

  ## Returns true for named tuples, false for any other type.
  proc isNamedTuple*(T: typedesc): bool

  ## Returns `T` for `ref T | ptr T`.
  template pointerBase*(_: typedesc[ptr T | ref T]): typedesc

  ## Returns the base type for range types, or the type itself otherwise.
  proc rangeBase*(T: typedesc[range]): typedesc

  ## Overload of `rangeBase <#rangeBase,typedesc,static[bool]>`_ for values.
  template rangeBase*(a: T): untyped

  ## Returns the base type for distinct types, or the type itself otherwise. If `recursive` is false, only the immediate distinct base will be returned.
  proc distinctBase*(T: typedesc, recursive: static bool = true): typedesc

  ## Returns the number of items in the enum `T`.
  macro enumLen*(T: typedesc[enum]): int

  ## Returns true if the func/proc/etc `fn` has `closure`. `fn` has to be a resolved symbol of kind `nnkSym`. This implies that the macro that calls this proc should accept `typed` arguments and not `untyped` arguments.
  proc hasClosure*(fn: NimNode): bool

  ## Returns an unsigned type with same bit size as `T`.
  template toUnsigned*(T: typedesc[SomeInteger and not range]): untyped

  ## Returns a signed type with same bit size as `T`.
  template toSigned*(T: typedesc[SomeInteger and not range]): untyped
