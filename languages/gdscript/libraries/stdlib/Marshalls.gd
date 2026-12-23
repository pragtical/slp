## Data transformation (marshaling) and encoding helpers.
class Marshalls extends Object:

  ## Returns a decoded `PackedByteArray` corresponding to the Base64-encoded string `base64_str`.
  func base64_to_raw(base64_str: String) -> PackedByteArray: pass

  ## Returns a decoded string corresponding to the Base64-encoded string `base64_str`.
  func base64_to_utf8(base64_str: String) -> String: pass

  ## Returns a decoded `Variant` corresponding to the Base64-encoded string `base64_str`. If `allow_objects` is `true`, decoding objects is allowed.
  func base64_to_variant(base64_str: String, allow_objects: bool = false) -> Variant: pass

  ## Returns a Base64-encoded string of a given `PackedByteArray`.
  func raw_to_base64(array: PackedByteArray) -> String: pass

  ## Returns a Base64-encoded string of the UTF-8 string `utf8_str`.
  func utf8_to_base64(utf8_str: String) -> String: pass

  ## Returns a Base64-encoded string of the `Variant` `variant`. If `full_objects` is `true`, encoding objects is allowed (and can potentially include code).
  func variant_to_base64(variant: Variant, full_objects: bool = false) -> String: pass
