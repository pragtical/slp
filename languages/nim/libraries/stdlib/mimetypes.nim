import std/mimetypes

## This module implements a mimetypes database
module mimetypes

  ## Creates a new Mimetypes database. The database will contain the most common mimetypes.
  func newMimetypes*(): MimeDB

  ## Gets mimetype which corresponds to `ext`. Returns `default` if `ext` could not be found. `ext` can start with an optional dot which is ignored. `ext` is lowercased before querying `mimedb`.
  func getMimetype*(mimedb: MimeDB, ext: string, default = "text/plain"): string

  ## Gets extension which corresponds to `mimetype`. Returns `default` if `mimetype` could not be found. Extensions are returned without the leading dot. `mimetype` is lowercased before querying `mimedb`.
  func getExt*(mimedb: MimeDB, mimetype: string, default = "txt"): string

  ## Adds `mimetype` to the `mimedb`. `mimetype` and `ext` are lowercased before registering on `mimedb`.
  func register*(mimedb: var MimeDB, ext: string, mimetype: string)
