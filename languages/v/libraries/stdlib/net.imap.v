// Use `import net.imap` for imap support. The module provides `AuthMethod`, `Status`, `new_client` and `parse_seq_set`.
module imap

  // The port a server listens on depends on whether TLS is negotiated up front.
  pub const default_port

  // Use `imap.default_ssl_port` for the declared value `993`.
  pub const default_ssl_port

  // AuthMethod selects how new_client authenticates configured credentials.
  pub enum AuthMethod

  // Status is the outcome a tagged completion reports.
  pub enum Status

  // addr renders the address as `someone@example.com`, and is empty for the
  // markers that open and close a group.
  pub fn (s Address) addr() string

  // mime_type renders the pair as it appears in a Content-Type header.
  pub fn (s BodyStructure) mime_type() string

  // append adds a message to a mailbox, which is how a sent message is filed
  // into a Sent folder or a draft is saved.
  //
  // `flags` are set on the new message, commonly `\Seen` for a message the user
  // has already read. `stamp` becomes its internal date; pass the zero time to
  // let the server use the moment of delivery.
  pub fn (s Client) append(mailbox string, flags []string, stamp time.Time, body []u8) !

  // capability returns the extensions the server advertises.
  pub fn (s Client) capability() ![]string

  // check asks the server to bring its own housekeeping up to date. It is not a
  // NOOP: it may take real time, and it is the right thing to call before a long
  // idle period.
  pub fn (s Client) check() !

  // close logs out and tears down the connection. It is safe to call on a
  // session that is already closed.
  pub fn (s Client) close() !

  // close_mailbox leaves the selected mailbox, silently expunging any message
  // flagged `\Deleted` on the way out.
  pub fn (s Client) close_mailbox() !

  // command sends one command with a fresh tag and returns the completion text,
  // so that a caller can reach an extension this module does not wrap. The tag
  // is added here; pass the command without one.
  pub fn (s Client) command(cmd string) !string

  // connect opens the transport and reads the server greeting, without logging
  // in. `new_client` calls it; call it directly only to drive a session by hand.
  pub fn (s Client) connect() !

  // copy copies messages into another mailbox, leaving the originals in place.
  pub fn (s Client) copy(set SeqSet, dest string) !

  // create_mailbox creates a mailbox.
  pub fn (s Client) create_mailbox(name string) !

  // delete_mailbox deletes a mailbox and everything in it.
  pub fn (s Client) delete_mailbox(name string) !

  // examine_mailbox opens a mailbox read-only. It behaves like
  // `select_mailbox`, except that nothing the session does marks messages as
  // seen or otherwise alters the mailbox.
  pub fn (s Client) examine_mailbox(name string) !Mailbox

  // expunge permanently removes every message flagged `\Deleted` from the
  // selected mailbox, and returns the sequence numbers the server reported as
  // removed.
  //
  // The numbers are reported one at a time, each already renumbered by the
  // removals before it, which is why the same number can appear twice.
  pub fn (s Client) expunge() ![]u32

  // fetch retrieves `items` for each message in `set`.
  //
  // `items` is an IMAP fetch specification. `BODY.PEEK[]` takes the whole
  // message without marking it read, `BODY.PEEK[HEADER]` takes just the
  // headers, and `(UID FLAGS ENVELOPE)` takes metadata alone.
  pub fn (s Client) fetch(set SeqSet, items string) ![]Message

  // list_mailboxes returns the mailboxes matching `pattern` below `reference`.
  //
  // The usual call is `list_mailboxes('', '*')`, which lists everything the
  // account can see. `%` matches within one level of the hierarchy where `*`
  // crosses levels.
  pub fn (s Client) list_mailboxes(reference string, pattern string) ![]MailboxInfo

  // list_subscribed returns the subscribed mailboxes matching `pattern`, which
  // is the set a mail client would show by default.
  pub fn (s Client) list_subscribed(reference string, pattern string) ![]MailboxInfo

  // login authenticates with the LOGIN command, and does nothing when no
  // username was configured.
  pub fn (s Client) login() !

  // login_plain authenticates with the SASL PLAIN mechanism instead, which some
  // servers require and others prefer.
  pub fn (s Client) login_plain() !

  // logout ends the session politely, giving the server the chance to close the
  // connection itself.
  pub fn (s Client) logout() !

  // mark_deleted flags messages for deletion. They go on being readable until
  // `expunge` runs.
  pub fn (s Client) mark_deleted(set SeqSet) !

  // mark_seen flags messages as read.
  pub fn (s Client) mark_seen(set SeqSet) !

  // move moves messages into another mailbox in one step (RFC 6851), which a
  // copy followed by a delete cannot do without a window where the message
  // exists twice or not at all.
  //
  // It needs the MOVE capability; check `supports('MOVE')` first when the server
  // is not known.
  pub fn (s Client) move(set SeqSet, dest string) !

  // noop asks the server for nothing. It keeps the connection alive, and gives
  // the server the chance to report anything that changed in the mailbox.
  pub fn (s Client) noop() !

  // rename_mailbox renames a mailbox, along with everything below it in the
  // hierarchy.
  pub fn (s Client) rename_mailbox(from string, to string) !

  // search returns the sequence numbers of the messages in the selected mailbox
  // matching `criteria`, which is an IMAP search key such as `UNSEEN`,
  // `FROM "someone@example.com"` or `SINCE 1-Jan-2026`.
  pub fn (s Client) search(criteria string) !SeqSet

  // select_mailbox opens a mailbox for reading and writing, and returns its
  // state. Later fetches, searches and stores act on it.
  pub fn (s Client) select_mailbox(name string) !Mailbox

  // status reports on a mailbox without selecting it, which is how a client
  // polls for new mail while working in another mailbox.
  //
  // `items` names what to ask for: MESSAGES, RECENT, UIDNEXT, UIDVALIDITY and
  // UNSEEN.
  pub fn (s Client) status(name string, items []string) !MailboxStatus

  // store changes the flags of the messages in `set`, and returns what the
  // server reports the new flags to be.
  //
  // `action` is `+FLAGS` to add, `-FLAGS` to remove, or `FLAGS` to replace.
  // Appending `.SILENT` tells the server not to echo the result back, in which
  // case the returned list is empty.
  pub fn (s Client) store(set SeqSet, action string, flags []string) ![]Message

  // subscribe adds a mailbox to the set a client shows by default.
  pub fn (s Client) subscribe(name string) !

  // supports reports whether the server advertises `name`, which is how an
  // optional command should be guarded before it is sent.
  pub fn (s Client) supports(name string) !bool

  // uid_copy behaves like `copy` but addresses messages by UID.
  pub fn (s Client) uid_copy(set SeqSet, dest string) !

  // uid_fetch behaves like `fetch` but addresses messages by UID.
  pub fn (s Client) uid_fetch(set SeqSet, items string) ![]Message

  // uid_move behaves like `move` but addresses messages by UID.
  pub fn (s Client) uid_move(set SeqSet, dest string) !

  // uid_search behaves like `search` but returns UIDs, which stay valid across
  // sessions where sequence numbers do not.
  pub fn (s Client) uid_search(criteria string) !SeqSet

  // uid_store behaves like `store` but addresses messages by UID.
  pub fn (s Client) uid_store(set SeqSet, action string, flags []string) ![]Message

  // unselect leaves the selected mailbox without expunging anything (RFC 3691),
  // which is what a client wants when the user simply navigated away.
  //
  // It needs the UNSELECT capability.
  pub fn (s Client) unselect() !

  // unsubscribe removes it from that set, without touching the mailbox itself.
  pub fn (s Client) unsubscribe(name string) !

  // body returns the whole message when it was fetched, and the lone section
  // when exactly one was, which is what a fetch of a single section wants.
  //
  // A fetch of several sections has no one answer, so it gives back nothing;
  // read `sections` directly in that case.
  pub fn (s Message) body() string

  // str renders one range, collapsing `n:n` back to `n`.
  pub fn (s SeqRange) str() string

  // add inserts one number.
  pub fn (s SeqSet) add(n u32)

  // add_range inserts a range, in either order.
  pub fn (s SeqSet) add_range(start u32, stop u32)

  // contains reports whether `n` is named by the set. It answers for a concrete
  // number; `*` is not resolvable without knowing the mailbox.
  pub fn (s SeqSet) contains(n u32) bool

  // is_empty reports whether the set names nothing, in which case no command
  // should be sent at all.
  pub fn (s SeqSet) is_empty() bool

  // len is the number of ranges the set is stored as, not the number of messages
  // it names.
  pub fn (s SeqSet) len() int

  // numbers expands the set. It fails on a set holding `*`, whose end is only
  // known to the server.
  pub fn (s SeqSet) numbers() ![]u32

  // str renders the set as a server reads it.
  pub fn (s SeqSet) str() string

  // new_client opens a session, greets the server, upgrades the connection if
  // asked to, and logs in.
  pub fn new_client(config Config) !&Client

  // parse_seq_set reads a set back from its wire form, such as `2,4:7,9:*`.
  pub fn parse_seq_set(s string) !SeqSet

  // seq_all is the set every message in the mailbox belongs to, `1:*`.
  pub fn seq_all() SeqSet

  // seq_range builds a set holding the single range `start:stop`.
  pub fn seq_range(start u32, stop u32) SeqSet

  // seq_set builds a set from a list of numbers.
  pub fn seq_set(numbers []u32) SeqSet

  // utf7_decode reads a mailbox name back out of modified UTF-7.
  //
  // Bytes above US-ASCII are passed through as they are: some servers send raw
  // UTF-8 despite the convention, and refusing it would hide their mailboxes.
  pub fn utf7_decode(s string) !string

  // utf7_encode renders a mailbox name in modified UTF-7.
  pub fn utf7_encode(s string) string

  // Address is one sender or recipient, as an envelope carries it. `name` is
  // the display name, empty when the message gave none.
  pub struct Address {
  pub:

    // host is the part after the `@`.
    host string

    // mailbox is the part before the `@`, or the group name when `host` is
    // empty and this address opens a group.
    mailbox string
    // Name identifying the `Address` entry in `net.imap`. Address is one sender or recipient, as an envelope carries it. `name` is the display name, empty when the message gave none.
    name string
  }

  // BodyStructure describes one MIME part. A multipart has `parts` filled in and
  // a media type of `multipart`. A `message/rfc822` part retains the attached
  // message's envelope and MIME tree in `message_envelope` and
  // `message_structure`.
  pub struct BodyStructure {
  pub:
    // Description of `BodyStructure`. BodyStructure describes one MIME part. A multipart has `parts` filled in and a media type of `multipart`.
    description string
    // Encoding of `BodyStructure`. BodyStructure describes one MIME part. A multipart has `parts` filled in and a media type of `multipart`.
    encoding string
    // Identifier used to distinguish this `BodyStructure` from other entries. BodyStructure describes one MIME part. A multipart has `parts` filled in and a media type of `multipart`.
    id string
    // Lines of `BodyStructure`. BodyStructure describes one MIME part. A multipart has `parts` filled in and a media type of `multipart`.
    lines u32
    // Media subtype of `BodyStructure`. Used by `mime_type()`.
    media_subtype string
    // Media type of `BodyStructure`. Example initializer: `media_type: 'multipart'`. Used by `mime_type()`.
    media_type string
    // Message envelope of `BodyStructure`. Match the option or use `or { ... }` when the field is absent.
    message_envelope ?Envelope
    // Message structure of `BodyStructure`. Match the option or use `or { ... }` when the field is absent.
    message_structure ?&BodyStructure
    // Params of `BodyStructure`. Look up individual entries by key or iterate over key-value pairs.
    params map[string]string
    // Parts of `BodyStructure`. Iterate over `obj.parts` or inspect `obj.parts.len` before indexing.
    parts []BodyStructure

    // size is the part's length in octets, and `lines` its line count for a
    // text part.
    size u32
  }

  // Client is a connection to an IMAP server.
  pub struct Client {
  pub:
    // Flag indicating encrypted for `Client`. Returned by `imap.new_client()`.
    encrypted bool

    // exists and recent track the counts the server reports, which it may do
    // during any command as messages arrive or are removed by another client.
    exists u32
    // Whether `Client` is open. Used by `connect()` and `logout()`.
    is_open bool
    // Recent of `Client`. Returned by `imap.new_client()`.
    recent u32

    // selected names the mailbox the session is working in, and is empty when
    // none has been selected.
    selected string
  }

  // Config holds the settings used to open a session.
  //
  // Leave `port` unset to take 993 when `ssl` is true and 143 otherwise. Set
  // `ssl` for a connection encrypted from the first byte, or `starttls` to
  // upgrade a plain connection once it is open. The two are mutually exclusive.
  // TLS certificates are validated by default. A TLS connection with validation
  // enabled requires `verify` to name a PEM CA bundle; set
  // `in_memory_verification` when it contains the PEM data itself. `cert` and
  // `cert_key` configure a client certificate when the server requires one.
  // Credentials are refused on an unencrypted connection unless
  // `allow_insecure_auth` is explicitly set.
  pub struct Config {
  pub:
    // Controls allow insecure auth for `Config`. Example initializer: `allow_insecure_auth: true`. Used by `new_client()`.
    allow_insecure_auth bool
    // Set auth method when constructing `Config`. Pass to `imap.new_client()`.
    auth_method AuthMethod
    // Set cert when constructing `Config`. Pass to `imap.new_client()`.
    cert string
    // Set cert key when constructing `Config`. Pass to `imap.new_client()`.
    cert_key string
    // Controls in memory verification for `Config`. Pass to `imap.new_client()`.
    in_memory_verification bool
    // Set password when constructing `Config`. Example initializer: `password: 'wrong'`.
    password string
    // Transport port number for `Config`. Example initializer: `port: 1143`.
    port int
    // Set server when constructing `Config`. Pass to `imap.new_client()`.
    server string
    // Controls SSL for `Config`. Example initializer: `ssl: true`. Used by `new_client()`.
    ssl bool
    // Controls starttls for `Config`. Used by `new_client()`.
    starttls bool
    // Maximum wait before the operation times out for `Config`. Pass to `imap.new_client()`.
    timeout time.Duration
    // Set username when constructing `Config`. Example initializer: `username: 'bob'`. Used by `new_client()`.
    username string

    // Defaults to `true` when omitted from the `Config` initializer.
    validate bool
    // Set verify when constructing `Config`. Used by `new_client()`.
    verify string
  }

  // Envelope is the parsed header of a message, which a server can produce
  // without the client fetching and parsing the header itself.
  pub struct Envelope {
  pub:
    // Bcc of `Envelope`. Iterate over `obj.bcc` or inspect `obj.bcc.len` before indexing.
    bcc []Address
    // Cc of `Envelope`. Iterate over `obj.cc` or inspect `obj.cc.len` before indexing.
    cc []Address
    // Date of `Envelope`. Envelope is the parsed header of a message, which a server can produce without the client fetching and parsing the header itself.
    date string
    // From of `Envelope`. Iterate over `obj.from` or inspect `obj.from.len` before indexing.
    from []Address
    // In reply to of `Envelope`. Envelope is the parsed header of a message, which a server can produce without the client fetching and parsing the header itself.
    in_reply_to string
    // Message ID of `Envelope`. Envelope is the parsed header of a message, which a server can produce without the client fetching and parsing the header itself.
    message_id string
    // Reply to of `Envelope`. Iterate over `obj.reply_to` or inspect `obj.reply_to.len` before indexing.
    reply_to []Address
    // Sender of `Envelope`. Iterate over `obj.sender` or inspect `obj.sender.len` before indexing.
    sender []Address
    // Subject of `Envelope`. Envelope is the parsed header of a message, which a server can produce without the client fetching and parsing the header itself.
    subject string
    // To of `Envelope`. Iterate over `obj.to` or inspect `obj.to.len` before indexing.
    to []Address
  }

  // Mailbox is the state of a mailbox at the moment it was selected.
  pub struct Mailbox {
  pub:

    // exists is the number of messages in the mailbox.
    exists u32

    // flags are the flags this mailbox can hold.
    flags []string
    // Name identifying the `Mailbox` entry in `net.imap`. Returned by `imap.Client.examine_mailbox()` and `imap.Client.select_mailbox()`.
    name string

    // permanent_flags are the ones a STORE can make stick. A `\*` among them
    // means the mailbox accepts new keywords.
    permanent_flags []string

    // read_only is true for a mailbox opened with `examine`, and also for one
    // opened with `select` that the server would only give out read-only.
    read_only bool

    // recent is how many of them arrived since the last session looked.
    recent u32

    // uid_next is the UID the next arriving message is expected to take.
    uid_next u32

    // uid_validity changes when the server can no longer promise that UIDs
    // from an earlier session still name the same messages.
    uid_validity u32

    // unseen is the sequence number of the first unread message, zero when the
    // server did not report one.
    unseen u32
  }

  // MailboxInfo is one entry of a mailbox listing.
  pub struct MailboxInfo {
  pub:

    // attributes are the server's notes about the mailbox, such as `\Noselect`
    // for a name that only exists to hold children.
    attributes []string

    // delimiter separates the levels of a hierarchical name, and is empty when
    // the server presents a flat namespace.
    delimiter string
    // Name identifying the `MailboxInfo` entry in `net.imap`. Returned by `imap.Client.list_mailboxes()` and `imap.Client.list_subscribed()`.
    name string
  }

  // MailboxStatus is what STATUS reports about a mailbox without selecting it.
  pub struct MailboxStatus {
  pub:
    // Messages of `MailboxStatus`. Returned by `imap.Client.status()`.
    messages u32
    // Name identifying the `MailboxStatus` entry in `net.imap`. Returned by `imap.Client.status()`.
    name string
    // Recent of `MailboxStatus`. Returned by `imap.Client.status()`.
    recent u32
    // Uid next of `MailboxStatus`. Returned by `imap.Client.status()`.
    uid_next u32
    // Uid validity of `MailboxStatus`. Returned by `imap.Client.status()`.
    uid_validity u32
    // Unseen of `MailboxStatus`. Returned by `imap.Client.status()`.
    unseen u32
  }

  // Message is one fetched message, holding whatever the fetch asked for.
  //
  // `seq` is its sequence number in the selected mailbox and is always set. The
  // rest is filled in only when the fetch requested it.
  pub struct Message {
  pub:
    // Envelope of `Message`. Match the option or use `or { ... }` when the field is absent.
    envelope ?Envelope
    // Flags of `Message`. Iterate over `obj.flags` or inspect `obj.flags.len` before indexing.
    flags []string

    // internal_date is when the server took delivery, which is not the Date
    // header and does not change when a message is copied.
    internal_date time.Time

    // sections holds every body section the fetch asked for, keyed by the
    // specification the server echoed back: `BODY[]` for the whole message,
    // `BODY[HEADER]` for the header block, `BODY[1.2]` for one MIME part.
    sections map[string]string
    // Seq of `Message`. Returned by `imap.Client.fetch()` and `imap.Client.store()`.
    seq u32

    // size is what RFC822.SIZE reported.
    size u32
    // Structure of `Message`. Match the option or use `or { ... }` when the field is absent.
    structure ?BodyStructure
    // Uid of `Message`. Returned by `imap.Client.fetch()` and `imap.Client.store()`.
    uid u32
  }

  // SeqRange is one number or one range of them. A single number has `start`
  // equal to `stop`. A `stop` of zero means `*`, so `{5, 0}` reads `5:*` and
  // `{0, 0}` reads `*`.
  pub struct SeqRange {
  pub:
    // Starting position of the span described by `SeqRange`. Used by `str()`.
    start u32
    // Stop of `SeqRange`. Used by `str()`.
    stop u32
  }

  // SeqSet is a set of message numbers, held as ranges that are kept sorted and
  // merged so that the rendered form stays short.
  pub struct SeqSet {
  pub:
    // Ranges of `SeqSet`. Used by `len()` and `is_empty()`.
    ranges []SeqRange
  }
