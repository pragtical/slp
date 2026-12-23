// Use `import net.smtp` for smtp support. The module provides `BodyType`, `new_client`, `Attachment` and `Client`.
module smtp
  // Select one of the body type alternatives in `net.smtp`. Use the named variants when matching a value.
  pub enum BodyType

  // quit closes the connection to the server
  pub fn (s Client) quit() !

  // reconnect reconnects to the SMTP server if the connection was closed
  pub fn (s Client) reconnect() !

  // send sends an email to every mailbox in config.to, config.cc, and config.bcc.
  // Recipient lists are semicolon-separated; Bcc mailboxes are envelope-only and
  // are not exposed in the message headers.
  pub fn (s Client) send(config Mail) !

  // new_client returns a new SMTP client and connects to it
  pub fn new_client(config Config) !&Client

  // Attachment is a MIME attachment. CR and LF are removed from its filename and cid.
  // Filename quotes and backslashes are escaped when writing the MIME parameter.
  pub struct Attachment {
  pub:
    // Bytes of `Attachment`. Iterate over `obj.bytes` or inspect `obj.bytes.len` before indexing.
    bytes []u8
    // Cid of `Attachment`. Attachment is a MIME attachment. CR and LF are removed from its filename and cid. Filename quotes and backslashes are escaped when writing the MIME parameter.
    cid string
    // Filename supplied for this entry. When writing a received file, choose a trusted destination directory independently.
    filename string
  }
  // Represents client in `net.smtp`. Returned by `smtp.new_client()`.
  pub struct Client {
  pub:
    // Flag indicating encrypted for `Client`. Used by `reconnect()` and `quit()`.
    encrypted bool
    // Whether `Client` is open. Used by `reconnect()` and `send()`.
    is_open bool
  }

  // Config stores the settings used to connect a new SMTP client. TLS
  // certificates are validated by default and require `verify` to name a PEM CA
  // bundle; set `in_memory_verification` when it contains PEM data. Credentials
  // are refused without TLS unless `allow_insecure_auth` enables cleartext auth.
  // Setting `validate` to false disables certificate chain and hostname checks.
  pub struct Config {
  pub:
    // Controls allow insecure auth for `Config`. Pass to `smtp.new_client()`.
    allow_insecure_auth bool
    // Set from when constructing `Config`. Pass to `smtp.new_client()`.
    from string
    // Controls in memory verification for `Config`. Pass to `smtp.new_client()`.
    in_memory_verification bool
    // Set password when constructing `Config`. Example initializer: `password: 'password'`.
    password string

    // Defaults to `25` when omitted from the `Config` initializer.
    port int
    // Set server when constructing `Config`. Pass to `smtp.new_client()`.
    server string
    // Controls SSL for `Config`. Example initializer: `ssl: true`.
    ssl bool
    // Controls starttls for `Config`. Example initializer: `starttls: true`.
    starttls bool
    // Maximum wait before the operation times out for `Config`. Pass to `smtp.new_client()`.
    timeout time.Duration
    // Set username when constructing `Config`. Example initializer: `username: 'user'`.
    username string

    // Defaults to `true` when omitted from the `Config` initializer.
    validate bool
    // Set verify when constructing `Config`. Pass to `smtp.new_client()`.
    verify string
  }

  // Mail stores the message headers and MIME payload sent by Client.send.
  // `to`, `cc`, and `bcc` are semicolon-separated mailbox lists. Client.send
  // uses all three lists as SMTP envelope recipients, writes non-empty `To` and
  // `Cc` headers, and omits `Bcc` from the message data.
  pub struct Mail {
  pub:
    // Attachments of `Mail`. Iterate over `obj.attachments` or inspect `obj.attachments.len` before indexing.
    attachments []Attachment
    // Bcc of `Mail`. Used by `send()`.
    bcc string
    // Message content carried separately from the headers for `Mail`. Example initializer: `body: 'Plain text'`.
    body string
    // Body type of `Mail`. Pass to `smtp.Client.send()`.
    body_type BodyType
    // Boundary of `Mail`. Pass to `smtp.Client.send()`.
    boundary string
    // Cc of `Mail`. Used by `send()`.
    cc string
    // Date of `Mail`. Defaults to `time.now()`.
    date time.Time
    // From of `Mail`. Used by `send()`.
    from string
    // HTML of `Mail`. Pass to `smtp.Client.send()`.
    html Message
    // Subject of `Mail`. Example initializer: `subject: 'Test'`.
    subject string
    // Text of `Mail`. Pass to `smtp.Client.send()`.
    text Message
    // To of `Mail`. Used by `send()`.
    to string
  }

  // Message stores one body variant and optional attachments for a Mail.
  pub struct Message {
  pub:
    // Attachments of `Message`. Iterate over `obj.attachments` or inspect `obj.attachments.len` before indexing.
    attachments []Attachment
    // Message content carried separately from the headers for `Message`. Example initializer: `body: 'text body'`.
    body string
  }
