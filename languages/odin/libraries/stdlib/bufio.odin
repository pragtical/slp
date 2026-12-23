import "core:bufio"


// Wraps an `io.Stream` interface to provide buffered I/O.
package bufio

  // Split_Proc is the signature of the split procedure used to tokenize the input.
  Split_Proc :: proc(data: []byte, at_eof: bool) -> (advance: int, token: []byte, err: Scanner_Error, final_token: bool)
  // Read r buffer at the current position. Check for end of input before continuing.
  lookahead_reader_buffer :: proc(lr: ^Lookahead_Reader) -> []byte

  // lookahead_reader_consume drops the first n populated bytes from the Lookahead_Reader.
  lookahead_reader_consume :: proc(lr: ^Lookahead_Reader, n: int) -> io.Error
  // Read r consume all at the current position. Check for end of input before continuing.
  lookahead_reader_consume_all :: proc(lr: ^Lookahead_Reader) -> io.Error
  // Read r init at the current position. Check for end of input before continuing.
  lookahead_reader_init :: proc(lr: ^Lookahead_Reader, r: io.Reader, buf: []byte) -> ^Lookahead_Reader

  // lookahead_reader_peek returns a slice of the Lookahead_Reader which holds n bytes If the Lookahead_Reader cannot hold enough bytes, it will read from the underlying reader to populate the rest. NOTE: The returned buffer is not a copy of the underlying buffer
  lookahead_reader_peek :: proc(lr: ^Lookahead_Reader, n: int) -> ([]byte, io.Error)

  // lookahead_reader_peek_all returns a slice of the Lookahead_Reader populating the full buffer If the Lookahead_Reader cannot hold enough bytes, it will read from the underlying reader to populate the rest. NOTE: The returned buffer is not a copy of the underlying buffer
  lookahead_reader_peek_all :: proc(lr: ^Lookahead_Reader) -> ([]byte, io.Error)
  // Read writer init from the input.
  read_writer_init :: proc(rw: ^Read_Writer, r: ^Reader, w: ^Writer)
  // Convert read writer to stream.
  read_writer_to_stream :: proc(rw: ^Read_Writer) -> (s: io.Stream)

  // reader_buffered returns the number of bytes that can be read from the current buffer
  reader_buffered :: proc(b: ^Reader) -> int

  // reader_destroy destroys the underlying buffer with its associated allocator if and only if (⟺) that allocator has been set
  reader_destroy :: proc(b: ^Reader)

  // reader_discard skips the next n bytes, and returns the number of bytes that were discarded
  reader_discard :: proc(b: ^Reader, n: int) -> (discarded: int, err: io.Error)

  // reader_init initializes using an `allocator`
  reader_init :: proc(b: ^Reader, rd: io.Reader, size: int = DEFAULT_BUF_SIZE, allocator := context.allocator, loc := #caller_location)

  // reader_init initializes using a user provided bytes buffer `buf`
  reader_init_with_buf :: proc(b: ^Reader, rd: io.Reader, buf: []byte)

  // reader_peek returns the next n bytes without advancing the reader The bytes stop being valid on the next read call If reader_peek returns fewer than n bytes, it also return an error explaining why the read is short The error will be .Buffer_Full if n is larger than the internal buffer size
  reader_peek :: proc(b: ^Reader, n: int) -> (data: []byte, err: io.Error)

  // reader_read reads data into p The bytes are taken from at most one read on the underlying Reader, which means n may be less than len(p)
  reader_read :: proc(b: ^Reader, p: []byte) -> (n: int, err: io.Error)

  // reader_read_byte reads and returns a single byte If no byte is available, it return an error
  reader_read_byte :: proc(b: ^Reader) -> (c: byte, err: io.Error)

  // reader_read_bytes reads until the first occurrence of delim from the Reader It returns an allocated slice containing the data up to and including the delimiter
  reader_read_bytes :: proc(b: ^Reader, delim: byte, allocator := context.allocator) -> (buf: []byte, err: io.Error)

  // reader_read_rune reads a single UTF-8 encoded unicode character and returns the rune and its size in bytes If the encoded rune is invalid, it consumes one byte and returns utf8.RUNE_ERROR (U+FFFD) with a size of 1
  reader_read_rune :: proc(b: ^Reader) -> (r: rune, size: int, err: io.Error)

  // reader_read_slice reads until the first occurrence of delim in the input, returning a slice pointing at the bytes in the internal buffer. The returned slice is only valid until the next read call. If the buffer fills without finding delim, it returns .Buffer_Full. If the underlying reader returns an error before finding delim, that error is returned. Because the returned data will be overwritten by the next I/O operation, reader_read_bytes or reader_read_string is usually preferred.
  reader_read_slice :: proc(b: ^Reader, delim: byte) -> (line: []byte, err: io.Error)

  // reader_read_string reads until the first occurrence of delim from the Reader It returns an allocated string containing the data up to and including the delimiter
  reader_read_string :: proc(b: ^Reader, delim: byte, allocator := context.allocator) -> (string, io.Error)

  // reader_reset resets the read and write positions, and the error values
  reader_reset :: proc(b: ^Reader, r: io.Reader)

  // reader_size returns the number of bytes in the backing buffer
  reader_size :: proc(b: ^Reader) -> int

  // reader_to_stream converts a Reader into an io.Stream
  reader_to_stream :: proc(b: ^Reader) -> (s: io.Stream)

  // reader_unread_byte unreads the last byte. Only the most recently read byte can be unread
  reader_unread_byte :: proc(b: ^Reader) -> io.Error

  // reader_unread_rune unreads the last rune. Only the most recently read rune can be unread
  reader_unread_rune :: proc(b: ^Reader) -> io.Error
  // Append to to the buffer and advance the write position by the amount accepted. Inspect `err` before consuming the other returned values.
  reader_write_to :: proc(b: ^Reader, w: io.Writer) -> (n: i64, err: io.Error)

  // scan advances the Scanner
  scan :: proc(s: ^Scanner) -> bool

  // scan_bytes is a splitting procedure that returns each byte as a token
  scan_bytes :: proc(data: []byte, at_eof: bool) -> (advance: int, token: []byte, err: Scanner_Error, final_token: bool)

  // scan_lines is a splitting procedure that returns each line of text stripping of any trailing newline and an optional preceding carriage return (\r?\n). A new line is allowed to be empty.
  scan_lines :: proc(data: []byte, at_eof: bool) -> (advance: int, token: []byte, err: Scanner_Error, final_token: bool)

  // scan_runes is a splitting procedure that returns each UTF-8 encoded rune as a token. The lsit of runes return is equivalent to that of iterating over a string in a 'for in' loop, meaning any erroneous UTF-8 encodings will be returned as U+FFFD. Unfortunately this means it is impossible for the "client" to know whether a U+FFFD is an expected replacement rune or an encoding of an error.
  scan_runes :: proc(data: []byte, at_eof: bool) -> (advance: int, token: []byte, err: Scanner_Error, final_token: bool)

  // scan_words is a splitting procedure that returns each Unicode-space-separated word of text, excluding the surrounded spaces. It will never return return an empty string.
  scan_words :: proc(data: []byte, at_eof: bool) -> (advance: int, token: []byte, err: Scanner_Error, final_token: bool)

  // Returns the most recent token created by 'scan'. The underlying array may point to data that may be overwritten by another call to 'scan'. Treat the returned value as if it is immutable.
  scanner_bytes :: proc(s: ^Scanner) -> []byte
  // Scanner destroy for `bufio`. Delegates to `delete(s.buf)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/bufio/scanner.odin#L75)
  scanner_destroy :: proc(s: ^Scanner)

  // Returns the first non-EOF error that was encountered by the scanner
  scanner_error :: proc(s: ^Scanner) -> Scanner_Error

  // Initializes a Scanner buffer an allocator `buf_allocator`
  scanner_init :: proc(s: ^Scanner, r: io.Reader, buf_allocator := context.allocator) -> ^Scanner

  // Initializes a Scanner buffer a user provided bytes buffer `buf`
  scanner_init_with_buffer :: proc(s: ^Scanner, r: io.Reader, buf: []byte) -> ^Scanner

  // Returns the most recent token created by 'scan'. The underlying array may point to data that may be overwritten by another call to 'scan'. Treat the returned value as if it is immutable.
  scanner_text :: proc(s: ^Scanner) -> string

  // writer_available returns how many bytes are unused in the buffer
  writer_available :: proc(b: ^Writer) -> int

  // writer_buffered returns the number of bytes that have been writted into the current buffer
  writer_buffered :: proc(b: ^Writer) -> int

  // writer_destroy destroys the underlying buffer with its associated allocator if and only if (⟺) that allocator has been set
  writer_destroy :: proc(b: ^Writer)

  // writer_flush writes any buffered data into the underlying io.Writer
  writer_flush :: proc(b: ^Writer) -> io.Error

  // Initialized a Writer with an `allocator`
  writer_init :: proc(b: ^Writer, wr: io.Writer, size: int = DEFAULT_BUF_SIZE, allocator := context.allocator)

  // Initialized a Writer with a user provided buffer `buf`
  writer_init_with_buf :: proc(b: ^Writer, wr: io.Writer, buf: []byte)

  // writer_read_from is to support io.Reader_From types If the underlying writer supports the io,read_from, and b has no buffered data yet, this procedure calls the underlying read_from implementation without buffering
  writer_read_from :: proc(b: ^Writer, r: io.Reader) -> (n: i64, err: io.Error)
  // Writer reset for `bufio`. Updates `b.err`, `b.n` and `b.wr`. [Source](https://github.com/odin-lang/Odin/blob/master/core/bufio/writer.odin#L49)
  writer_reset :: proc(b: ^Writer, w: io.Writer)

  // writer_size returns the size of underlying buffer in bytes
  writer_size :: proc(b: ^Writer) -> int

  // writer_to_stream converts a Writer into an io.Stream
  writer_to_stream :: proc(b: ^Writer) -> (s: io.Stream)

  // writer_to_stream converts a Writer into an io.Stream
  writer_to_writer :: proc(b: ^Writer) -> (s: io.Writer)

  // writer_write writes the contents of p into the buffer It returns the number of bytes written If n < len(p), it will return an error explaining why the write is short
  writer_write :: proc(b: ^Writer, p: []byte) -> (n: int, err: io.Error)

  // writer_write_byte writes a single byte
  writer_write_byte :: proc(b: ^Writer, c: byte) -> io.Error

  // writer_write_rune writes a single unicode code point, and returns the number of bytes written with any error
  writer_write_rune :: proc(b: ^Writer, r: rune) -> (size: int, err: io.Error)

  // writer_write_string writes a string into the buffer It returns the number of bytes written If n < len(p), it will return an error explaining why the write is short
  writer_write_string :: proc(b: ^Writer, s: string) -> (int, io.Error)
