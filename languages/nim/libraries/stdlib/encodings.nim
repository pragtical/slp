import std/encodings

## Routines for converting between different character encodings. On UNIX, this uses the `iconv`:idx: library, on Windows the Windows API.
module encodings

  ## Retrieves the current encoding. On Unix, "UTF-8" is always returned. The `uiApp` parameter is Windows specific. If true, the UI's code-page is returned, if false, the Console's code-page is returned.
  proc getCurrentEncoding*(uiApp = false): string

  ## Opens a converter that can convert from `srcEncoding` to `destEncoding`. Raises `EncodingError` if it cannot fulfill the request.
  proc open*(destEncoding = "UTF-8", srcEncoding = "CP1252"): EncodingConverter

  ## Frees the resources the converter `c` holds.
  proc close*(c: EncodingConverter)
