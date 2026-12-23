import std/jsformdata

## - `FormData` for the JavaScript target: https://developer.mozilla.org/en-US/docs/Web/API/FormData
module jsformdata
  ## Construct the browser’s `FormData` object for submitting form fields, including binary attachments.
  func newFormData*(): FormData

  ## https://developer.mozilla.org/en-US/docs/Web/API/FormData/append
  func add*(self: FormData; name: cstring; value: SomeNumber | bool | cstring | Blob)

  ## https://developer.mozilla.org/en-US/docs/Web/API/FormData/append
  func add*(self: FormData; name: cstring; value: SomeNumber | bool | cstring | Blob; filename: cstring)

  ## https://developer.mozilla.org/en-US/docs/Web/API/FormData/delete
  func delete*(self: FormData; name: cstring)

  ## https://developer.mozilla.org/en-US/docs/Web/API/FormData/getAll
  func getAll*(self: FormData; name: cstring): seq[cstring]

  ## https://developer.mozilla.org/en-US/docs/Web/API/FormData/has
  func hasKey*(self: FormData; name: cstring): bool

  ## https://developer.mozilla.org/en-US/docs/Web/API/FormData/keys
  func keys*(self: FormData): seq[cstring]

  ## https://developer.mozilla.org/en-US/docs/Web/API/FormData/values
  func values*(self: FormData): seq[cstring]

  ## https://developer.mozilla.org/en-US/docs/Web/API/FormData/entries
  func pairs*(self: FormData): seq[tuple[key, val: cstring]]

  ## https://developer.mozilla.org/en-US/docs/Web/API/FormData/set
  func put*(self: FormData; name: cstring; value: SomeNumber | bool | cstring | Blob; filename: cstring)
  ## Convenience func to delete all items from `FormData`.
  func clear*(self: FormData)
  ## Expose a NUL-terminated string for a C API. Keep the backing storage alive while the pointer is in use.
  func toCstring*(self: FormData): cstring
  ## Number of elements currently in use, independent of the amount of reserved storage.
  func len*(self: FormData): int
