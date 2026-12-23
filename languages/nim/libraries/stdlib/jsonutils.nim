import std/jsonutils

## This module implements a hookable (de)serialization for arbitrary types using JSON. Design goal: avoid importing modules where a custom serialization is needed; see strtabs.fromJsonHook,toJsonHook for an example.
module jsonutils

  ## initializes `ToJsonOptions` with sane options.
  proc initToJsonOptions*(): ToJsonOptions
  ## inplace version of `jsonTo`
  proc fromJson*(a: var T, b: JsonNode, opt = Joptions())
  ## reverse of `toJson` `j.jsonTo(typeof(a)).toJson == j`.
  proc jsonTo*(b: JsonNode, T: typedesc, opt = Joptions()): T

  ## inplace version of `jsonTo`
  proc fromJson*(a: var T, b: JsonNode, opt = Joptions())

  ## reverse of `toJson`
  proc jsonTo*(b: JsonNode, T: typedesc, opt = Joptions()): T

  ## serializes `a` to json; uses `toJsonHook(a: T)` if it's in scope to customize serialization, see strtabs.toJsonHook for an example.
  proc toJson*(a: T, opt = initToJsonOptions()): JsonNode

  ## Enables `toJson` for `Table` and `OrderedTable` types.
  proc toJsonHook*(t: (Table[K, V] | OrderedTable[K, V]), opt = initToJsonOptions()): JsonNode

  ## Enables `fromJson` for `HashSet` and `OrderedSet` types.
  proc fromJsonHook*(s: var SomeSet[A], jsonNode: JsonNode, opt = Joptions())

  ## Enables `toJson` for `HashSet` and `OrderedSet` types.
  proc toJsonHook*(s: SomeSet[A], opt = initToJsonOptions()): JsonNode

  ## Enables `fromJson` for `Option` types.
  proc fromJsonHook*(self: var Option[T], jsonNode: JsonNode, opt = Joptions())

  ## Enables `toJson` for `Option` types.
  proc toJsonHook*(self: Option[T], opt = initToJsonOptions()): JsonNode

  ## Enables `fromJson` for `StringTableRef` type.
  proc fromJsonHook*(a: var StringTableRef, b: JsonNode)

  ## Enables `toJson` for `StringTableRef` type.
  proc toJsonHook*(a: StringTableRef): JsonNode
