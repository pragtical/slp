// Websocket event callbacks have result signatures, such as `fn (mut client websocket.Client, message &websocket.Message) !`. Callbacks that return `void` can also be registered: returning normally is treated as success. The C backend adapts their return value so the listener receives a valid successful result.
module websocket

  // default_max_message_bytes bounds one complete incoming message, including all fragments.
  pub const default_max_message_bytes

  // FrameDecodeKind distinguishes an incomplete frame, an intermediate fragment,
  // a complete message, a control frame, and a terminal protocol error.
  pub enum FrameDecodeKind

  // OPCode represents the supported websocket frame types
  pub enum OPCode

  // State represents the state of the websocket connection.
  pub enum State

  // close closes the websocket connection. A positive code leaves at most 123 bytes for the reason.
  // An oversized reason returns an error and still shuts down, resets, and emits the close event.
  pub fn (s Client) close(code int, message string) !

  // connect connects to remote websocket server
  pub fn (s Client) connect() !

  // connect_with_dialer uses an owned TCP connection supplied by the caller.
  // The dialer must return a connected socket and owns failed candidates. Once
  // returned, this client owns cleanup. TLS and HTTP upgrade use the usual path.
  // Custom dialers provide their own proxy tunneling; ClientOpt.proxy_url is not
  // accepted here to avoid silently bypassing configured proxy behavior.
  pub fn (s Client) connect_with_dialer(dialer fn (string) !&net.TcpConn) !

  // dispose ends a client generation after its reader and writers have joined.
  // Unlike close (which supports reconnect), it also releases the freshly reset
  // TLS context, or the initial context when dialing never produced Client.conn.
  // It is idempotent; this client must not be reconnected after disposal.
  pub fn (s Client) dispose()

  // free handles manual free memory of Client struct
  pub fn (s Client) free()

  // get_state return the current state of the websocket connection
  pub fn (s Client) get_state() State

  // listen listens and processes incoming messages
  pub fn (s Client) listen() !

  // on_close registers a callback on closed socket
  pub fn (s Client) on_close(fun SocketCloseFn)

  // on_close_ref registers a callback on closed socket and provides a reference object
  pub fn (s Client) on_close_ref(fun SocketCloseFn2, ref voidptr)

  // on_error registers a callback on errors
  pub fn (s Client) on_error(fun SocketErrorFn)

  // on_error_ref registers a callback on errors and provides a reference object
  pub fn (s Client) on_error_ref(fun SocketErrorFn2, ref voidptr)

  // on_message registers a callback on new messages
  pub fn (s Client) on_message(fun SocketMessageFn)

  // on_message_ref registers a callback on new messages and provides a reference object
  pub fn (s Client) on_message_ref(fun SocketMessageFn2, ref voidptr)

  // on_open registers a callback on successful opening the websocket
  pub fn (s Client) on_open(fun SocketOpenFn)

  // on_open_ref registers a callback on successful opening the websocket
  // and provides a reference object
  pub fn (s Client) on_open_ref(fun SocketOpenFn2, ref voidptr)

  // parse_frame_header parses next message by decoding the incoming frames
  pub fn (s Client) parse_frame_header() !Frame

  // ping sends ping message to server
  pub fn (s Client) ping() !

  // pong sends pong message to server,
  pub fn (s Client) pong() !

  // read_next_message reads 1 to n frames to compose a message
  pub fn (s Client) read_next_message() !Message

  // reset_state resets the websocket and initialize default settings
  pub fn (s Client) reset_state() !

  // set_state sets current state of the websocket connection
  pub fn (s Client) set_state(state State)

  // validate_client validates client frame rules from RFC6455
  pub fn (s Client) validate_frame(frame &Frame) !

  // write writes a byte array with a websocket message type to the socket.
  // Control frame payloads may contain at most 125 bytes.
  pub fn (s Client) write(bytes []u8, code OPCode) !int

  // write_messages sends complete messages in order with one socket write. It
  // does not wait for more messages or retain caller buffers after returning.
  // The return value includes frame headers, as with write(). A failed write may
  // have sent a prefix; close the connection instead of replaying the batch.
  // Close frames are not accepted; use close() to perform the closing handshake.
  pub fn (s Client) write_messages(messages []Message) !int

  // write_ptr writes payload_len bytes from a pointer with a websocket message type.
  // Control frame payloads larger than 125 bytes are rejected before socket access.
  pub fn (s Client) write_ptr(bytes &u8, payload_len int, code OPCode) !int

  // write_str, writes a string with a websocket texttype to socket
  pub fn (s Client) write_string(str string) !int

  // free handles manual free memory of Message struct
  pub fn (s Message) free()

  // attach reserves capacity synchronously and transfers conn only on success.
  // response is the HTTP 101 response, queued before any WebSocket output.
  // Stop accessing conn after success. A later setup failure invokes on_close.
  pub fn (s Reactor) attach(mut conn net.TcpConn, response string) !&ReactorClient

  // run executes exactly once and releases all descriptors before returning.
  // Monotonic IDs protect descriptor reuse. Reads, frames, and writes have per-turn
  // budgets; partial sends resume at their byte offset. Deadline sweeps are 50 ms.
  pub fn (s Reactor) run() !

  // stop rejects new work immediately and requests a bounded graceful shutdown.
  // It is idempotent and safe from a callback or another thread. Join run after it.
  pub fn (s Reactor) stop()

  // close starts a bounded closing handshake after accepted output. New sends
  // fail once close is accepted. TCP closes after the peer reply or close_timeout.
  pub fn (s ReactorClient) close(code int, reason string) !

  // is_open reports whether the worker has attached the connection and no close
  // has been requested. It is a snapshot, not a delivery guarantee.
  pub fn (s ReactorClient) is_open() bool

  // set_read_timeout changes the connection's read inactivity deadline.
  pub fn (s ReactorClient) set_read_timeout(timeout time.Duration) !

  // write accepts a final text, binary, ping, or pong frame. Control payloads are
  // limited to 125 bytes. Cross-thread payloads are copied before returning.
  pub fn (s ReactorClient) write(payload []u8, opcode OPCode) !int

  // write_string accepts a final text frame. Success means accepted, not delivered.
  pub fn (s ReactorClient) write_string(text string) !int

  // free manages manual free of memory for Server instance
  pub fn (s Server) free()

  // get_ping_interval return the interval that the server will send ping messages to clients
  pub fn (s Server) get_ping_interval() int

  // get_state return current state in a thread safe way
  pub fn (s Server) get_state() State

  // handle_handshake use an existing connection to respond to the handshake for a given key
  pub fn (s Server) handle_handshake(mut conn net.TcpConn, key string) !&ServerClient

  // listen start listen and process to incoming connections from websocket clients
  pub fn (s Server) listen() !

  // on_attached registers a callback after a client has been attached to the
  // server, the handshake response has been written, and callbacks are set up,
  // but before the blocking listen loop begins.
  pub fn (s Server) on_attached(fun ServerAttachedFn)

  // on_attached_ref registers a callback after a client has been attached to the
  // server and provides a reference object.
  pub fn (s Server) on_attached_ref(fun ServerAttachedFn2, ref voidptr)

  // on_close registers a callback on closed socket
  pub fn (s Server) on_close(fun SocketCloseFn)

  // on_close_ref registers a callback on closed socket and provides a reference object
  pub fn (s Server) on_close_ref(fun SocketCloseFn2, ref voidptr)

  // on_connect registers a callback when client connects to the server
  pub fn (s Server) on_connect(fun AcceptClientFn) !

  // on_message registers a callback on new messages
  pub fn (s Server) on_message(fun SocketMessageFn)

  // on_message_ref registers a callback on new messages and provides a reference object
  pub fn (s Server) on_message_ref(fun SocketMessageFn2, ref voidptr)

  // set_ping_interval sets the interval that the server will send ping messages to clients
  pub fn (s Server) set_ping_interval(seconds int)

  // set_state sets current state in a thread safe way
  pub fn (s Server) set_state(state State)

  // decode consumes at most one complete frame. It checks declared lengths before
  // allocation, unmasks complete payloads in place, combines fragments, and checks
  // UTF-8, close payloads, reserved bits/opcodes, and canonical lengths. Incomplete
  // input is not modified. An error is terminal: create a new decoder to reset it.
  pub fn (s ServerFrameDecoder) decode(mut input []u8) DecodedFrame

  // str returns the string representation of the Uri
  pub fn (s Uri) str() string

  // new_client instance a new websocket client
  pub fn new_client(address string, opt ClientOpt) !&Client

  // new_reactor allocates the poller. Call run exactly once, even if stop was
  // requested before startup, then join the worker before discarding the reactor.
  pub fn new_reactor(options ReactorOptions) !&Reactor

  // new_server instance a new websocket server on provided port and route
  pub fn new_server(family net.AddrFamily, port int, route string, opt ServerOpt) &Server

  // Client represents websocket client
  pub struct Client {
  pub:

    // current state of connection
    client_state shared ClientState

    // underlying TCP socket connection
    conn &net.TcpConn

    // headers that will be passed when connecting
    header http.Header

    // unique id of client
    id string

    // true if secure socket is used
    is_ssl bool

    // last time in unix time we got a pong message
    last_pong_ut i64

    // logger used to log messages
    logger &log.Logger

    // size of nounce used for masking
    nonce_size int

    // set to true of callbacks can panic
    panic_on_callback bool
    // Maximum time to wait for a single I/O operation before treating the connection as stalled. Returned by `websocket.new_client()`.
    read_timeout i64

    // name of current resource
    resource_name string

    // uri of current connection
    uri Uri
    // Maximum time to wait for a single I/O operation before treating the connection as stalled. Returned by `websocket.new_client()`.
    write_timeout i64
  }
  // Represents client opt in `net.websocket`. Pass to `websocket.new_client()`.
  pub struct ClientOpt {
  pub:
    // Logger referenced by `ClientOpt`. Ensure the referenced value remains valid while this field is in use. Defaults to `default_logger`. Used by `new_client()`.
    logger &log.Logger

    // Maximum incoming message size in bytes, including all fragments.
    max_message_bytes int

    // optional proxy URL used to open the websocket TCP tunnel
    proxy_url string
    // Maximum time to wait for a single I/O operation before treating the connection as stalled. Defaults to `net.infinite_timeout`. Used by `new_client()`.
    read_timeout i64
    // Maximum time to wait for a single I/O operation before treating the connection as stalled. Defaults to `30 * time.second`. Used by `new_client()`.
    write_timeout i64
  }
  // Represents client state in `net.websocket`. Inspect `state` on an instance.
  pub struct ClientState {
  pub:

    // current state of connection
    state State
  }

  // DecodedFrame borrows payload from the input or decoder until the next decode
  // call. consumed bytes may be discarded only after the payload has been used.
  // A failure carries a WebSocket close code and reason, not a consumed payload.
  pub struct DecodedFrame {
  pub:
    // Close code of `DecodedFrame`. Returned by `websocket.ServerFrameDecoder.decode()`.
    close_code int
    // Consumed of `DecodedFrame`. Returned by `websocket.ServerFrameDecoder.decode()`.
    consumed int
    // Kind of `DecodedFrame`. Example initializer: `kind: .failure`.
    kind FrameDecodeKind
    // Opcode of `DecodedFrame`. Defaults to `.continuation`.
    opcode OPCode
    // Data carried after the protocol header for `DecodedFrame`. Iterate over `obj.payload` or inspect `obj.payload.len` before indexing.
    payload []u8
    // Reason of `DecodedFrame`. Returned by `websocket.ServerFrameDecoder.decode()`.
    reason string
  }

  // Message represents a whole message combined from 1 to n frames
  pub struct Message {
  pub:

    // websocket frame type of this message
    opcode OPCode

    // payload of the message
    payload []u8
  }

  // Reactor owns all socket I/O on its run() thread. HTTP validates the upgrade
  // and transfers TCP ownership with attach. Create several reactors for multiple
  // workers. Existing Client and Server APIs keep their execution model.
  pub struct Reactor {
  }

  // ReactorClient is a thread-safe handle. Successful methods accept commands,
  // not delivery receipts. Every successful attach has exactly one on_close,
  // including an asynchronous failure before on_open. Failed attach retains the
  // caller's socket ownership and produces no callbacks.
  pub struct ReactorClient {
  pub:
    // Identifier used to distinguish this `ReactorClient` from other entries. Returned by `websocket.Reactor.attach()`.
    id string
  }

  // ReactorOptions configures an optional Linux plaintext server transport.
  // Callbacks run serially on the owning worker, must not block, and borrow each
  // message payload only until on_message returns. Clone retained payloads.
  pub struct ReactorOptions {
  pub:
    // Set close timeout when constructing `ReactorOptions`. Defaults to `time.second`. Used by `new_reactor()`.
    close_timeout time.Duration

    // Defaults to `256` when omitted from the `ReactorOptions` initializer.
    frames_per_turn int

    // Defaults to `16 * 1024 * 1024` when omitted from the `ReactorOptions` initializer.
    max_command_bytes int

    // Defaults to `8192` when omitted from the `ReactorOptions` initializer.
    max_commands int

    // Defaults to `10000` when omitted from the `ReactorOptions` initializer.
    max_connections int

    // Defaults to `16384` when omitted from the `ReactorOptions` initializer.
    max_message_bytes int

    // Defaults to `2 * 1024 * 1024` when omitted from the `ReactorOptions` initializer.
    max_pending_bytes int

    // Defaults to `64` when omitted from the `ReactorOptions` initializer.
    max_pending_messages int
    // Set on close when constructing `ReactorOptions`. Defaults to `reactor_no_close`.
    on_close fn (mut ReactorClient, int, string, voidptr)
    // Set on message when constructing `ReactorOptions`. Defaults to `reactor_no_message`.
    on_message fn (mut ReactorClient, &Message, voidptr)
    // Set on open when constructing `ReactorOptions`. Defaults to `reactor_no_open`.
    on_open fn (mut ReactorClient, voidptr)
    // Maximum time to wait for a single I/O operation before treating the connection as stalled. Defaults to `5 * time.second`. Used by `new_reactor()`.
    read_timeout time.Duration
    // Set user when constructing `ReactorOptions`. Pass to `websocket.new_reactor()`.
    user voidptr
    // Maximum time to wait for a single I/O operation before treating the connection as stalled. Defaults to `5 * time.second`. Used by `new_reactor()`.
    write_timeout time.Duration
  }

  // Server represents a websocket server connection
  pub struct Server {
  pub:
    // Family of `Server`. Defaults to `.ip`. Used by `listen()`.
    family net.AddrFamily

    // true if secure connection (not supported yet on server)
    is_ssl bool

    // port used as listen to incoming connections
    port int
    // Server state of `Server`. Used by `set_ping_interval()` and `get_ping_interval()`.
    server_state shared ServerState
  }

  // ServerClient represents a connected client
  pub struct ServerClient {
  pub:
    // Client referenced by `ServerClient`. Ensure the referenced value remains valid while this field is in use. Defaults to `unsafe { nil }`.
    client &Client

    // unique key of client
    client_key string

    // resource that the client access
    resource_name string
    // Server referenced by `ServerClient`. Ensure the referenced value remains valid while this field is in use. Defaults to `unsafe { nil }`.
    server &Server
  }

  // ServerFrameDecoder incrementally decodes masked client frames without socket
  // I/O. Keep incomplete input and append more bytes before retrying decode.
  // One instance belongs to one connection and must not be shared concurrently.
  pub struct ServerFrameDecoder {
  pub:

    // Defaults to `16384` when omitted from the `ServerFrameDecoder` initializer.
    max_message_bytes int
  }
  // Represents server opt in `net.websocket`. Pass to `websocket.new_server()`.
  pub struct ServerOpt {
  pub:
    // Logger referenced by `ServerOpt`. Ensure the referenced value remains valid while this field is in use. Defaults to `default_logger`. Used by `new_server()`.
    logger &log.Logger

    // Maximum incoming message size in bytes, including all fragments.
    max_message_bytes int
  }
  // Represents server state in `net.websocket`. Inspect `clients` on an instance.
  pub struct ServerState {
  pub:

    // clients connected to this server
    clients map[string]&ServerClient
  }
  // Represents accept client function in `net.websocket`. Pass to `websocket.Server.on_connect()`.
  pub type AcceptClientFn
  // Represents server attached function in `net.websocket`. Pass to `websocket.Server.on_attached()`.
  pub type ServerAttachedFn
  // Represents server attached fn2 in `net.websocket`. Pass to `websocket.Server.on_attached_ref()`.
  pub type ServerAttachedFn2
  // Represents socket close function in `net.websocket`. Pass to `websocket.Client.on_close()` and `websocket.Server.on_close()`.
  pub type SocketCloseFn
  // Represents socket close fn2 in `net.websocket`. Pass to `websocket.Client.on_close_ref()` and `websocket.Server.on_close_ref()`.
  pub type SocketCloseFn2
  // Represents socket error function in `net.websocket`. Pass to `websocket.Client.on_error()`.
  pub type SocketErrorFn
  // Represents socket error fn2 in `net.websocket`. Pass to `websocket.Client.on_error_ref()`.
  pub type SocketErrorFn2
  // Represents socket message function in `net.websocket`. Pass to `websocket.Client.on_message()` and `websocket.Server.on_message()`.
  pub type SocketMessageFn
  // Represents socket message fn2 in `net.websocket`. Pass to `websocket.Client.on_message_ref()` and `websocket.Server.on_message_ref()`.
  pub type SocketMessageFn2
  // Represents socket open function in `net.websocket`. Pass to `websocket.Client.on_open()`.
  pub type SocketOpenFn
  // Represents socket open fn2 in `net.websocket`. Pass to `websocket.Client.on_open_ref()`.
  pub type SocketOpenFn2
