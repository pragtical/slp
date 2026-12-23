// This module implements the server side of `Server Sent Events`, SSE. See [mozilla SSE][mozilla_sse] as well as [whatwg][whatwg html spec] for detailed description of the protocol, and a simple web browser client example.
module sse

  // send a 'close' event and close the tcp connection.
  pub fn (s SSEConnection) close()

  // send_message sends a single message to the http client that listens for SSE.
  // It does not close the connection, so you can use it many times in a loop.
  pub fn (s SSEConnection) send_message(message SSEMessage) !

  // encode serializes the message to the SSE wire format. It delegates to the
  // shared `http.SSEEvent` encoder, so `veb.sse` frames events exactly like
  // every other SSE producer in vlib.
  pub fn (s SSEMessage) encode() string

  // start an SSE connection
  pub fn start_connection(mut ctx veb.Context) &SSEConnection
  // Represents sse connection in `veb.sse`. Returned by `sse.start_connection()`.
  pub struct SSEConnection {
  pub:
    // Conn referenced by `SSEConnection`. Ensure the referenced value remains valid while this field is in use. This field is required when constructing the value. Used by `send_message()` and `close()`.
    conn &net.TcpConn
  }
  // Represents sse message in `veb.sse`. Pass to `sse.SSEConnection.send_message()`.
  pub struct SSEMessage {
  pub:
    // Data of `SSEMessage`. Example initializer: `data: 'ping'`. Used by `encode()`.
    data string
    // Event of `SSEMessage`. Example initializer: `event: 'update'`. Used by `encode()`.
    event string
    // Identifier used to distinguish this `SSEMessage` from other entries. Used by `encode()`.
    id string
    // Retry of `SSEMessage`. Example initializer: `retry: 3000`. Used by `encode()`.
    retry int
  }
