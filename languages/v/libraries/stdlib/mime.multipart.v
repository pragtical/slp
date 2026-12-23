// `mime.multipart` splits an in-memory MIME multipart body into individual parts. It preserves their wire order, repeated form field names, and raw body bytes, including binary data and trailing whitespace.
module multipart

  // parse returns complete multipart parts in wire order, preserving duplicate
  // field names and body bytes. The boundary is the unquoted MIME parameter value.
  // Invalid boundaries return no parts. Parsing stops at the first malformed or
  // incomplete part and returns the preceding complete parts. Preamble and epilogue
  // are ignored; transfer encodings and nested multipart bodies are not decoded.
  pub fn parse(body string, boundary string) []Part

  // Part represents a single part in a multipart message.
  pub struct Part {
  pub:
    // Media type describing the data and optional encoding parameters, for example `text/plain`. Returned by `multipart.parse()`.
    content_type string
    // Data of `Part`. Returned by `multipart.parse()`.
    data string
    // Field name of `Part`. Returned by `multipart.parse()`.
    field_name string
    // Filename supplied for this entry. When writing a received file, choose a trusted destination directory independently. Returned by `multipart.parse()`.
    file_name string
  }
