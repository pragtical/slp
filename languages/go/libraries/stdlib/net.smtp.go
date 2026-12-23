// Package smtp implements the Simple Mail Transfer Protocol as defined in RFC 5321.
package smtp // import "net/smtp"

// Auth is implemented by an SMTP authentication mechanism.
type Auth struct{}

  // Start begins an authentication with a server. It returns the name of the authentication protocol and optionally data to include in the initial AUTH message sent to the server. If it returns a non-nil error, the SMTP client aborts the authentication attempt and closes the connection.
  func (v Auth) Start(server *ServerInfo) (proto string, toServer []byte, err error)

  // Next continues the authentication. The server has just sent the fromServer data. If more is true, the server expects a response, which Next should return as toServer; otherwise Next should return toServer == nil. If Next returns a non-nil error, the SMTP client aborts the authentication attempt and closes the connection.
  func (v Auth) Next(fromServer []byte, more bool) (toServer []byte, err error)

// ServerInfo records information about an SMTP server.
type ServerInfo struct{}

  // SMTP server name
  Name string

  // using TLS, with valid certificate for Name
  TLS bool

  // advertised authentication mechanisms
  Auth []string

// PlainAuth returns an [Auth] that implements the PLAIN authentication mechanism as defined in RFC 4616. The returned Auth uses the given username and password to authenticate to host and act as identity. Usually identity should be the empty string, to act as username.
func PlainAuth(identity, username, password, host string) Auth

// CRAMMD5Auth returns an [Auth] that implements the CRAM-MD5 authentication mechanism as defined in RFC 2195. The returned Auth uses the given username and secret to authenticate to the server using the challenge-response mechanism.
func CRAMMD5Auth(username, secret string) Auth

// A Client represents a client connection to an SMTP server.
type Client struct{}

  // Text is the textproto.Conn used by the Client. It is exported to allow for clients to add extensions.
  Text *textproto.Conn

  // Close closes the connection.
  func (v Client) Close() error

  // Hello sends a HELO or EHLO to the server as the given host name. Calling this method is only necessary if the client needs control over the host name used. The client will introduce itself as "localhost" automatically otherwise. If Hello is called, it must be called before any of the other methods.
  func (v Client) Hello(localName string) error

  // StartTLS sends the STARTTLS command and encrypts all further communication. Only servers that advertise the STARTTLS extension support this function.
  func (v Client) StartTLS(config *tls.Config) error

  // TLSConnectionState returns the client's TLS connection state. The return values are their zero values if [Client.StartTLS] did not succeed.
  func (v Client) TLSConnectionState() (state tls.ConnectionState, ok bool)

  // Verify checks the validity of an email address on the server. If Verify returns nil, the address is valid. A non-nil return does not necessarily indicate an invalid address. Many servers will not verify addresses for security reasons.
  func (v Client) Verify(addr string) error

  // Auth authenticates a client using the provided authentication mechanism. A failed authentication closes the connection. Only servers that advertise the AUTH extension support this function.
  func (v Client) Auth(a Auth) error

  // Mail issues a MAIL command to the server using the provided email address. If the server supports the 8BITMIME extension, Mail adds the BODY=8BITMIME parameter. If the server supports the SMTPUTF8 extension, Mail adds the SMTPUTF8 parameter. This initiates a mail transaction and is followed by one or more [Client.Rcpt] calls.
  func (v Client) Mail(from string) error

  // Rcpt issues a RCPT command to the server using the provided email address. A call to Rcpt must be preceded by a call to [Client.Mail] and may be followed by a [Client.Data] call or another Rcpt call.
  func (v Client) Rcpt(to string) error

  // Data issues a DATA command to the server and returns a writer that can be used to write the mail headers and body. The caller should close the writer before calling any more methods on c. A call to Data must be preceded by one or more calls to [Client.Rcpt].
  func (v Client) Data() (io.WriteCloser, error)

  // Extension reports whether an extension is support by the server. The extension name is case-insensitive. If the extension is supported, Extension also returns a string that contains any parameters the server specifies for the extension.
  func (v Client) Extension(ext string) (bool, string)

  // Reset sends the RSET command to the server, aborting the current mail transaction.
  func (v Client) Reset() error

  // Noop sends the NOOP command to the server. It does nothing but check that the connection to the server is okay.
  func (v Client) Noop() error

  // Quit sends the QUIT command and closes the connection to the server.
  func (v Client) Quit() error

// Dial returns a new [Client] connected to an SMTP server at addr. The addr must include a port, as in "mail.example.com:smtp".
func Dial(addr string) (*Client, error)

// NewClient returns a new [Client] using an existing connection and host as a server name to be used when authenticating.
func NewClient(conn net.Conn, host string) (*Client, error)

// SendMail connects to the server at addr, switches to TLS if possible, authenticates with the optional mechanism a if possible, and then sends an email from address from, to addresses to, with message msg. The addr must include a port, as in "mail.example.com:smtp".
func SendMail(addr string, a Auth, from string, to []string, msg []byte) error
