// `textproto` provides helpers for MIME-style text protocol headers, similar to Go's `net/textproto`.
module textproto

  // canonical_mime_header_key returns the canonical form of a MIME header key:
  // each hyphen-separated word is title-cased (e.g. "content-type" ->
  // "Content-Type"). Empty names and names containing invalid MIME field-name
  // bytes are returned unchanged, as in Go's textproto.CanonicalMIMEHeaderKey.
  pub fn canonical_mime_header_key(s string) string

  // read_mime_header parses a block of MIME header text into a map from
  // canonical key to its values. Continuation lines (starting with a space or
  // tab) are folded into the previous value. A blank line terminates the
  // headers. CRLF and LF line endings are accepted. Keys are canonicalized and
  // only spaces and tabs are trimmed from each value line. Folding an empty
  // initial value does not add leading whitespace. Malformed fields and orphan
  // continuations are ignored; a malformed line also ends the previous field's
  // continuation. This lenient helper does not report parsing errors.
  pub fn read_mime_header(text string) map[string][]string
