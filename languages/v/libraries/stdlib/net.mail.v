// Use `import net.mail` for mail support. The module provides `new_message`, `parse`, `Attachment` and `Message`.
module mail

  // add_attachment attaches data under filename with a MIME type
  // ('application/octet-stream' when empty).
  pub fn (s Message) add_attachment(filename string, data []u8, mime_type string)

  // add_cc appends a Cc recipient.
  pub fn (s Message) add_cc(addr string)

  // add_to appends a To recipient.
  pub fn (s Message) add_to(addr string)

  // encode renders the message as RFC 5322 text: plain text/plain when there is
  // only a text body, multipart/alternative for text+html, and multipart/mixed
  // once attachments are present.
  pub fn (s Message) encode() !string

  // set_boundary overrides the MIME part boundary.
  pub fn (s Message) set_boundary(boundary string)

  // set_from sets the From header.
  pub fn (s Message) set_from(addr string)

  // set_html_body sets the HTML body variant.
  pub fn (s Message) set_html_body(body string)

  // set_subject sets the Subject header (ASCII; RFC 2047 encoding is out of
  // scope and passed through verbatim).
  pub fn (s Message) set_subject(subject string)

  // set_text_body sets the plain-text body.
  pub fn (s Message) set_text_body(body string)

  // new_message creates an empty Message.
  pub fn new_message() Message

  // parse reads RFC 5322 text back into a Message: headers (with folding),
  // text/html bodies, and base64 or 7bit attachments. Quoted-printable parts
  // are an error (no decoder in vlib); header values pass through verbatim.
  pub fn parse(raw string) !Message

  // Attachment is one file carried by a Message.
  pub struct Attachment {
  pub:
    // Data of `Attachment`. Iterate over `obj.data` or inspect `obj.data.len` before indexing.
    data []u8
    // Filename supplied for this entry. When writing a received file, choose a trusted destination directory independently.
    filename string
    // Media type used to interpret the accompanying content, such as `application/json`.
    mime_type string
  }

  // Message is an email message: headers plus text/html bodies and attachments.
  // Build one with the setters and encode, or read one back with parse. It is
  // the message layer that `net.smtp` (send) and `net.imap`/`net.pop` (fetch)
  // transport as opaque RFC 5322 text.
  pub struct Message {
  pub:
    // Attachments of `Message`. Used by `add_attachment()` and `encode()`.
    attachments []Attachment
    // Boundary of `Message`. Defaults to `default_boundary`. Used by `set_boundary()` and `encode()`.
    boundary string
    // Cc of `Message`. Used by `add_cc()` and `encode()`.
    cc []string
    // From of `Message`. Used by `set_from()` and `encode()`.
    from string
    // HTML body of `Message`. Used by `set_html_body()` and `encode()`.
    html_body string
    // Subject of `Message`. Used by `set_subject()` and `encode()`.
    subject string
    // Text body of `Message`. Used by `set_text_body()` and `encode()`.
    text_body string
    // To of `Message`. Used by `add_to()` and `encode()`.
    to []string
  }
