import "core:encoding/csv"

// Use `import "core:encoding/csv"` for CSV support. The module provides `is_io_error`, `iterator_last_error`, `iterator_next` and `read`.
package encoding_csv

  // is_io_error checks whether an Error is a specific io.Error kind
  is_io_error :: proc(err: Error, io_err: io.Error) -> bool

  // Get the error that ended the iterator loop. It is `.EOF` after a complete read.
  iterator_last_error :: proc(r: Reader) -> (err: Error)

  // Returns a record at a time, with the line it ends on, counting from 0.
  iterator_next :: proc(r: ^Reader) -> (record: []string, idx: int, err: Error, more: bool)

  // read reads a single record (a slice of fields) from r
  read :: proc(r: ^Reader, allocator := context.allocator) -> (record: []string, err: Error)

  // read_all reads all the remaining records from r. Each record is a slice of fields. read_all is defined to read until an EOF, and does not treat EOF as an error
  read_all :: proc(r: ^Reader, allocator := context.allocator) -> ([][]string, Error)

  // read_all_from_string reads all the records from the provided input.
  read_all_from_string :: proc(input: string, records_allocator := context.allocator, buffer_allocator := context.allocator) -> ([][]string, Error)

  // read_from_string reads a single record (a slice of fields) from the provided input. n is the number of bytes it consumed: the rest of the input is input[n:].
  read_from_string :: proc(input: string, record_allocator := context.allocator, buffer_allocator := context.allocator) -> (record: []string, n: int, err: Error)

  // reader_destroy destroys a Reader
  reader_destroy :: proc(r: ^Reader)

  // reader_init initializes a new Reader from r
  reader_init :: proc(reader: ^Reader, r: io.Reader, buffer_allocator := context.allocator)

  // reader_init_with_string initializes a new Reader from s
  reader_init_with_string :: proc(reader: ^Reader, s: string, buffer_allocator := context.allocator)

  // write writes a single CSV record to w with any necessary quoting. A record is a slice of strings, where each string is a single field. A record of one empty field is written as "" so that it reads back.
  write :: proc(w: ^Writer, record: []string) -> io.Error

  // write_all writes multiple CSV records to w using write, and then flushes (if necessary).
  write_all :: proc(w: ^Writer, records: [][]string) -> io.Error

  // writer_flush flushes the underlying io.Writer. If the underlying io.Writer does not support flush, nil is returned.
  writer_flush :: proc(w: ^Writer) -> io.Error

  // writer_init initializes a Writer that writes to w
  writer_init :: proc(writer: ^Writer, w: io.Writer)
