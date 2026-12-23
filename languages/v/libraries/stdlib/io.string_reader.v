// Use `import io.string_reader` for string reader support. The module provides `StringReader` and `StringReaderParams`.
module string_reader

  // fill_bufer tries to read data into the buffer until either a 0 length read or if read_to_end_of_stream
  // is true then the end of the stream. It returns the number of bytes read
  pub fn (s StringReader) fill_buffer(read_till_end_of_stream bool) !int

  // fill_buffer_until tries read `n` amount of bytes from the reader into the buffer
  // and returns the actual number of bytes read
  pub fn (s StringReader) fill_buffer_until(n int) !int

  // flush clears the stringbuilder and returns the resulting string and the stringreaders
  // offset is reset to 0
  pub fn (s StringReader) flush() string

  // free frees the memory block used for the string builders buffer,
  // a new string builder with size 0 is initialized and the stringreaders offset is reset to 0
  pub fn (s StringReader) free()

  // get_data returns a copy of the buffer
  pub fn (s StringReader) get_data() []u8

  // get get_part returns a copy of a part of the buffer from `start` till `start` + `n`
  pub fn (s StringReader) get_part(start int, n int) ![]u8

  // get_string produces a string from all the bytes in the buffer
  pub fn (s StringReader) get_string() string

  // get_string_part produces a string from `start` till `start` + `n` of the buffer
  pub fn (s StringReader) get_string_part(start int, n int) !string

  // needs_fill returns whether the buffer needs refilling
  pub fn (s StringReader) needs_fill() bool

  // needs_fill_until returns whether the buffer needs refilling in order to read
  // `n` bytes
  pub fn (s StringReader) needs_fill_until(n int) bool

  // read implements the Reader interface
  pub fn (s StringReader) read(mut buf []u8) !int

  // read_all reads all bytes from a reader until either a 0 length read or if read_to_end_of_stream
  // is true then the end of the stream. It produces a string from the read data
  pub fn (s StringReader) read_all(read_till_end_of_stream bool) !string

  // read_all_bytes reads all bytes from a reader until either a 0 length read or if read_to_end_of_stream
  // is true then the end of the stream. It returns a copy of the read data
  pub fn (s StringReader) read_all_bytes(read_till_end_of_stream bool) ![]u8

  // read_bytes tries to read n amount of bytes from the reader
  pub fn (s StringReader) read_bytes(n int) ![]u8

  // read_line attempts to read a line from the reader.
  // It reads until it finds the specified delimiter or the end of stream.
  // The returned string does not include the delimiter.
  // When the delimiter is `\n`, a preceding `\r` is treated as part of CRLF
  // and is also omitted from the returned string.
  pub fn (s StringReader) read_line(config io.BufferedReadLineConfig) !string

  // read_bytes tries to read `n` amount of bytes from the reader and produces a string
  // from the read data
  pub fn (s StringReader) read_string(n int) !string

  // write implements the Writer interface
  pub fn (s StringReader) write(buf []u8) !int

  // new creates a new StringReader and sets the string builder size to `initial_size`.
  // If a source
  pub fn StringReader.new(params StringReaderParams) StringReader

  // StringReader is able to read data from a Reader interface and/or source string to a dynamically
  // growing buffer using a string builder. Unlike the BufferedReader, StringReader will
  // keep the entire contents of the buffer in memory, allowing the incoming data to be reused
  // and read in an efficient matter. The StringReader will not set a maximum capacity to the string
  // builders buffer and could grow very large.
  pub struct StringReader {
  pub:
    // Builder of `StringReader`. Used by `needs_fill()` and `needs_fill_until()`.
    builder strings.Builder

    // whether we reached the end of the upstream reader
    end_of_stream bool
  }
  // Options for string reader in `io.string_reader`. Inspect `initial_size`, `reader` and `source` on an instance.
  pub struct StringReaderParams {
  pub:

    // if no source is given the string builder is initialized with this size
    initial_size int

    // the reader interface
    reader ?io.Reader

    // initialize the builder with this source string
    source ?string
  }
