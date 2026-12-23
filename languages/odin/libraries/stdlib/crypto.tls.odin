import "core:crypto/tls"

// Use `import "core:crypto/tls"` for TLS support. The module provides `alert_to_error`, `alert_to_level`, `buffer_available` and `buffer_bytes`.
package tls
  // Convert alert to error.
  alert_to_error :: proc(level: Alert_Level, alert: Alert_Description) -> Error
  // Convert alert to level.
  alert_to_level :: proc(alert: Alert_Description) -> Alert_Level
  // Return the number of bytes available at the current buffer position. Returns `len(buf.b) - buf.off`.
  buffer_available :: proc(buf: ^Buffer) -> int
  // Returns `buf.b[:buf.off]`.
  buffer_bytes :: proc(buf: ^Buffer) -> []byte
  // Buffer bytes at for `crypto.tls`. Usage: `tls.buffer_bytes_at(buf, idx)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/crypto/tls/tls_buffer.odin#L74)
  buffer_bytes_at :: proc(buf: ^Buffer, idx: int) -> []byte
  // Remove all current entries so the collection can be reused.
  buffer_clear :: proc(buf: ^Buffer)
  // Buffer delete for `crypto.tls`. Updates `buf.b`. The allocator determines the lifetime of the returned storage. [Source](https://github.com/odin-lang/Odin/blob/master/core/crypto/tls/tls_buffer.odin#L32)
  buffer_delete :: proc(buf: ^Buffer, allocator: runtime.Allocator)
  // Initialize the receiver before first use. Pair with its cleanup operation when the receiver owns allocated storage.
  buffer_init :: proc(buf: ^Buffer, backing: []u8, pre_filled := false)
  // Return the current element count. Allocated capacity can be larger than the logical length.
  buffer_len :: proc(buf: ^Buffer) -> int
  // Buffer make for `crypto.tls`. Updates `buf.b`. The allocator determines the lifetime of the returned storage. [Source](https://github.com/odin-lang/Odin/blob/master/core/crypto/tls/tls_buffer.odin#L26)
  buffer_make :: proc(buf: ^Buffer, n: int, allocator: runtime.Allocator) -> Error
  // Returns `buffer_write_bytes(buf, buffer_unread_bytes(src))`.
  buffer_pullup :: proc(buf, src: ^Buffer) -> Error
  // Read opaque bytes from the buffer. Check the result before advancing to the next item. Inspect `err` before consuming the other returned values.
  buffer_read_opaque_bytes :: proc(buf: ^Buffer, $LEN_BYTES: int) -> (dst: []byte, err: Error)
  // Read u16 from the buffer. Check the result before advancing to the next item. Inspect `err` before consuming the other returned values.
  buffer_read_u16 :: proc(buf: ^Buffer) -> (v: u16, err: Error)
  // Read u24 from the buffer. Check the result before advancing to the next item. Inspect `err` before consuming the other returned values.
  buffer_read_u24 :: proc(buf: ^Buffer) -> (v: int, err: Error)
  // Read u8 from the buffer. Check the result before advancing to the next item. Inspect `err` before consuming the other returned values.
  buffer_read_u8 :: proc(buf: ^Buffer) -> (v: u8, err: Error)
  // Buffer sanitize for `crypto.tls`. Usage: `tls.buffer_sanitize(buf)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/crypto/tls/tls_buffer.odin#L43)
  buffer_sanitize :: proc(buf: ^Buffer)
  // Buffer send for `crypto.tls`. When `n == 0`, returns `nil`. Inspect `err` before consuming the other returned values. [Source](https://github.com/odin-lang/Odin/blob/master/core/crypto/tls/tls_buffer.odin#L284)
  buffer_send :: proc(buf: ^Buffer, sock: net.TCP_Socket) -> (err: Error)
  // Buffer send change cipher spec for `crypto.tls`. Usage: `tls.buffer_send_change_cipher_spec(socket)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/crypto/tls/tls_internal.odin#L545)
  buffer_send_change_cipher_spec :: proc(socket: ^Socket) -> (err: Error)
  // Buffer send record for `crypto.tls`. Possible results include `.Internal_Error`. Inspect `err` before consuming the other returned values. [Source](https://github.com/odin-lang/Odin/blob/master/core/crypto/tls/tls_internal.odin#L859)
  buffer_send_record :: proc(buf: ^Buffer, socket: ^Socket) -> (err: Error)
  // Buffer trim for `crypto.tls`. When `n < 0 || buf.off < n`, returns `io.Error.Short_Buffer`. [Source](https://github.com/odin-lang/Odin/blob/master/core/crypto/tls/tls_buffer.odin#L80)
  buffer_trim :: proc(buf: ^Buffer, n: int) -> io.Error
  // Buffer trim read for `crypto.tls`. Updates `buf.idx` and `buf.off`. [Source](https://github.com/odin-lang/Odin/blob/master/core/crypto/tls/tls_buffer.odin#L90)
  buffer_trim_read :: proc(buf: ^Buffer)
  // Buffer unchecked write bytes for `crypto.tls`. Updates `buf.off`. [Source](https://github.com/odin-lang/Odin/blob/master/core/crypto/tls/tls_buffer.odin#L130)
  buffer_unchecked_write_bytes :: proc(buf: ^Buffer, b: []byte)
  // Returns `buf.b[buf.idx:buf.off]`.
  buffer_unread_bytes :: proc(buf: ^Buffer) -> []byte
  // Example assertion from `crypto.tls`. `buffer_unread_len(&data_buf) == 0`.
  buffer_unread_len :: proc(buf: ^Buffer) -> int
  // Write bytes to the buffer. Check the result before advancing to the next item.
  buffer_write_bytes :: proc(buf: ^Buffer, b: []byte) -> io.Error
  // Write opaque bytes to the buffer. Check the result before advancing to the next item.
  buffer_write_opaque_bytes :: proc(buf: ^Buffer, b: []byte, $LEN_BYTES: int) -> io.Error
  // Write opaque u16s to the buffer. Check the result before advancing to the next item.
  buffer_write_opaque_u16s :: proc(buf: ^Buffer, d: []u16, $LEN_BYTES: int) -> io.Error
  // Write recv to the buffer. Check the result before advancing to the next item. Inspect `err` before consuming the other returned values.
  buffer_write_recv :: proc(buf: ^Buffer, sock: net.TCP_Socket, n: int) -> (err: Error)
  // Write u16 to the buffer. Check the result before advancing to the next item.
  buffer_write_u16 :: proc(buf: ^Buffer, i: u16) -> io.Error
  // Write u24 to the buffer. Check the result before advancing to the next item.
  buffer_write_u24 :: proc(buf: ^Buffer, i: int) -> io.Error
  // Write u32 to the buffer. Check the result before advancing to the next item.
  buffer_write_u32 :: proc(buf: ^Buffer, i: u32) -> io.Error
  // Write u8 to the buffer. Check the result before advancing to the next item.
  buffer_write_u8 :: proc(buf: ^Buffer, i: u8) -> io.Error
  // Write zeroes to the buffer. Check the result before advancing to the next item.
  buffer_write_zeroes :: proc(buf: ^Buffer, n: int) -> io.Error
  // Clear connection secrets for `crypto.tls`. Updates `secrets.unsafe_secret_logger`. [Source](https://github.com/odin-lang/Odin/blob/master/core/crypto/tls/tls_key_schedule.odin#L542)
  clear_connection_secrets :: proc(secrets: ^Connection_Secrets)
  // Clear ephemeral keys for `crypto.tls`. Delegates to `crypto.zero_explicit(keys, size_of(Ephemeral_Keys))`. [Source](https://github.com/odin-lang/Odin/blob/master/core/crypto/tls/tls_key_schedule.odin#L109)
  clear_ephemeral_keys :: proc(keys: ^Ephemeral_Keys)
  // Clear handshake keys for `crypto.tls`. Delegates to `crypto.zero_explicit(keys, size_of(Handshake_Keys))`. [Source](https://github.com/odin-lang/Odin/blob/master/core/crypto/tls/tls_key_schedule.odin#L129)
  clear_handshake_keys :: proc(keys: ^Handshake_Keys)

  // close will close a Socket, and release related resources. This will also close the underlying TCP socket.
  close :: proc(socket: ^Socket, max_close_wait := 100 * time.Millisecond)
  // Derive connection finished for `crypto.tls`. Usage: `tls.derive_connection_finished(secrets, transcript_hash, dst, is_client)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/crypto/tls/tls_key_schedule.odin#L508)
  derive_connection_finished :: proc(secrets: ^Connection_Secrets, transcript_hash: ^hash.Context, dst: []byte, is_client: bool)
  // Convert error to alert.
  error_to_alert :: proc(err: Error) -> Alert_Description
  // Init ephemeral keys for `crypto.tls`. When `ecdh.curve(&keys.secp256r1_priv) != .Invalid`, returns `false`. [Source](https://github.com/odin-lang/Odin/blob/master/core/crypto/tls/tls_key_schedule.odin#L49)
  init_ephemeral_keys :: proc(keys: ^Ephemeral_Keys, supported_groups: []Named_Group) -> bool
  // Test whether the input is certificate forbidden extension under the rules of `crypto.tls`.
  is_certificate_forbidden_extension :: proc(ext_type: Extension_Type) -> bool

  // recv receives data from an established Socket into the provided buffer, returning the actual number of bytes received and an error if any.
  recv :: proc(socket: ^Socket, buf: []byte) -> (n: int, err: Error)

  // send transmits data over an established connection, and returns the number of bytes sent and an error if any.
  send :: proc(socket: ^Socket, buf: []byte) -> (n: int, err: Error)
  // Signature scheme hash for `crypto.tls`. Usage: `tls.signature_scheme_hash(scheme)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/crypto/tls/tls_internal.odin#L264)
  signature_scheme_hash :: proc(scheme: Signature_Scheme) -> hash.Algorithm
  // Convert signature scheme to x509 public key.
  signature_scheme_to_x509_public_key :: proc(scheme: Signature_Scheme) -> x509.Public_Key_Algorithm

  // socket_error returns the error status of a Socket.
  socket_error :: proc(socket: ^Socket) -> (err: Error)

  // to_stream wraps a handshaked Socket in a Stream.
  to_stream :: proc(socket: ^Socket) -> Stream
  // Update handshake keys for `crypto.tls`. Usage: `tls.update_handshake_keys(keys, entropy)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/crypto/tls/tls_key_schedule.odin#L133)
  update_handshake_keys :: proc(keys: ^Handshake_Keys, entropy: []byte)
  // Verify connection finished for `crypto.tls`. Usage: `tls.verify_connection_finished(secrets, transcript_hash, verify_data, is_client)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/crypto/tls/tls_key_schedule.odin#L531)
  verify_connection_finished :: proc(secrets: ^Connection_Secrets, transcript_hash: ^hash.Context, verify_data: []byte, is_client: bool) -> bool
  // Worker receiver for `crypto.tls`. Requires `req.op == .Transfer`. [Source](https://github.com/odin-lang/Odin/blob/master/core/crypto/tls/tls_worker.odin#L101)
  worker_receiver :: proc(socket: ^Socket)
  // Worker send alert for `crypto.tls`. Usage: `tls.worker_send_alert(socket, alert)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/crypto/tls/tls_worker.odin#L281)
  worker_send_alert :: proc(socket: ^Socket, alert: Alert_Description)
  // Worker sender for `crypto.tls`. Usage: `tls.worker_sender(socket)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/crypto/tls/tls_worker.odin#L28)
  worker_sender :: proc(socket: ^Socket)
