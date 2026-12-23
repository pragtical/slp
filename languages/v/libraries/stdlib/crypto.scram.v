// `crypto.scram` implements the Salted Challenge Response Authentication Mechanism (SCRAM) family of SASL mechanisms: `SCRAM-SHA-1` (RFC 5802), `SCRAM-SHA-256` (RFC 7677) and `SCRAM-SHA-512`, with and without channel binding.
module scram

  // default_iterations is the iteration count used by `new_credentials` when
  // the caller does not pick one. RFC 7677 §4 gives 4096 as the floor; this
  // module defaults an order of magnitude above it. Derivation typically takes
  // tens of milliseconds on contemporary desktop CPUs; benchmark the target
  // deployment when sizing authentication capacity.
  pub const default_iterations

  // default_max_iterations is the largest PBKDF2 iteration count a client
  // accepts from a server unless `ClientConfig.max_iterations` says otherwise.
  // The count is a number a server picks, and deriving the salted password
  // happens before anything about that server has been authenticated, so
  // without a ceiling a hostile endpoint turns a few bytes of
  // server-first-message into unbounded work on the client: at the 999999999
  // the grammar allows, that is tens of minutes of CPU per connection. 2^20 is
  // three orders of magnitude above what deployments use in practice.
  pub const default_max_iterations

  // default_min_iterations is the smallest PBKDF2 iteration count a client
  // accepts from a server unless `ClientConfig.min_iterations` says otherwise.
  // RFC 7677 §4 requires clients to reject anything below 4096, because a low
  // count makes an offline attack on an intercepted exchange cheap.
  pub const default_min_iterations

  // default_salt_size is the number of random bytes `new_credentials` uses for
  // a salt, matching the 16 octets recommended by RFC 5802 §5.1.
  pub const default_salt_size

  // ChannelBindingMode says how an exchange relates to the TLS channel
  // underneath it, and becomes the GS2 `cbind-flag` on the wire. The
  // distinction between `.not_supported` and `.unsupported_by_server` is not
  // cosmetic: it is what lets a server detect an attacker stripping the
  // `-PLUS` mechanisms from its advertised list.
  pub enum ChannelBindingMode

  // Mechanism selects the hash function of a SCRAM exchange, which is the only
  // thing that varies between the members of the SCRAM family.
  pub enum Mechanism

  // msg formats an AuthenticationFailed for `IError.msg()`.
  pub fn (s AuthenticationFailed) msg() string

  // done reports whether the exchange finished successfully, which is only true
  // once `verify` has accepted the server-final-message.
  pub fn (s Client) done() bool

  // final consumes the server-first-message and returns the
  // client-final-message, which carries the proof that this client knows the
  // password. The server's salt and iteration count are validated here, so a
  // server can neither weaken the exchange by asking for a trivial amount of
  // work, nor stall this client by asking for an absurd amount of it.
  pub fn (s Client) final(server_first string) !string

  // first returns the client-first-message to send to the server. It carries no
  // secret, only the user name and the client nonce.
  pub fn (s Client) first() !string

  // mechanism_name returns the SASL mechanism name to announce to the server,
  // which is the `-PLUS` spelling when channel binding is in use.
  pub fn (s Client) mechanism_name() string

  // str renders a Client without its secrets. The password and the derived
  // keys are deliberately left out: V formats structs automatically, so a
  // `println(client)` while debugging would otherwise write the password to
  // wherever the logs go.
  pub fn (s Client) str() string

  // verify checks the server-final-message. It returns without a value when the
  // server proved that it holds the credentials for this user, which is the
  // point at which the connection may be trusted. A `ServerError` means the
  // server refused the exchange; an `AuthenticationFailed` means it answered
  // but could not sign the exchange, so it is not the server it claims to be.
  pub fn (s Client) verify(server_final string) !

  // encode renders the credentials in this one-line storage format:
  //
  // ```
  // <mechanism> "$" <iterations> ":" <salt> "$" <stored key> ":" <server key>
  // ```
  //
  // with the three binary fields in base64. For `.sha1`, this is the RFC 5803
  // `authPassword` scheme laid out in the syntax of RFC 3112 §2 and can
  // interoperate with LDAP implementations of that RFC. For `.sha256`, it is
  // the format PostgreSQL keeps in `pg_authid.rolpassword`. PostgreSQL does not
  // accept the `.sha1` or `.sha512` records, and RFC 5803 does not define the
  // `.sha256` or `.sha512` records for LDAP.
  //
  // The result is a secret: `server_key` lets its holder impersonate the
  // server to any client of this user.
  //
  // Example:
  // ```v
  // credentials := scram.derive_credentials(.sha256, 'pencil', 'saltsaltsaltsalt'.bytes(),
  // 	4096)!
  // encoded := credentials.encode()
  // assert encoded.starts_with('SCRAM-SHA-256\$4096:')
  // assert scram.parse_credentials(encoded)!.stored_key == credentials.stored_key
  // ```
  pub fn (s Credentials) encode() string

  // str renders Credentials without their key material. `stored_key` and
  // `server_key` are secrets — `server_key` in particular lets its holder
  // impersonate the server — and V formats structs automatically, so the
  // default rendering would leak them into any log that prints a record.
  pub fn (s Credentials) str() string

  // msg formats a MalformedMessage for `IError.msg()`.
  pub fn (s MalformedMessage) msg() string

  // name returns the IANA SASL mechanism name, such as `SCRAM-SHA-256`.
  pub fn (s Mechanism) name() string

  // name_plus returns the channel binding spelling of the mechanism name, such
  // as `SCRAM-SHA-256-PLUS`. Advertise this name when the exchange is bound to
  // the underlying TLS channel, i.e. when `ChannelBinding.mode` is `.required`.
  pub fn (s Mechanism) name_plus() string

  // size returns the digest length of the mechanism in bytes, which is also the
  // length of every key and proof it produces.
  pub fn (s Mechanism) size() int

  // authzid returns the authorization identity the client asked for, unescaped
  // and prepared by `ServerConfig.prepare_authzid`, or an empty string when it
  // did not ask for one. Authorizing it is the application's job: SCRAM only
  // proves who the client is, never what it may act as.
  pub fn (s Server) authzid() string

  // done reports whether the exchange finished successfully.
  pub fn (s Server) done() bool

  // final consumes the client-final-message, checks the client's proof and
  // returns the server-final-message. An `AuthenticationFailed` here means a
  // wrong password; answer the client with
  // `server_error_message('invalid-proof')` rather than closing silently, so
  // that it can tell a refusal from a broken connection.
  pub fn (s Server) final(client_final string) !string

  // first consumes the client-first-message and returns the
  // server-first-message, which carries the user's salt, the iteration count
  // and the combined nonce.
  pub fn (s Server) first(client_first string) !string

  // mechanism_name returns the SASL mechanism name this server implements,
  // which is the `-PLUS` spelling when it requires channel binding.
  pub fn (s Server) mechanism_name() string

  // str renders a Server without its secrets, for the same reason as
  // `Client.str`: the credentials it holds must not reach a log through an
  // incidental `println`.
  pub fn (s Server) str() string

  // username returns the authentication identity the client sent, unescaped and prepared.
  // It is only meaningful once `first` has returned, and only trustworthy once
  // `final` has succeeded.
  pub fn (s Server) username() string

  // msg formats a ServerError for `IError.msg()`.
  pub fn (s ServerError) msg() string

  // msg formats an UnsupportedMechanism for `IError.msg()`.
  pub fn (s UnsupportedMechanism) msg() string

  // derive_credentials computes the credentials a server stores for `password`,
  // using a salt and iteration count the caller chooses. Use it when you need
  // to reproduce an existing record; prefer `new_credentials` for a fresh user,
  // as it picks a random salt for you.
  //
  // Prepare and validate the password before calling: SASLprep for `.sha1`,
  // PRECIS OpaqueString for `.sha256`, and the profile agreed with the peer for
  // `.sha512`. This function hashes the supplied bytes unchanged.
  pub fn derive_credentials(mechanism Mechanism, password string, salt []u8, iterations int) !Credentials

  // mechanism_from_name maps an IANA SASL mechanism name to a `Mechanism`.
  // Both spellings are accepted, so `SCRAM-SHA-256` and `SCRAM-SHA-256-PLUS`
  // both return `.sha256`; whether channel binding is in use is carried by
  // `ChannelBinding`, not by the mechanism. Use it to pick a mechanism from the
  // list a server advertises.
  pub fn mechanism_from_name(name string) !Mechanism

  // new_client creates a client for one SCRAM exchange.
  //
  // Example:
  // ```v
  // mut client := scram.new_client(username: 'user', password: 'pencil')!
  // assert client.mechanism_name() == 'SCRAM-SHA-256'
  // ```
  pub fn new_client(config ClientConfig) !&Client

  // new_credentials derives the credentials a server stores for a new user,
  // with a freshly generated random salt of `default_salt_size` bytes and
  // `default_iterations` iterations.
  //
  // Prepare and validate the password before calling: SASLprep for `.sha1`,
  // PRECIS OpaqueString for `.sha256`, and the profile agreed with the peer for
  // `.sha512`. This function hashes the supplied bytes unchanged.
  //
  // Example:
  // ```v
  // credentials := scram.new_credentials(.sha256, 'pencil')!
  // assert credentials.salt.len == scram.default_salt_size
  // assert credentials.iterations == scram.default_iterations
  // ```
  pub fn new_credentials(mechanism Mechanism, password string) !Credentials

  // new_server creates a server for one SCRAM exchange.
  //
  // Example:
  // ```v
  // creds := scram.new_credentials(.sha256, 'pencil')!
  // mut server := scram.new_server(lookup: fn [creds] (username string) !scram.Credentials {
  // 	return creds
  // })!
  // assert server.mechanism_name() == 'SCRAM-SHA-256'
  // ```
  pub fn new_server(config ServerConfig) !&Server

  // parse_credentials reads back what `Credentials.encode` wrote, including
  // RFC 5803 SCRAM-SHA-1 records and PostgreSQL SCRAM-SHA-256 records. Every
  // field is validated, including the key lengths against the mechanism, so a
  // truncated or hand-edited record is rejected rather than silently producing
  // an account nobody can log into.
  pub fn parse_credentials(encoded string) !Credentials

  // server_error_message renders a server-final-message that refuses the
  // exchange, as defined by RFC 5802 §7. Common codes are `invalid-proof`,
  // `unknown-user` and `invalid-encoding`; a client surfaces the value as a
  // `ServerError`.
  pub fn server_error_message(code string) string

  // AuthenticationFailed means the exchange was well formed but the peer did
  // not prove what it claimed. On the server that means a wrong password; on
  // the client it means the server could not sign the exchange, so it does not
  // hold the credentials it should — treat the connection as hostile rather
  // than retrying.
  //
  // It is deliberately not split into finer variants: telling a caller *why*
  // authentication failed is exactly the information an attacker wants.
  pub struct AuthenticationFailed {
  pub:

    // reason is a short diagnostic for logs. Do not relay it to a remote peer.
    reason string
  }

  // ChannelBinding describes the channel binding of an exchange. The default
  // value means no channel binding, which is what a client without access to
  // its TLS layer should use.
  //
  // This module never derives binding data itself: `data` comes from the TLS
  // stack, and the caller passes it in. For `tls-server-end-point` (RFC 5929)
  // it is the hash of the server certificate; for `tls-exporter` (RFC 9266) it
  // is a TLS exporter output.
  pub struct ChannelBinding {
  pub:

    // data is the binding data from the TLS layer. Required when `mode` is
    // `.required` — an empty value is refused rather than producing a `-PLUS`
    // exchange that binds nothing — and ignored otherwise.
    data []u8

    // mode selects the GS2 `cbind-flag`.
    mode ChannelBindingMode

    // name is the channel binding type, e.g. `tls-server-end-point`. Required
    // when `mode` is `.required`, ignored otherwise.
    name string
  }

  // Client drives the client side of one SCRAM exchange. Create it with
  // `new_client`, then call `first`, `final` and `verify` in that order. It
  // holds the password for the duration of the exchange and is not safe to
  // share between threads.
  pub struct Client {
  }

  // ClientConfig configures one client-side exchange. Only `username` and
  // `password` are mandatory; the defaults give an RFC 7677 compliant
  // `SCRAM-SHA-256` client without channel binding.
  pub struct ClientConfig {
  pub:

    // authzid is the authorization identity, when it differs from `username`.
    // Prepare it with the application protocol's profile before passing it.
    // Leave it empty in the common case where a user authenticates as itself.
    authzid string

    // channel_binding binds the exchange to the TLS channel underneath it.
    channel_binding ChannelBinding

    // max_iterations is the largest iteration count accepted from the server.
    // Raising it lets a hostile server spend more of this client's CPU on a
    // single message; see `default_max_iterations`.
    max_iterations int

    // mechanism selects the hash. Prefer the default over `.sha1`, which
    // survives only for servers that offer nothing better.
    mechanism Mechanism

    // min_iterations is the smallest iteration count accepted from the server.
    // Lowering it below `default_min_iterations` weakens the protection an
    // intercepted exchange gets against an offline attack.
    min_iterations int

    // nonce overrides the generated client nonce. Leave it empty outside of
    // tests: a nonce that repeats across exchanges destroys replay protection.
    nonce string

    // password is the secret. Prepare and validate it before passing it:
    // SASLprep for `.sha1`, PRECIS OpaqueString for `.sha256`, and the profile
    // agreed with the peer for `.sha512`. The module hashes its bytes unchanged.
    // It is required so an exchange is never attempted with an empty password
    // by accident.
    password string

    // username is the authentication identity. Apply SASLprep (RFC 4013) before
    // passing every value, including ASCII input. This module validates UTF-8
    // and NUL but does not normalize the value. Commas and equals signs are
    // escaped on the wire.
    username string
  }

  // Credentials is what a SCRAM server stores for one user. It is derived from
  // the password but does not allow recovering it, and `stored_key` alone is
  // not enough to authenticate as the user — that is the whole point of the
  // mechanism. `server_key`, on the other hand, does let its holder impersonate
  // the *server*, so it deserves the same protection as any secret.
  pub struct Credentials {
  pub:

    // iterations is the PBKDF2 iteration count used to derive the keys.
    iterations int

    // mechanism is the hash the keys below were derived with. Credentials are
    // not interchangeable between mechanisms.
    mechanism Mechanism

    // salt is the per-user random salt, sent to the client in cleartext.
    salt []u8

    // server_key is `HMAC(SaltedPassword, "Server Key")`, used to sign the
    // server-final-message so the client can authenticate the server.
    server_key []u8

    // stored_key is `H(HMAC(SaltedPassword, "Client Key"))`, used to check the
    // proof a client sends.
    stored_key []u8
  }

  // MalformedMessage means the bytes received do not form a valid SCRAM
  // message. This is a permanent error: retrying will not help, and it usually
  // points at a peer that speaks a different protocol or a corrupted transport.
  pub struct MalformedMessage {
  pub:

    // reason names the check that failed.
    reason string
  }

  // Server drives the server side of one SCRAM exchange. Create it with
  // `new_server`, then call `first` and `final` in that order. It is not safe
  // to share between threads; use one value per connection.
  pub struct Server {
  }

  // ServerConfig configures one server-side exchange. `lookup` is mandatory:
  // it is how the server obtains the credentials it stored for a user.
  pub struct ServerConfig {
  pub:

    // advertises_plus says whether this server offers a `-PLUS` mechanism at
    // all, which is a different question from what this exchange uses: a
    // server commonly lists both `SCRAM-SHA-256` and `SCRAM-SHA-256-PLUS` and
    // lets the client choose. Set it to true whenever the `-PLUS` name is in
    // the advertised list, including on the exchanges where the client chose
    // the base mechanism — that is precisely where a stripped advertisement
    // has to be detected. `mode: .required` implies it.
    advertises_plus bool

    // channel_binding describes what *this exchange* uses. Set `mode` to
    // `.required` when the client picked the `-PLUS` mechanism, and leave it
    // at the default when it picked the base one.
    channel_binding ChannelBinding

    // lookup returns the credentials stored for `username`, which arrives
    // already unescaped and prepared.
    //
    // Returning an error aborts the exchange before a server challenge exists;
    // report that through the enclosing SASL protocol, not as a SCRAM
    // server-final-message. To avoid revealing which user names exist, RFC 5802
    // §7 suggests returning credentials derived from a server-side secret for
    // unknown users and continuing the exchange. That policy belongs to the
    // application, which is why it lives in this callback.
    lookup fn (username string) !Credentials

    // mechanism selects the hash. It must match the mechanism the credentials
    // returned by `lookup` were derived with.
    mechanism Mechanism

    // nonce overrides the generated server nonce. Leave it empty outside of
    // tests.
    nonce string

    // prepare_authzid applies the application protocol's preparation profile to
    // a requested authorization identity before `authzid()` exposes it. When
    // omitted, only printable ASCII is accepted. The callback is not called when
    // the client sends no authorization identity.
    prepare_authzid fn (authzid string) !string

    // prepare_username applies SASLprep (RFC 4013) to the authentication identity
    // before `lookup`. When omitted, the server accepts only printable ASCII,
    // whose SASLprep form is unchanged; non-ASCII identities require a callback.
    prepare_username fn (username string) !string
  }

  // ServerError carries the `e=` attribute of a server-final-message, which is
  // how a server reports a refusal instead of signing the exchange. RFC 5802
  // §7 defines the values, `invalid-proof` and `unknown-user` being the common
  // ones, but a server may send any valid extension value, so do not assume the
  // set is closed.
  pub struct ServerError {
  pub:

    // code is the `server-error-value` sent by the server, verbatim.
    code string
  }

  // UnsupportedMechanism means a mechanism name is not one this module
  // implements. It is returned by `mechanism_from_name`, typically while
  // picking a mechanism out of the list a server advertises.
  pub struct UnsupportedMechanism {
  pub:

    // name is the mechanism name that was not recognised.
    name string
  }
