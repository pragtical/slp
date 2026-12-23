## An internal class used by `PackedDataContainer` to pack nested arrays and dictionaries.
class PackedDataContainerRef extends RefCounted:

  ## Returns the size of the packed container (see `Array.size` and `Dictionary.size`).
  func size() -> int: pass
