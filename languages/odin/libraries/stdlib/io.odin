import "core:io"

// Use `import "core:io"` for IO support. The module provides `close`, `copy`, `copy_buffer` and `copy_n`.
package io

  // The behaviour of close after the first call is stream implementation defined. Different streams may document their own behaviour.
  close :: proc(s: Closer) -> (err: Error)

  // copy copies from src to dst till either EOF is reached on src or an error occurs It returns the number of bytes copied and the first error that occurred whilst copying, if any.
  copy :: proc(dst: Writer, src: Reader) -> (written: i64, err: Error)

  // copy_buffer is the same as copy except that it stages through the provided buffer (if one is required) rather than allocating a temporary one on the stack through `intrinsics.alloca` If buf is `nil`, it is allocate through `intrinsics.alloca`; otherwise if it has zero length, it will panic
  copy_buffer :: proc(dst: Writer, src: Reader, buf: []byte) -> (written: i64, err: Error)

  // copy_n copies n bytes (or till an error) from src to dst. It returns the number of bytes copied and the first error that occurred whilst copying, if any. On return, written == n if and only if (⟺) err == nil
  copy_n :: proc(dst: Writer, src: Reader, n: i64) -> (written: i64, err: Error)

  // counting_stream_init returns a Stream that counts what passes through it to 's', with its counts reset. A nil 's' discards every write, keeping only where it would have landed.
  counting_stream_init :: proc(c: ^Counting_Stream, s: Stream) -> Stream
  // Convert counting stream to stream.
  counting_stream_to_stream :: proc(c: ^Counting_Stream) -> (s: Stream)
  // Release the resources held by this instance. Outstanding references to its internal storage become invalid. Inspect `err` before consuming the other returned values.
  destroy :: proc(s: Stream) -> (err: Error)
  // Flush for `io`. Inspect `err` before consuming the other returned values. [Source](https://github.com/odin-lang/Odin/blob/master/core/io/io.odin#L198)
  flush :: proc(s: Flusher) -> (err: Error)
  // Read r init at the current position. Check for end of input before continuing.
  limited_reader_init :: proc(l: ^Limited_Reader, r: Reader, n: i64) -> Reader
  // Convert limited reader to reader.
  limited_reader_to_reader :: proc(l: ^Limited_Reader) -> (r: Reader)
  // Read r destroy at the current position. Check for end of input before continuing.
  multi_reader_destroy :: proc(mr: ^Multi_Reader)
  // Read r init at the current position. Check for end of input before continuing. The allocator determines the lifetime of the returned storage.
  multi_reader_init :: proc(mr: ^Multi_Reader, readers: ..Reader, allocator := context.allocator) -> (r: Reader)
  // Multi writer destroy for `io`. Delegates to `delete(mw.writers)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/io/multi.odin#L99)
  multi_writer_destroy :: proc(mw: ^Multi_Writer)
  // Multi writer init for `io`. Updates `mw.writers`, `out.data` and `out.procedure`. The allocator determines the lifetime of the returned storage. [Source](https://github.com/odin-lang/Odin/blob/master/core/io/multi.odin#L82)
  multi_writer_init :: proc(mw: ^Multi_Writer, writers: ..Writer, allocator := context.allocator) -> (out: Writer)
  // Query for `io`. Usage: `io.query(s)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/io/io.odin#L124)
  query :: proc(s: Stream) -> (set: Stream_Mode_Set)

  // read reads up to len(p) bytes into p. It returns the number of bytes read and any error if occurred.
  read :: proc(s: Reader, p: []byte, n_read: ^int = nil) -> (n: int, err: Error)

  // read_at reads len(p) bytes into p starting with the provided offset in the underlying Reader_At stream r. It returns the number of bytes read and any error if occurred.
  read_at :: proc(r: Reader_At, p: []byte, offset: i64, n_read: ^int = nil) -> (n: int, err: Error)

  // read_at_least reads from r into buf until it has read at least min bytes. It returns the number of bytes copied and an error if fewer bytes were read. `.EOF` is only returned if no bytes were read. `.Unexpected_EOF` is returned when an `.EOF ` is returned by the passed Reader after reading fewer than min bytes. If len(buf) is less than min, `.Short_Buffer` is returned.
  read_at_least :: proc(r: Reader, buf: []byte, min: int) -> (n: int, err: Error)

  // read_byte reads and returns the next byte from r.
  read_byte :: proc(r: Reader, n_read: ^int = nil) -> (b: byte, err: Error)

  // read_full expected exactly len(buf) bytes from r into buf.
  read_full :: proc(r: Reader, buf: []byte) -> (n: int, err: Error)
  // Read full at from the input. Check for end of input or a read error before consuming the result.
  read_full_at :: proc(r: Reader_At, buf: []byte, offset: i64) -> (n: int, err: Error)
  // Read pointer from the input. Check for end of input or a read error before consuming the result.
  read_ptr :: proc(r: Reader, p: rawptr, byte_size: int, n_read: ^int = nil) -> (n: int, err: Error)
  // Read pointer at from the input. Check for end of input or a read error before consuming the result.
  read_ptr_at :: proc(r: Reader_At, p: rawptr, byte_size: int, offset: i64, n_read: ^int = nil) -> (n: int, err: Error)

  // read_rune reads a single UTF-8 encoded Unicode codepoint and returns the rune and its size in bytes.
  read_rune :: proc(br: Reader, n_read: ^int = nil) -> (ch: rune, size: int, err: Error)
  // Read slice from the input. Check for end of input or a read error before consuming the result.
  read_slice :: proc(r: Reader, slice: $S/[]$T, n_read: ^int = nil) -> (n: int, err: Error)
  // Read r init at the current position. Check for end of input before continuing.
  section_reader_init :: proc(s: ^Section_Reader, r: Reader_At, off: i64, n: i64) -> Reader
  // Convert section reader to stream.
  section_reader_to_stream :: proc(s: ^Section_Reader) -> (out: Stream)

  // seek sets the offset of the next read or write to offset.
  seek :: proc(s: Seeker, offset: i64, whence: Seek_From) -> (n: i64, err: Error)

  // size returns the size of the stream. If the stream does not support querying its size, 0 will be returned.
  size :: proc(s: Stream) -> (n: i64, err: Error)

  // tee_reader_init returns a Reader that writes to 'w' what it reads from 'r' All reads from 'r' performed through it are matched with a corresponding write to 'w' There is no internal buffering done The write must complete before th read completes Any error encountered whilst writing is reported as a 'read' error tee_reader_init must call io.destroy when done with
  tee_reader_init :: proc(t: ^Tee_Reader, r: Reader, w: Writer) -> Reader
  // Convert tee reader to reader.
  tee_reader_to_reader :: proc(t: ^Tee_Reader) -> (r: Reader)
  // Convert the input to closer. Check the success flag before using the converted value.
  to_closer :: proc(s: Stream) -> (c: Closer, ok: bool = true)
  // Convert the input to flusher. Check the success flag before using the converted value.
  to_flusher :: proc(s: Stream) -> (f: Flusher, ok: bool = true)
  // Convert the input to read closer. Check the success flag before using the converted value.
  to_read_closer :: proc(s: Stream) -> (r: Read_Closer, ok: bool = true)
  // Convert the input to read write closer. Check the success flag before using the converted value.
  to_read_write_closer :: proc(s: Stream) -> (r: Read_Write_Closer, ok: bool = true)
  // Convert the input to read write seeker. Check the success flag before using the converted value.
  to_read_write_seeker :: proc(s: Stream) -> (r: Read_Write_Seeker, ok: bool = true)
  // Convert the input to read writer. Check the success flag before using the converted value.
  to_read_writer :: proc(s: Stream) -> (r: Read_Writer, ok: bool = true)
  // Convert the input to reader. Check the success flag before using the converted value.
  to_reader :: proc(s: Stream) -> (r: Reader, ok: bool = true)
  // Convert the input to reader at. Check the success flag before using the converted value.
  to_reader_at :: proc(s: Stream) -> (r: Reader_At, ok: bool = true)
  // Convert the input to seeker. Check the success flag before using the converted value.
  to_seeker :: proc(s: Stream) -> (seeker: Seeker, ok: bool = true)
  // Convert the input to write closer. Check the success flag before using the converted value.
  to_write_closer :: proc(s: Stream) -> (w: Write_Closer, ok: bool = true)
  // Convert the input to write flush closer. Check the success flag before using the converted value.
  to_write_flush_closer :: proc(s: Stream) -> (w: Write_Flush_Closer, ok: bool = true)
  // Convert the input to write flusher. Check the success flag before using the converted value.
  to_write_flusher :: proc(s: Stream) -> (w: Write_Flusher, ok: bool = true)
  // Convert the input to write seeker. Check the success flag before using the converted value.
  to_write_seeker :: proc(s: Stream) -> (w: Write_Seeker, ok: bool = true)
  // Convert the input to writer. Check the success flag before using the converted value.
  to_writer :: proc(s: Stream) -> (w: Writer, ok: bool = true)
  // Convert the input to writer at. Check the success flag before using the converted value.
  to_writer_at :: proc(s: Stream) -> (w: Writer_At, ok: bool = true)

  // write writes up to len(p) bytes into p. It returns the number of bytes written and any error if occurred.
  write :: proc(s: Writer, p: []byte, n_written: ^int = nil) -> (n: int, err: Error)

  // write_at writes len(p) bytes into p starting with the provided offset in the underlying Writer_At stream w. It returns the number of bytes written and any error if occurred.
  write_at :: proc(w: Writer_At, p: []byte, offset: i64, n_written: ^int = nil) -> (n: int, err: Error)

  // write_at_least writes at least `buf[:min]` to the writer and returns the amount written. If an error occurs before writing everything it is returned.
  write_at_least :: proc(w: Writer, buf: []byte, min: int) -> (n: int, err: Error)
  // Write byte to the destination.
  write_byte :: proc(w: Writer, c: byte, n_written: ^int = nil) -> Error

  // Writes rune `r` to the Writer `w` as UTF-8, escaping it as needed and escaping `quote` when it occurs.
  write_encoded_and_escaped_rune :: proc(w: Writer, r: rune, quote: byte, options: strconv.Rune_Escaping_Options = nil, n_written: ^int = nil) -> (n: int, err: Error)

  // Writes rune `r` to the Writer `w` as UTF-8, optionally enclosed in single quotes.
  write_encoded_rune :: proc(w: Writer, r: rune, write_quote := true, n_written: ^int = nil) -> (n: int, err: Error)

  // Writes rune `r` to the Writer `w` as UTF-8, escaping it as needed and escaping `quote` when it occurs.
  write_escaped_rune :: proc(w: Writer, r: rune, quote: byte, html_safe := false, n_written: ^int = nil) -> (n: int, err: Error)
  // Write f16 to the destination. Check the byte count and any reported error before continuing.
  write_f16 :: proc(w: Writer, val: f16, n_written: ^int = nil) -> (n: int, err: Error)
  // Write f32 to the destination. Check the byte count and any reported error before continuing.
  write_f32 :: proc(w: Writer, val: f32, n_written: ^int = nil) -> (n: int, err: Error)
  // Write f64 to the destination. Check the byte count and any reported error before continuing.
  write_f64 :: proc(w: Writer, val: f64, n_written: ^int = nil) -> (n: int, err: Error)

  // write_full writes until the entire contents of `buf` has been written or an error occurs.
  write_full :: proc(w: Writer, buf: []byte) -> (n: int, err: Error)
  // Write i128 to the destination. Check the byte count and any reported error before continuing.
  write_i128 :: proc(w: Writer, i: i128, base: int = 10, n_written: ^int = nil) -> (n: int, err: Error)
  // Write i64 to the destination. Check the byte count and any reported error before continuing.
  write_i64 :: proc(w: Writer, i: i64, base: int = 10, n_written: ^int = nil) -> (n: int, err: Error)
  // Write int to the destination. Check the byte count and any reported error before continuing.
  write_int :: proc(w: Writer, i: int, base: int = 10, n_written: ^int = nil) -> (n: int, err: Error)
  // Write pointer to the destination. Check the byte count and any reported error before continuing.
  write_ptr :: proc(w: Writer, p: rawptr, byte_size: int, n_written: ^int = nil) -> (n: int, err: Error)
  // Write pointer at to the destination. Check the byte count and any reported error before continuing.
  write_ptr_at :: proc(w: Writer_At, p: rawptr, byte_size: int, offset: i64, n_written: ^int = nil) -> (n: int, err: Error)

  // Writes rune `r` to the Writer `w` as a quoted rune literal, escaping it as needed.
  write_quoted_rune :: proc(w: Writer, r: rune, options: strconv.Rune_Escaping_Options = nil, n_written: ^int = nil) -> (n: int, err: Error)

  // Writes `str` to the Writer `w`, enclosed in `quote` characters, escaping runes as needed.
  write_quoted_string :: proc(w: Writer, str: string, quote: byte = '"', n_written: ^int = nil, options: strconv.Rune_Escaping_Options = nil) -> (n: int, err: Error)

  // Writes `str` to the Writer `w`, enclosed in `quote` characters, escaping runes as needed.
  write_quoted_string16 :: proc(w: Writer, str: string16, quote: byte = '"', n_written: ^int = nil, options: strconv.Rune_Escaping_Options = nil) -> (n: int, err: Error)

  // write_rune writes a UTF-8 encoded rune to w.
  write_rune :: proc(s: Writer, r: rune, n_written: ^int = nil) -> (size: int, err: Error)
  // Write slice to the destination. Check the byte count and any reported error before continuing.
  write_slice :: proc(w: Writer, slice: $S/[]$T, n_written: ^int = nil) -> (n: int, err: Error)

  // Writes the UTF-8 bytes of `str` to the Writer `w` without modification.
  write_string :: proc(s: Writer, str: string, n_written: ^int = nil) -> (n: int, err: Error)

  // Writes the UTF-16 string `str` to the Writer `w`, encoded as UTF-8.
  write_string16 :: proc(w: Writer, str: string16, n_written: ^int = nil) -> (n: int, err: Error)
  // Write u128 to the destination. Check the byte count and any reported error before continuing.
  write_u128 :: proc(w: Writer, i: u128, base: int = 10, n_written: ^int = nil) -> (n: int, err: Error)
  // Write u64 to the destination. Check the byte count and any reported error before continuing.
  write_u64 :: proc(w: Writer, i: u64, base: int = 10, n_written: ^int = nil) -> (n: int, err: Error)
  // Write uint to the destination. Check the byte count and any reported error before continuing.
  write_uint :: proc(w: Writer, i: uint, base: int = 10, n_written: ^int = nil) -> (n: int, err: Error)
