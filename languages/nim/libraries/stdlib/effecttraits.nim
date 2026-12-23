import std/effecttraits

## This module provides access to the inferred .raises effects for Nim's macro system. **Since**: Version 1.4.
module effecttraits

  ## Extracts the `.raises` list of the func/proc/etc `fn`. `fn` has to be a resolved symbol of kind `nnkSym`. This implies that the macro that calls this proc should accept `typed` arguments and not `untyped` arguments.
  proc getRaisesList*(fn: NimNode): NimNode

  ## Extracts the `.tags` list of the func/proc/etc `fn`. `fn` has to be a resolved symbol of kind `nnkSym`. This implies that the macro that calls this proc should accept `typed` arguments and not `untyped` arguments.
  proc getTagsList*(fn: NimNode): NimNode

  ## Extracts the `.forbids` list of the func/proc/etc `fn`. `fn` has to be a resolved symbol of kind `nnkSym`. This implies that the macro that calls this proc should accept `typed` arguments and not `untyped` arguments.
  proc getForbidsList*(fn: NimNode): NimNode

  ## Return true if the func/proc/etc `fn` is `gcsafe`. `fn` has to be a resolved symbol of kind `nnkSym`. This implies that the macro that calls this proc should accept `typed` arguments and not `untyped` arguments.
  proc isGcSafe*(fn: NimNode): bool

  ## Return true if the func/proc/etc `fn` has `noSideEffect`. `fn` has to be a resolved symbol of kind `nnkSym`. This implies that the macro that calls this proc should accept `typed` arguments and not `untyped` arguments.
  proc hasNoSideEffects*(fn: NimNode): bool
