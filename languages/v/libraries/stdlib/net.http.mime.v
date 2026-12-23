// Use `import net.http.mime` for mime support. The module provides `exists`, `get_complete_mime_type`, `get_content_type` and `get_default_ext`.
module mime

  // returns true if the given MIME type exists
  pub fn exists(mt string) bool

  // get_complete_mime_type returns a `MimeType` for the given MIME type.
  pub fn get_complete_mime_type(mt string) MimeType

  // returns a `content-type` header ready to use for the given MIME type
  pub fn get_content_type(mt string) string

  // returns the default extension for the given MIME type
  pub fn get_default_ext(mt string) string

  // returns the MIME type for the given file extension
  pub fn get_mime_type(ext string) string

  // lookup returns the MIME type for the given file extension, or '' when
  // unknown. The extension may be given with or without a leading dot,
  // and is compared ASCII case-insensitively without allocating.
  //
  // The extension is hashed and compared as up to three 8-byte windows,
  // ASCII-case-folded branchlessly, so the cost does not grow with its
  // length. After the single table probe the finish is branchless, so
  // unknown extensions take no mispredicted early exits.
  pub fn lookup(ext string) string
  // Represents mime type in `net.http.mime`. Returned by `mime.get_complete_mime_type()`.
  pub struct MimeType {
  }
