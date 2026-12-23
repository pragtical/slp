import std/jsheaders

## - HTTP Headers for the JavaScript target: https://developer.mozilla.org/en-US/docs/Web/API/Headers
module jsheaders

  ## https://developer.mozilla.org/en-US/docs/Web/API/Headers
  func newHeaders*(): Headers

  ## Allows duplicated keys. https://developer.mozilla.org/en-US/docs/Web/API/Headers/append
  func add*(self: Headers; key: cstring; value: cstring)

  ## https://developer.mozilla.org/en-US/docs/Web/API/Headers/delete
  func delete*(self: Headers; key: cstring)

  ## https://developer.mozilla.org/en-US/docs/Web/API/Headers/has
  func hasKey*(self: Headers; key: cstring): bool

  ## https://developer.mozilla.org/en-US/docs/Web/API/Headers/keys
  func keys*(self: Headers): seq[cstring]

  ## https://developer.mozilla.org/en-US/docs/Web/API/Headers/values
  func values*(self: Headers): seq[cstring]

  ## https://developer.mozilla.org/en-US/docs/Web/API/Headers/entries
  func entries*(self: Headers): seq[tuple[key, value: cstring]]
  ## Convenience func to delete all items from `Headers`.
  func clear*(self: Headers)

  ## Returns a `cstring` representation of `Headers`.
  func toCstring*(self: Headers): cstring
  ## Number of elements currently in use, independent of the amount of reserved storage.
  func len*(self: Headers): int
