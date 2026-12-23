import "core:bytes"

// Use `import "core:bytes"` for bytes support. The module provides `alias`, `alias_inexactly`, `buffer_capacity` and `buffer_destroy`.
package bytes

  // alias returns true if and only if (⟺) a and b have a non-zero length, and any part of a overlaps with b.
  alias :: proc(a, b: []byte) -> bool

  // alias_inexactly returns true if and only if (⟺) a and b have a non-zero length, the base pointer of a and b are NOT equal, and any part of a overlaps with b (ie: `alias(a, b)` with an exception that returns false for `a == b`, `b = a[:len(a)-69]` and similar conditions).
  alias_inexactly :: proc(a, b: []byte) -> bool
  // Report how many entries fit in the current storage before growth is necessary. Returns `cap(b.buf)`.
  buffer_capacity :: proc(b: ^Buffer) -> int
  // Release the resources held by this instance. Outstanding references to its internal storage become invalid.
  buffer_destroy :: proc(b: ^Buffer)
  // Buffer grow for `bytes`. [Source](https://github.com/odin-lang/Odin/blob/master/core/bytes/buffer.odin#L138)
  buffer_grow :: proc(b: ^Buffer, n: int, loc := #caller_location)
  // Initialize the receiver before first use. Pair with its cleanup operation when the receiver owns allocated storage.
  buffer_init :: proc(b: ^Buffer, buf: []byte, loc := #caller_location)
  // Buffer init allocator for `bytes`. Updates `b.buf`. [Source](https://github.com/odin-lang/Odin/blob/master/core/bytes/buffer.odin#L40)
  buffer_init_allocator :: proc(b: ^Buffer, len, cap: int, allocator := context.allocator, loc := #caller_location)
  // Buffer init string for `bytes`. [Source](https://github.com/odin-lang/Odin/blob/master/core/bytes/buffer.odin#L35)
  buffer_init_string :: proc(b: ^Buffer, s: string, loc := #caller_location)
  // Test whether the collection contains no entries. This is independent of allocated capacity.
  buffer_is_empty :: proc(b: ^Buffer) -> bool
  // Return the current element count. Allocated capacity can be larger than the logical length.
  buffer_length :: proc(b: ^Buffer) -> int
  // Advance the iterator and retrieve its next entry. Check for exhaustion before using the result.
  buffer_next :: proc(b: ^Buffer, n: int) -> []byte
  // Read bytes from the buffer. Check the result before advancing to the next item. Inspect `err` before consuming the other returned values.
  buffer_read :: proc(b: ^Buffer, p: []byte) -> (n: int, err: io.Error)
  // Read at from the buffer. Use the explicit offset for random access. Inspect `err` before consuming the other returned values.
  buffer_read_at :: proc(b: ^Buffer, p: []byte, offset: int) -> (n: int, err: io.Error)
  // Read byte from the buffer. Check the result before advancing to the next item.
  buffer_read_byte :: proc(b: ^Buffer) -> (byte, io.Error)
  // Read bytes from the buffer. Check the result before advancing to the next item. Inspect `err` before consuming the other returned values.
  buffer_read_bytes :: proc(b: ^Buffer, delim: byte) -> (line: []byte, err: io.Error)
  // Read from from the buffer. Check the result before advancing to the next item. Inspect `err` before consuming the other returned values.
  buffer_read_from :: proc(b: ^Buffer, r: io.Reader) -> (n: i64, err: io.Error)
  // Read ptr from the buffer. Check the result before advancing to the next item. Returns `buffer_read(b, ([^]byte)(ptr)[:size])`.
  buffer_read_ptr :: proc(b: ^Buffer, ptr: rawptr, size: int) -> (n: int, err: io.Error)
  // Read rune from the buffer. Check the result before advancing to the next item. Inspect `err` before consuming the other returned values.
  buffer_read_rune :: proc(b: ^Buffer) -> (r: rune, size: int, err: io.Error)
  // Read slice from the buffer. Check the result before advancing to the next item. Inspect `err` before consuming the other returned values.
  buffer_read_slice :: proc(b: ^Buffer, slice: $S/[]$T) -> (n: int, err: io.Error)
  // Read string from the buffer. Check the result before advancing to the next item. Inspect `err` before consuming the other returned values.
  buffer_read_string :: proc(b: ^Buffer, delim: byte) -> (line: string, err: io.Error)
  // Buffer reset for `bytes`. Updates `b.last_read` and `b.off`. [Source](https://github.com/odin-lang/Odin/blob/master/core/bytes/buffer.odin#L79)
  buffer_reset :: proc(b: ^Buffer)
  // Move the cursor to the requested offset using the selected reference position.
  buffer_seek :: proc(b: ^Buffer, offset: i64, whence: io.Seek_From) -> (i64, io.Error)
  // Convert buffer to bytes. Returns `b.buf[b.off:]`.
  buffer_to_bytes :: proc(b: ^Buffer) -> []byte
  // Convert buffer to stream.
  buffer_to_stream :: proc(b: ^Buffer) -> (s: io.Stream)
  // Convert buffer to string.
  buffer_to_string :: proc(b: ^Buffer) -> string
  // Buffer truncate for `bytes`. Updates `b.last_read`. [Source](https://github.com/odin-lang/Odin/blob/master/core/bytes/buffer.odin#L86)
  buffer_truncate :: proc(b: ^Buffer, n: int)
  // Buffer unread byte for `bytes`. When `b.last_read == .Invalid`, returns `.Invalid_Unread`. [Source](https://github.com/odin-lang/Odin/blob/master/core/bytes/buffer.odin#L318)
  buffer_unread_byte :: proc(b: ^Buffer) -> io.Error
  // Buffer unread rune for `bytes`. When `b.last_read <= .Invalid`, returns `.Invalid_Unread`. [Source](https://github.com/odin-lang/Odin/blob/master/core/bytes/buffer.odin#L329)
  buffer_unread_rune :: proc(b: ^Buffer) -> io.Error
  // Write bytes to the buffer. Check the result before advancing to the next item. Inspect `err` before consuming the other returned values.
  buffer_write :: proc(b: ^Buffer, p: []byte, loc := #caller_location) -> (n: int, err: io.Error)
  // Write at to the buffer. Use the explicit offset for random access. Inspect `err` before consuming the other returned values.
  buffer_write_at :: proc(b: ^Buffer, p: []byte, offset: int, loc := #caller_location) -> (n: int, err: io.Error)
  // Write byte to the buffer. Check the result before advancing to the next item.
  buffer_write_byte :: proc(b: ^Buffer, c: byte, loc := #caller_location) -> io.Error
  // Write ptr to the buffer. Check the result before advancing to the next item. Returns `buffer_write(b, ([^]byte)(ptr)[:size], loc=loc)`.
  buffer_write_ptr :: proc(b: ^Buffer, ptr: rawptr, size: int, loc := #caller_location) -> (n: int, err: io.Error)
  // Write rune to the buffer. Check the result before advancing to the next item. Inspect `err` before consuming the other returned values.
  buffer_write_rune :: proc(b: ^Buffer, r: rune, loc := #caller_location) -> (n: int, err: io.Error)
  // Write slice to the buffer. Check the result before advancing to the next item. Inspect `err` before consuming the other returned values.
  buffer_write_slice :: proc(b: ^Buffer, slice: $S/[]$T, loc := #caller_location) -> (n: int, err: io.Error)
  // Write string to the buffer. Check the result before advancing to the next item. Inspect `err` before consuming the other returned values.
  buffer_write_string :: proc(b: ^Buffer, s: string, loc := #caller_location) -> (n: int, err: io.Error)
  // Write to to the buffer. Check the result before advancing to the next item. Inspect `err` before consuming the other returned values.
  buffer_write_to :: proc(b: ^Buffer, w: io.Writer) -> (n: i64, err: io.Error)

  // centre_justify returns a byte slice with a pad byte slice at boths sides if the str's rune length is smaller than length
  centre_justify :: proc(str: []byte, length: int, pad: []byte, allocator := context.allocator, loc := #caller_location) -> (res: []byte, err: runtime.Allocator_Error)
  // Clone for `bytes`. The allocator determines the lifetime of the returned storage. [Source](https://github.com/odin-lang/Odin/blob/master/core/bytes/bytes.odin#L37)
  clone :: proc(s: []byte, allocator := context.allocator, loc := #caller_location) -> []byte
  // Clone safe for `bytes`. The allocator determines the lifetime of the returned storage. [Source](https://github.com/odin-lang/Odin/blob/master/core/bytes/bytes.odin#L43)
  clone_safe :: proc(s: []byte, allocator := context.allocator, loc := #caller_location) -> (data: []byte, err: runtime.Allocator_Error)

  // Compares two []byte, returning a value representing which one comes first lexiographically. Returns: -1 for `lhs`, 1 for `rhs`, or 0 if they are equal.
  compare :: proc(lhs, rhs: []byte) -> int
  // Combine the slices in input order into a single continuous result.
  concatenate :: proc(a: [][]byte, allocator := context.allocator, loc := #caller_location) -> []byte
  // Concatenate safe for `bytes`. When `len(a) == 0`, returns `nil, nil`. The allocator determines the lifetime of the returned storage. [Source](https://github.com/odin-lang/Odin/blob/master/core/bytes/bytes.odin#L219)
  concatenate_safe :: proc(a: [][]byte, allocator := context.allocator, loc := #caller_location) -> (data: []byte, err: runtime.Allocator_Error)
  // Test whether the supplied value occurs in the input.
  contains :: proc(s, substr: []byte) -> bool
  // Returns `index_any(s, chars) >= 0`.
  contains_any :: proc(s, chars: []byte) -> bool
  // Contains rune for `bytes`. When `c == r`, returns `offset`. [Source](https://github.com/odin-lang/Odin/blob/master/core/bytes/bytes.odin#L80)
  contains_rune :: proc(s: []byte, r: rune) -> int
  // Count matching elements without allocating a filtered copy.
  count :: proc(s, substr: []byte) -> int
  // Compare the operands for equality. For sequences the length and order of the elements matter.
  equal :: proc(a, b: []byte) -> bool
  // Equal fold for `bytes`. Usage: `bytes.equal_fold(u, v)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/bytes/bytes.odin#L107)
  equal_fold :: proc(u, v: []byte) -> bool
  // Expand tabs for `bytes`. When `s == nil`, returns `nil, nil`. The allocator determines the lifetime of the returned storage. [Source](https://github.com/odin-lang/Odin/blob/master/core/bytes/bytes.odin#L1267)
  expand_tabs :: proc(s: []byte, tab_size: int, allocator := context.allocator, loc := #caller_location) -> (res: []byte, err: runtime.Allocator_Error)

  // fields splits the byte slice s around each instance of one or more consecutive white space character, defined by unicode.is_space returning a slice of subslices of s or an empty slice if s only contains white space
  fields :: proc(s: []byte, allocator := context.allocator, loc := #caller_location) -> [][]byte

  // fields_proc splits the byte slice s at each run of unicode code points `ch` satisfying f(ch) returns a slice of subslices of s If all code points in s satisfy f(ch) or string is empty, an empty slice is returned
  fields_proc :: proc(s: []byte, f: proc(rune) -> bool, allocator := context.allocator, loc := #caller_location) -> [][]byte
  // Test whether the beginning of the input matches the supplied prefix.
  has_prefix :: proc(s, prefix: []byte) -> bool
  // Test whether the end of the input matches the supplied suffix.
  has_suffix :: proc(s, suffix: []byte) -> bool
  // Index for `bytes`. Usage: `bytes.index(s, substr)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/bytes/bytes.odin#L633)
  index :: proc(s, substr: []byte) -> int
  // Index any for `bytes`. When `chars == nil`, returns `-1`. [Source](https://github.com/odin-lang/Odin/blob/master/core/bytes/bytes.odin#L731)
  index_any :: proc(s, chars: []byte) -> int

  // Scan a slice of bytes for a specific byte.
  index_byte :: proc(s: []byte, c: byte) -> (index: int)
  // Index proc for `bytes`. When `p(r) == truth`, returns `i`. [Source](https://github.com/odin-lang/Odin/blob/master/core/bytes/bytes.odin#L917)
  index_proc :: proc(s: []byte, p: proc(rune) -> bool, truth := true) -> int
  // Index proc with state for `bytes`. When `p(state, r) == truth`, returns `i`. [Source](https://github.com/odin-lang/Odin/blob/master/core/bytes/bytes.odin#L926)
  index_proc_with_state :: proc(s: []byte, p: proc(rawptr, rune) -> bool, state: rawptr, truth := true) -> int
  // Index rune for `bytes`. When `c == utf8.RUNE_ERROR`, returns `i`. [Source](https://github.com/odin-lang/Odin/blob/master/core/bytes/bytes.odin#L968)
  index_rune :: proc(s: []byte, r: rune) -> int
  // Test whether the input is ASCII space under the rules of `bytes`.
  is_ascii_space :: proc(r: rune) -> bool
  // Test whether the input is in cutset under the rules of `bytes`.
  is_in_cutset :: proc(state: rawptr, r: rune) -> bool
  // Test whether the input is null under the rules of `bytes`. Returns `r == 0x0000`.
  is_null :: proc(r: rune) -> bool
  // Test whether the input is space under the rules of `bytes`.
  is_space :: proc(r: rune) -> bool
  // Join for `bytes`. When `len(a) == 0`, returns `nil`. The allocator determines the lifetime of the returned storage. [Source](https://github.com/odin-lang/Odin/blob/master/core/bytes/bytes.odin#L164)
  join :: proc(a: [][]byte, sep: []byte, allocator := context.allocator, loc := #caller_location) -> []byte
  // Join safe for `bytes`. When `len(a) == 0`, returns `nil, nil`. The allocator determines the lifetime of the returned storage. [Source](https://github.com/odin-lang/Odin/blob/master/core/bytes/bytes.odin#L183)
  join_safe :: proc(a: [][]byte, sep: []byte, allocator := context.allocator, loc := #caller_location) -> (data: []byte, err: runtime.Allocator_Error)
  // Last index for `bytes`. Usage: `bytes.last_index(s, substr)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/bytes/bytes.odin#L683)
  last_index :: proc(s, substr: []byte) -> int
  // Last index any for `bytes`. When `chars == nil`, returns `-1`. [Source](https://github.com/odin-lang/Odin/blob/master/core/bytes/bytes.odin#L754)
  last_index_any :: proc(s, chars: []byte) -> int

  // Scan a slice of bytes for a specific byte, starting from the end and working backwards to the start.
  last_index_byte :: proc(s: []byte, c: byte) -> int
  // Last index proc for `bytes`. When `p(r) == truth`, returns `i`. [Source](https://github.com/odin-lang/Odin/blob/master/core/bytes/bytes.odin#L935)
  last_index_proc :: proc(s: []byte, p: proc(rune) -> bool, truth := true) -> int
  // Last index proc with state for `bytes`. When `p(state, r) == truth`, returns `i`. [Source](https://github.com/odin-lang/Odin/blob/master/core/bytes/bytes.odin#L947)
  last_index_proc_with_state :: proc(s: []byte, p: proc(rawptr, rune) -> bool, state: rawptr, truth := true) -> int

  // left_justify returns a byte slice with a pad byte slice at right side if the str's rune length is smaller than length
  left_justify :: proc(str: []byte, length: int, pad: []byte, allocator := context.allocator, loc := #caller_location) -> (res: []byte, err: runtime.Allocator_Error)
  // Partition for `bytes`. Usage: `bytes.partition(str, sep)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/bytes/bytes.odin#L1312)
  partition :: proc(str, sep: []byte) -> (head, match, tail: []byte)
  // Pointer from bytes for `bytes`. Usage: `bytes.ptr_from_bytes(str)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/bytes/bytes.odin#L50)
  ptr_from_bytes :: proc(str: []byte) -> ^byte
  // Initialize the receiver before first use. Pair with its cleanup operation when the receiver owns allocated storage.
  reader_init :: proc(r: ^Reader, s: []byte) -> io.Stream
  // Return the current element count. Allocated capacity can be larger than the logical length.
  reader_length :: proc(r: ^Reader) -> int
  // Read bytes at the current position. Check for end of input before continuing. Inspect `err` before consuming the other returned values.
  reader_read :: proc(r: ^Reader, p: []byte) -> (n: int, err: io.Error)
  // Read at at the current position. Check for end of input before continuing. Inspect `err` before consuming the other returned values.
  reader_read_at :: proc(r: ^Reader, p: []byte, off: i64) -> (n: int, err: io.Error)
  // Read the next byte and advance the stream on success. Handle the end of input before consuming the value.
  reader_read_byte :: proc(r: ^Reader) -> (byte, io.Error)
  // Read pointer at the current position. Check for end of input before continuing. Inspect `err` before consuming the other returned values.
  reader_read_ptr :: proc(r: ^Reader, data: rawptr, len: int) -> (n: int, err: io.Error)
  // Read pointer at at the current position. Check for end of input before continuing. Inspect `err` before consuming the other returned values.
  reader_read_ptr_at :: proc(r: ^Reader, data: rawptr, len: int, off: i64) -> (n: int, err: io.Error)
  // Read rune at the current position. Check for end of input before continuing. Inspect `err` before consuming the other returned values.
  reader_read_rune :: proc(r: ^Reader) -> (ch: rune, size: int, err: io.Error)
  // Read slice at the current position. Check for end of input before continuing. Inspect `err` before consuming the other returned values.
  reader_read_slice :: proc(r: ^Reader, slice: $T/[]$S) -> (n: int, err: io.Error)
  // Read slice at at the current position. Check for end of input before continuing. Inspect `err` before consuming the other returned values.
  reader_read_slice_at :: proc(r: ^Reader, slice: $T/[]$S, off: i64) -> (n: int, err: io.Error)
  // Move the cursor to the requested offset using the selected reference position.
  reader_seek :: proc(r: ^Reader, offset: i64, whence: io.Seek_From) -> (i64, io.Error)
  // Returns `i64(len(r.s))`.
  reader_size :: proc(r: ^Reader) -> i64
  // Convert reader to stream.
  reader_to_stream :: proc(r: ^Reader) -> (s: io.Stream)
  // Reader unread byte for `bytes`. When `r.i <= 0`, returns `.Invalid_Unread`. [Source](https://github.com/odin-lang/Odin/blob/master/core/bytes/reader.odin#L94)
  reader_unread_byte :: proc(r: ^Reader) -> io.Error
  // Reader unread rune for `bytes`. When `r.i <= 0`, returns `.Invalid_Unread`. [Source](https://github.com/odin-lang/Odin/blob/master/core/bytes/reader.odin#L116)
  reader_unread_rune :: proc(r: ^Reader) -> io.Error
  // Append to to the buffer and advance the write position by the amount accepted. Inspect `err` before consuming the other returned values.
  reader_write_to :: proc(r: ^Reader, w: io.Writer) -> (n: i64, err: io.Error)
  // Remove the matching entry from the collection. References into the affected storage can become invalid. The allocator determines the lifetime of the returned storage.
  remove :: proc(s, key: []byte, n: int, allocator := context.allocator, loc := #caller_location) -> (output: []byte, was_allocation: bool)
  // Remove the supplied values from the receiver. Values that are already absent do not need to be inserted first.
  remove_all :: proc(s, key: []byte, allocator := context.allocator, loc := #caller_location) -> (output: []byte, was_allocation: bool)
  // Build a sequence by repeating the supplied input the specified number of times.
  repeat :: proc(s: []byte, count: int, allocator := context.allocator, loc := #caller_location) -> []byte

  // if n < 0, no limit on the number of replacements on allocation failure, `output` is empty and `was_allocation` is `false`
  replace :: proc(s, old, new: []byte, n: int, allocator := context.allocator, loc := #caller_location) -> (output: []byte, was_allocation: bool)
  // Returns `replace(s, old, new, -1, allocator, loc)`.
  replace_all :: proc(s, old, new: []byte, allocator := context.allocator, loc := #caller_location) -> (output: []byte, was_allocation: bool)
  // Reverse the order of the elements, exchanging the first with the last and so on.
  reverse :: proc(s: []byte, allocator := context.allocator, loc := #caller_location) -> (res: []byte, err: runtime.Allocator_Error)

  // right_justify returns a byte slice with a pad byte slice at left side if the str's rune length is smaller than length
  right_justify :: proc(str: []byte, length: int, pad: []byte, allocator := context.allocator, loc := #caller_location) -> (res: []byte, err: runtime.Allocator_Error)
  // Rune count for `bytes`. Delegates to `utf8.rune_count(s)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/bytes/bytes.odin#L98)
  rune_count :: proc(s: []byte) -> int

  // Scrubs invalid utf-8 characters and replaces them with the replacement string Adjacent invalid bytes are only replaced once
  scrub :: proc(s: []byte, replacement: []byte, allocator := context.allocator, loc := #caller_location) -> (res: []byte, err: runtime.Allocator_Error)
  // Returns `_split(s, sep, 0, -1, allocator, loc)`.
  split :: proc(s, sep: []byte, allocator := context.allocator, loc := #caller_location) -> [][]byte
  // Returns `_split(s, sep, len(sep), -1, allocator, loc)`.
  split_after :: proc(s, sep: []byte, allocator := context.allocator, loc := #caller_location) -> [][]byte
  // Returns `_split_iterator(s, sep, len(sep))`.
  split_after_iterator :: proc(s: ^[]byte, sep: []byte) -> ([]byte, bool)
  // Returns `_split(s, sep, len(sep), n, allocator, loc)`.
  split_after_n :: proc(s, sep: []byte, n: int, allocator := context.allocator, loc := #caller_location) -> [][]byte
  // Returns `_split_safe(s, sep, len(sep), n, allocator, loc)`.
  split_after_n_safe :: proc(s, sep: []byte, n: int, allocator := context.allocator, loc := #caller_location) -> (res: [][]byte, err: runtime.Allocator_Error)
  // Returns `_split_safe(s, sep, len(sep), -1, allocator, loc)`.
  split_after_safe :: proc(s, sep: []byte, allocator := context.allocator, loc := #caller_location) -> (res: [][]byte, err: runtime.Allocator_Error)
  // Returns `_split_iterator(s, sep, 0)`.
  split_iterator :: proc(s: ^[]byte, sep: []byte) -> ([]byte, bool)
  // Split multi for `bytes`. When `len(s) == 0 || len(substrs) <= 0`, returns `nil`. The allocator determines the lifetime of the returned storage. [Source](https://github.com/odin-lang/Odin/blob/master/core/bytes/bytes.odin#L1096)
  split_multi :: proc(s: []byte, substrs: [][]byte, skip_empty := false, allocator := context.allocator, loc := #caller_location) -> [][]byte
  // Split multi iterator for `bytes`. When `s == nil || len(s) == 0 || len(substrs) <= 0`, returns `nil, false`. [Source](https://github.com/odin-lang/Odin/blob/master/core/bytes/bytes.odin#L1172)
  split_multi_iterator :: proc(s: ^[]byte, substrs: [][]byte, skip_empty := false) -> ([]byte, bool)
  // Returns `_split(s, sep, 0, n, allocator, loc)`.
  split_n :: proc(s, sep: []byte, n: int, allocator := context.allocator, loc := #caller_location) -> [][]byte
  // Returns `_split_safe(s, sep, 0, n, allocator, loc)`.
  split_n_safe :: proc(s, sep: []byte, n: int, allocator := context.allocator, loc := #caller_location) -> (res: [][]byte, err: runtime.Allocator_Error)
  // Returns `_split_safe(s, sep, 0, -1, allocator, loc)`.
  split_safe :: proc(s, sep: []byte, allocator := context.allocator, loc := #caller_location) -> (res: [][]byte, err: runtime.Allocator_Error)
  // Returns `trim_right(trim_left(s, cutset), cutset)`.
  trim :: proc(s: []byte, cutset: []byte) -> []byte
  // Trim left for `bytes`. When `s == nil || cutset == nil`, returns `s`. [Source](https://github.com/odin-lang/Odin/blob/master/core/bytes/bytes.odin#L1035)
  trim_left :: proc(s: []byte, cutset: []byte) -> []byte
  // Returns `trim_left_proc(s, is_null)`.
  trim_left_null :: proc(s: []byte) -> []byte
  // Trim left proc for `bytes`. When `i == -1`, returns `nil`. [Source](https://github.com/odin-lang/Odin/blob/master/core/bytes/bytes.odin#L959)
  trim_left_proc :: proc(s: []byte, p: proc(rune) -> bool) -> []byte
  // Trim left proc with state for `bytes`. When `i == -1`, returns `nil`. [Source](https://github.com/odin-lang/Odin/blob/master/core/bytes/bytes.odin#L990)
  trim_left_proc_with_state :: proc(s: []byte, p: proc(rawptr, rune) -> bool, state: rawptr) -> []byte
  // Returns `trim_left_proc(s, is_space)`.
  trim_left_space :: proc(s: []byte) -> []byte
  // Returns `trim_right_null(trim_left_null(s))`.
  trim_null :: proc(s: []byte) -> []byte
  // Trim prefix for `bytes`. Usage: `bytes.trim_prefix(s, prefix)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/bytes/bytes.odin#L1082)
  trim_prefix :: proc(s, prefix: []byte) -> []byte
  // Trim right for `bytes`. When `s == nil || cutset == nil`, returns `s`. [Source](https://github.com/odin-lang/Odin/blob/master/core/bytes/bytes.odin#L1044)
  trim_right :: proc(s: []byte, cutset: []byte) -> []byte
  // Returns `trim_right_proc(s, is_null)`.
  trim_right_null :: proc(s: []byte) -> []byte
  // Trim right proc for `bytes`. Usage: `bytes.trim_right_proc(s, p)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/bytes/bytes.odin#L998)
  trim_right_proc :: proc(s: []byte, p: proc(rune) -> bool) -> []byte
  // Trim right proc with state for `bytes`. Usage: `bytes.trim_right_proc_with_state(s, p, state)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/bytes/bytes.odin#L1009)
  trim_right_proc_with_state :: proc(s: []byte, p: proc(rawptr, rune) -> bool, state: rawptr) -> []byte
  // Returns `trim_right_proc(s, is_space)`.
  trim_right_space :: proc(s: []byte) -> []byte
  // Returns `trim_right_space(trim_left_space(s))`.
  trim_space :: proc(s: []byte) -> []byte
  // Trim suffix for `bytes`. Usage: `bytes.trim_suffix(s, suffix)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/bytes/bytes.odin#L1089)
  trim_suffix :: proc(s, suffix: []byte) -> []byte
  // Convert truncate to byte.
  truncate_to_byte :: proc(str: []byte, b: byte) -> []byte
  // Convert truncate to rune.
  truncate_to_rune :: proc(str: []byte, r: rune) -> []byte
