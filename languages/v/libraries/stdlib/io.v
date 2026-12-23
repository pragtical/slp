// `io` provides common interfaces for buffered reading/writing of data.
module io

  // discard is a reusable Discard value. Copy it to a mutable local before writing:
  // `mut sink := io.discard`.
  pub const discard

  // Use `io.read_all_grow_len` for the declared value `1024`.
  pub const read_all_grow_len

  // Use `io.read_all_len` for the declared value `10 * 1024`.
  pub const read_all_len

  // end_of_stream returns whether the end of the stream was reached.
  pub fn (s BufferedReader) end_of_stream() bool

  // free deallocates the memory for a buffered reader's internal buffer.
  pub fn (s BufferedReader) free()

  // lines returns an iterator over the lines of the buffered reader.
  pub fn (s BufferedReader) lines() LineIterator

  // peek reads n bytes without advancing the cursor.
  // returns Eof if reached the end of the stream.
  // returns an error if n < 0.
  // returns an array with less than n bytes if n > capacity.
  pub fn (s BufferedReader) peek(n int) ![]u8

  // read fufills the Reader interface.
  pub fn (s BufferedReader) read(mut buf []u8) !int

  // read_byte returns the next byte from a buffered reader, or Eof at the end
  // of the stream (like bufio.Reader.ReadByte).
  pub fn (s BufferedReader) read_byte() !u8

  // read_line attempts to read a line from the buffered reader.
  // It reads until it finds the specified delimiter or the end of stream.
  // The returned string does not include the delimiter.
  // With the default delimiter `\n`, both `\n` and `\r\n` line endings are
  // accepted, and neither terminator byte is included in the returned string.
  pub fn (s BufferedReader) read_line(config BufferedReadLineConfig) !string

  // unread_byte returns the last-read byte to the buffer, so the next read
  // returns it again. Only one unread after a successful read_byte is allowed;
  // other read operations, peeking, and failed reads invalidate that permission.
  pub fn (s BufferedReader) unread_byte() !

  // available returns the amount of available space left in the buffer.
  pub fn (s BufferedWriter) available() int

  // buffered returns the number of bytes currently stored in the buffer.
  pub fn (s BufferedWriter) buffered() int

  // flush writes the buffered data to the underlying writer and clears the buffer, ensures all data is
  // written.
  // Returns an error if the writer fails to write all buffered data.
  pub fn (s BufferedWriter) flush() !

  // reset resets the buffer to its initial state.
  pub fn (s BufferedWriter) reset()

  // write writes `src` in the buffer, flushing it to the underlying writer as needed, and returns the
  // number of bytes written.
  pub fn (s BufferedWriter) write(src []u8) !int

  // clear discards everything, resetting cursor and length.
  pub fn (s ByteBuffer) clear()

  // compact discards consumed bytes, keeping the unread remainder.
  pub fn (s ByteBuffer) compact()

  // flip switches from write mode to read mode: the cursor returns to the
  // start so the appended bytes can be consumed with get_*.
  pub fn (s ByteBuffer) flip()

  // get_bytes consumes n raw bytes.
  pub fn (s ByteBuffer) get_bytes(n int) ![]u8

  // get_u16_be consumes a big-endian u16.
  pub fn (s ByteBuffer) get_u16_be() !u16

  // get_u16_le consumes a little-endian u16.
  pub fn (s ByteBuffer) get_u16_le() !u16

  // get_u32_be consumes a big-endian u32.
  pub fn (s ByteBuffer) get_u32_be() !u32

  // get_u32_le consumes a little-endian u32.
  pub fn (s ByteBuffer) get_u32_le() !u32

  // get_u64_be consumes a big-endian u64.
  pub fn (s ByteBuffer) get_u64_be() !u64

  // get_u64_le consumes a little-endian u64.
  pub fn (s ByteBuffer) get_u64_le() !u64

  // get_u8 consumes one byte.
  pub fn (s ByteBuffer) get_u8() !u8

  // len returns the total buffered bytes (read plus unread).
  pub fn (s ByteBuffer) len() int

  // put_bytes appends raw bytes.
  pub fn (s ByteBuffer) put_bytes(data []u8)

  // put_u16_be appends v big-endian.
  pub fn (s ByteBuffer) put_u16_be(v u16)

  // put_u16_le appends v little-endian.
  pub fn (s ByteBuffer) put_u16_le(v u16)

  // put_u32_be appends v big-endian.
  pub fn (s ByteBuffer) put_u32_be(v u32)

  // put_u32_le appends v little-endian.
  pub fn (s ByteBuffer) put_u32_le(v u32)

  // put_u64_be appends v big-endian.
  pub fn (s ByteBuffer) put_u64_be(v u64)

  // put_u64_le appends v little-endian.
  pub fn (s ByteBuffer) put_u64_le(v u64)

  // put_u8 appends one byte.
  pub fn (s ByteBuffer) put_u8(v u8)

  // remaining returns the number of unread bytes.
  pub fn (s ByteBuffer) remaining() int

  // rewind returns the cursor to the start without discarding anything.
  pub fn (s ByteBuffer) rewind()

  // write accepts all bytes in buf without storing or modifying them.
  // It returns buf.len, including zero for an empty buffer, and never errors.
  pub fn (s Discard) write(buf []u8) !int

  // read implements Reader for LimitedReader.
  pub fn (s LimitedReader) read(mut buf []u8) !int

  // next returns the next line, or `none` when the stream is exhausted.
  pub fn (s LineIterator) next() ?string

  // read implements Reader for MultiReader. Only Eof advances to the next reader;
  // other errors and zero-byte reads leave the current reader in place.
  pub fn (s MultiReader) read(mut buf []u8) !int

  // write writes to all writers of the MultiWriter. Returns the length of bytes
  // written. If any writer fails to write the full length an error is returned
  // and writing to other writers stops. If any writer returns an error the error
  // is returned immediately and writing to other writers stops.
  pub fn (s MultiWriter) write(buf []u8) !int

  // close closes the reader; subsequent writes return an error.
  pub fn (s PipeReader) close()

  // close_with_error closes the reader and wakes blocked operations.
  // Writes receive err while the writer remains open. The first reader error is retained.
  pub fn (s PipeReader) close_with_error(err IError)

  // read waits for data or a close. A closed writer yields its first error, or Eof.
  // A closed reader yields a pipe-closed error. Empty reads always return zero.
  pub fn (s PipeReader) read(mut buf []u8) !int

  // close closes the writer; subsequent reads return Eof.
  pub fn (s PipeWriter) close()

  // close_with_error closes the writer and wakes blocked operations.
  // Reads receive err while the reader remains open. The first writer error is retained.
  pub fn (s PipeWriter) close_with_error(err IError)

  // write waits until readers consume every byte, returning the full count on success.
  // A close may interrupt it after partial consumption; the error result has no byte count.
  // Empty writes always return zero. The caller must not mutate buf until write returns.
  pub fn (s PipeWriter) write(buf []u8) !int

  // read reads up to `buf.len` bytes into `buf`. It returns
  // the number of bytes read or any error encountered.
  pub fn (s ReaderWriterImpl) read(mut buf []u8) !int

  // write writes `buf.len` bytes from `buf` to the underlying
  // data stream. It returns the number of bytes written or any error
  // encountered.
  pub fn (s ReaderWriterImpl) write(buf []u8) !int

  // read implements Reader for SectionReader.
  pub fn (s SectionReader) read(mut buf []u8) !int

  // read implements Reader for TeeReader.
  pub fn (s TeeReader) read(mut buf []u8) !int

  // copy copies from src to dst until src reports Eof, returning the bytes copied.
  // It uses a 32 KiB buffer and retries short writes. Other errors propagate.
  // Invalid counts and zero-byte reads or writes return errors, possibly after partial output.
  pub fn copy(mut dst Writer, mut src Reader) !i64

  // copy_buffer copies from src to dst using the provided buffer.
  // An empty buffer is replaced with a 32 KiB buffer. Otherwise its length is unchanged.
  // Reader Eof completes the copy; other errors propagate. Short writes are retried.
  // Invalid counts and zero-byte reads or writes return errors, possibly after partial output.
  pub fn copy_buffer(mut dst Writer, mut src Reader, mut buf []u8) !i64

  // copy_bytes copies bytes from src into dst and returns the number copied.
  // It copies min(dst.len, src.len) bytes without growing dst. The slices may overlap.
  pub fn copy_bytes(mut dst []u8, src []u8) int

  // copy_n copies n bytes from src to dst.
  // A nonpositive n succeeds without reading or writing. Early Eof is an error.
  // Short writes are retried; invalid counts and zero-byte reads or writes are errors.
  // Errors may leave partial output in dst.
  pub fn copy_n(mut dst Writer, mut src Reader, n i64) !i64

  // cp copies from `src` to `dst` by allocating
  // a maximum of 1024 bytes buffer for reading
  // until either EOF is reached on `src` or an error occurs.
  // An error is returned if an error is encountered during write.
  pub fn cp(mut src Reader, mut dst Writer, params CopySettings) !

  // limited_reader wraps r so that at most n further bytes can be read.
  pub fn limited_reader(r Reader, n i64) LimitedReader

  // make_readerwriter takes a rstream and a wstream and makes
  // an rwstream with them.
  pub fn make_readerwriter(r Reader, w Writer) ReaderWriterImpl

  // multi_reader returns a reader over the concatenation of readers.
  pub fn multi_reader(readers []Reader) MultiReader

  // new_buffered_reader creates a new BufferedReader.
  pub fn new_buffered_reader(o BufferedReaderConfig) &BufferedReader

  // new_buffered_writer creates a new BufferedWriter with the specified BufferedWriterConfig.
  // Returns an error when cap is 0 or negative.
  pub fn new_buffered_writer(o BufferedWriterConfig) !&BufferedWriter

  // new_byte_buffer creates an empty ByteBuffer with the given initial capacity.
  pub fn new_byte_buffer(cap int) &ByteBuffer

  // new_multi_writer returns a Writer that writes to all writers. The write
  // function of the returned Writer writes to all writers of the MultiWriter,
  // returns the length of bytes written, and if any writer fails to write the
  // full length an error is returned and writing to other writers stops, and if
  // any writer returns an error the error is returned immediately and writing to
  // other writers stops.
  pub fn new_multi_writer(writers ...Writer) Writer

  // pipe creates a synchronous in-memory pipe.
  // Each write blocks until one or more reads consume all of its bytes or either end closes.
  // Concurrent reads, writes, and closes are safe. Separate writes never interleave.
  pub fn pipe() (&PipeReader, &PipeWriter)

  // read_all reads all bytes from a reader until either a 0 length read
  // or if read_to_end_of_stream is true then the end of the stream (`none`).
  pub fn read_all(config ReadAllConfig) ![]u8

  // read_any reads any available bytes from a reader
  // (until the reader returns a read of 0 length).
  pub fn read_any(mut r Reader) ![]u8

  // read_byte returns the next byte from a reader, or Eof at the end of the
  // stream. It is the V-idiomatic equivalent of Go's ReadByte default.
  pub fn read_byte(mut r Reader) !u8

  // read_exact reads exactly buf.len bytes into buf, looping over short reads.
  // It returns an Eof error if the stream ends before buf is full.
  // Invalid read counts are rejected; other reader errors propagate unchanged.
  pub fn read_exact(mut r Reader, mut buf []u8) !

  // read_full fills buf completely from r, returning Eof when the stream ends
  // before buf is full. A successful zero-byte read returns a no-progress error.
  pub fn read_full(mut r Reader, mut buf []u8) !

  // section_reader reads exactly `count` bytes from r, then reports Eof.
  pub fn section_reader(r Reader, count i64) SectionReader

  // tee_reader wraps r so that everything read from it is also written to w.
  pub fn tee_reader(r Reader, w Writer) TeeReader

  // write_string writes the contents of s to w, which accepts a slice of bytes.
  // It calls w.write once and returns its byte count or error without retrying
  // a short write. The count is in bytes, not Unicode characters.
  pub fn write_string(mut w Writer, s string) !int

  // RandomReader represents a stream of readable data from at a random location.
  pub interface RandomReader

  // RandomWriter is the interface that wraps the `write_to` method,
  // which writes `buf.len` bytes to the underlying data stream at a random `pos`.
  pub interface RandomWriter

  // Reader represents a stream of data that can be read.
  pub interface Reader

  // ReaderWriter represents a stream that can be read and written.
  pub interface ReaderWriter

  // Seeker is implemented by streams that support random-access repositioning,
  // e.g. os.File (see os.SeekMode for the origin values).
  pub interface Seeker

  // Writer is the interface that wraps the `write` method, which
  // writes `buf.len` bytes to the underlying data stream.
  pub interface Writer

  // BufferedReadLineConfig are options that can be given to the read_line() function.
  pub struct BufferedReadLineConfig {
  pub:

    // line delimiter; default `\n` mode strips both `\n` and `\r\n`
    delim u8

    // maximum returned line length in bytes; 0 means unlimited
    max_len int
  }

  // BufferedReader provides a buffered interface for a reader.
  pub struct BufferedReader {
  pub:

    // whether we reached the end of the upstream reader
    end_of_stream bool

    // total number of bytes read
    total_read int
  }

  // BufferedReaderConfig are options that can be given to a buffered reader.
  pub struct BufferedReaderConfig {
  pub:

    // large for fast reading of big(ish) files
    cap int
    // Set reader when constructing `BufferedReaderConfig`. Used by `new_buffered_reader()`.
    reader Reader

    // how many times to retry before assuming the stream ended
    retries int
  }
  // Represents buffered writer in `io`. Returned by `io.new_buffered_writer()`.
  pub struct BufferedWriter {
  pub:
    // Buffer of `BufferedWriter`. Used by `reset()` and `flush()`.
    buf []u8
  }
  // Options for buffered writer in `io`. Pass to `io.new_buffered_writer()`.
  pub struct BufferedWriterConfig {
  pub:

    // Defaults to `128 * 1024` when omitted from the `BufferedWriterConfig` initializer.
    cap int
    // Set writer when constructing `BufferedWriterConfig`. Used by `new_buffered_writer()`.
    writer Writer
  }

  // ByteBuffer is a cursor-based byte buffer for protocol parsing: producers
  // append with put_*, flip switches to read mode, consumers take with get_*,
  // and compact discards consumed bytes. It is the V-idiomatic equivalent of
  // Java's java.nio.ByteBuffer, minus the limit register: the readable region
  // is always pos..len, and puts always append at the end. Integer codecs are
  // hand-rolled shifts (rather than encoding.binary) to keep io dependency-free.
  pub struct ByteBuffer {
  }

  // CopySettings provides additional options to io.cp
  pub struct CopySettings {
  pub:

    // The buffer size used during the copying. A larger buffer is more performant, but uses more RAM.
    buffer_size int
  }

  // Discard is a stateless Writer that discards all data written to it.
  pub struct Discard {
  }

  // Eof error means that we reach the end of the stream.
  pub struct Eof {
  }

  // LimitedReader reads at most n further bytes from an underlying reader;
  // after that it reports Eof. It is the V-idiomatic equivalent of Go's
  // io.LimitedReader.
  pub struct LimitedReader {
  }

  // LineIterator iterates over the lines of a BufferedReader, one `next` call
  // per line (without the delimiter). Iteration ends with `none` at EOF; any
  // read error likewise ends iteration.
  pub struct LineIterator {
  }

  // MultiReader concatenates several readers in order; when one is exhausted,
  // the next takes over (Go's io.MultiReader).
  pub struct MultiReader {
  }

  // MultiWriter writes to all its writers.
  pub struct MultiWriter {
  pub:
    // Writers of `MultiWriter`. Used by `write()`.
    writers []Writer
  }

  // NotExpected is a generic error that means that we receave a not expected error.
  pub struct NotExpected {
  }

  // PipeReader is the read half of an in-memory pipe.
  pub struct PipeReader {
  }

  // PipeWriter is the write half of an in-memory pipe.
  pub struct PipeWriter {
  }

  // ReadAllConfig allows options to be passed for the behaviour
  // of read_all.
  pub struct ReadAllConfig {
  pub:
    // Controls read to end of stream for `ReadAllConfig`. Used by `read_all()`.
    read_to_end_of_stream bool
    // Set reader when constructing `ReadAllConfig`. Used by `read_all()`.
    reader Reader
  }

  // ReadLineLimitError is returned when read_line exceeds its configured max_len.
  pub struct ReadLineLimitError {
  }

  // SectionReader reads a fixed window of an underlying reader and then
  // reports Eof, without the RandomReader tracking of Go's io.SectionReader
  // (read-only direction).
  pub struct SectionReader {
  }

  // TeeReader mirrors every byte read into a writer as well as returning it.
  // Write failures surface through read, like Go's io.TeeReader.
  pub struct TeeReader {
  }
