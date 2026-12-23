## Efficiently packs and serializes `Array` or `Dictionary`.
class PackedDataContainer extends Resource:

  ## Packs the given container into a binary representation. The `value` must be either `Array` or `Dictionary`, any other type will result in invalid data error.
  func pack(value: Variant) -> int: pass

  ## Returns the size of the packed container (see `Array.size` and `Dictionary.size`).
  func size() -> int: pass
