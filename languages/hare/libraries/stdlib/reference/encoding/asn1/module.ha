use encoding::asn1;

// Import `encoding::asn1` to use these exported functions.
export namespace asn1 {

  // Size of current element (header size + data size)
  export fn sz(d: head) size;

  // Size of the encoded data.
  export fn dsz(d: head) size;

  // Creates a new DER decoder that reads from 'src'. A buffered stream (see
  // `bufio::`) is recommended for efficiency, as the decoder performs mostly
  // short reads.
  //
  // Each entry must be read in its entirety before the next one is attended to.
  // The user must call `finish` when finished with the decoder to ensure that
  // the entire input was read correctly.
  export fn derdecoder(src: io::handle) decoder;

  // Verifies that the entire input to the decoder was read.
  export fn finish(d: *decoder) (void | error);

  // Peeks the header of the next data field. Fails with `badformat` if no data
  // follows.
  export fn peek(d: *decoder) (head | error);

  // Tries to peek the header of the next data field, or returns EOF if none
  // exists.
  export fn trypeek(d: *decoder) (head | error | io::EOF);

  // Expects an IMPLICIT defined data field having class 'c' and tag 'tag'.
  // If the requirements are met, a read call (i.e. one of the "read_" or "reader"
  // functions) must follow to read the actual data as stored.
  export fn expect_implicit(d: *decoder, c: class, tag: u32) (void | error);

  // Opens an EXPLICIT encoded field of given class 'c' and 'tag'. The user must
  // call `close_explicit` after containing data has been read.
  export fn open_explicit(d: *decoder, c: class, tag: u32) (void | error);

  // Closes an EXPLICIT encoded field.
  export fn close_explicit(d: *decoder) (void | badformat);

  // Opens a sequence. Call `close_seq` after reading.
  export fn open_seq(d: *decoder) (void | error);

  // Closes the current sequence. If the caller has not read all of the data
  // present in the encoded seqeunce, `badformat` is returned.
  export fn close_seq(d: *decoder) (void | badformat);

  // Opens a set. Note that sets must be ordered according to DER, but this module
  // does not validate this constraint. Call `close_set` after reading.
  export fn open_set(d: *decoder) (void | error);

  // Closes the current set. If the caller has not read all of the data present in
  // the encoded seqeunce, `badformat` is returned.
  export fn close_set(d: *decoder) (void | badformat);

  // Reads a boolean value.
  export fn read_bool(d: *decoder) (bool | error);

  // Reads an arbitrary-length integer into 'buf' and returns its length in bytes.
  // Fails if the encoded integer size exceeds the buffer size. The integer is
  // stored in big endian, and negative values are stored with two's compliment.
  // The minimum integer size is one byte.
  export fn read_int(d: *decoder, buf: []u8) (size | error);

  // Similar to `read_int`, but returns `badformat` if the encoded value is
  // signed. Discards the most significant zero bytes.
  export fn read_uint(d: *decoder, buf: []u8) (size | error);

  // Reads an integer that is expected to fit into u8.
  export fn read_u8(d: *decoder) (u8 | error);

  // Reads an integer that is expected to fit into u16.
  export fn read_u16(d: *decoder) (u16 | error);

  // Reads an integer that is expected to fit into u32.
  export fn read_u32(d: *decoder) (u32 | error);

  // Reads an integer that is expected to fit into u64.
  export fn read_u64(d: *decoder) (u64 | error);

  // Reads a bitstring value. The result tuple contains the bitstring and the
  // number of unused bits in the last byte. The `bitstr_isset` function may be
  // used to check for set bits.
  export fn read_bitstr(d: *decoder, buf: []u8) (([]u8, u8) | error);

  // Checks whether bit at 'pos' is set in given bitstring. 'pos' starts from 0,
  // which is the highest order bit in the first byte.
  export fn bitstr_isset(bitstr: ([]u8, u8), pos: size) (bool | invalid);

  // Returns an `io::reader` for octet string data.
  export fn octetstrreader(d: *decoder) (bytestream | error);

  // Read an octet string into 'buf', returning its length. Returns `badformat`
  // if 'buf' is too small.
  export fn read_octetstr(d: *decoder, buf: []u8) (size | error);

  // Reads a null entry.
  export fn read_null(d: *decoder) (void | error);

  // Returns an `io::reader` that reads raw data (in its ASN.1 encoded form)
  // from a `decoder`. Note that this reader will not perform any kind of
  // validation.
  export fn bytereader(d: *decoder, c: class, tagid: u32) (bytestream | error);

  // Reads an UTC time. Since the stored date only has a two digit year, 'maxyear'
  // is required to define the epoch. For example 'maxyear' = 2046 causes all
  // encoded years <= 46 to be after 2000 and all values > 46 will have 1900 as
  // the century.
  export fn read_utctime(d: *decoder, maxyear: u16) (date::date | error);

  // Reads a generalized datetime value.
  export fn read_gtime(d: *decoder) (date::date | error);

  // Skips an element and returns the size of the data that has been skipped.
  // Returns an error if the skipped data is invalid.
  //
  // Presently only supports BOOLEAN, INTEGER, NULL, OCTET_STRING, and BITSTRING
  // utags, and will abort when attempting to skip anything else.
  export fn skip(d: *decoder, tag: utag, max: size) (size | error);

  // Creates a new DER encoder. The user must provide a `memio::stream` for
  // buffering data before it's encoded. The user may provide a dynamic or fixed
  // stream at their discretion; fixed may be preferred if the user knows the
  // required buffer size in advance.
  //
  // To encode DER data, the user must call one of the "create_" functions (e.g.
  // `create_explicit`), followed by the appropriate "write_" functions (e.g.
  // `write_int`). These operations will be buffered into the provided memio
  // buffer, and the encoded form may be finalized and retrieved via `encode` or
  // `encodeto`.
  //
  // To determine the required buffer size for a fixed buffer, consider the
  // maximum length of the input data (e.g. integer, string, etc length) plus the
  // necessary overhead, which is given by `MAXUTAGHEADSZ` if only using the
  // provided encoder functions (e.g. "write_" functions), or `MAXHEADSZ` if
  // using custom tag IDs.
  //
  // The encoder does not close the provided `memio::stream` after use; the
  // caller should manage its lifetime accordingly.
  export fn derencoder(mem: *memio::stream) encoder;

  // Creates a DER encoder nested within another DER entry, using the buffer of
  // the parent.
  export fn derencoder_nested(b: *bytewstream) encoder;

  // Creates an explicit constructed entry. The user must call `finish_explicit`
  // to close the associated DER entry.
  export fn create_explicit(e: *encoder, c: class, tag: u32) (void | overflow);

  // Finishes an explicit constructed entry.
  export fn finish_explicit(e: *encoder) void;

  // Creates a sequence. The user must call `finish_seq` to close the associated
  // DER entry.
  export fn create_seq(e: *encoder) (void | overflow);

  // Finishes a sequence.
  export fn finish_seq(e: *encoder) void;

  // Writes a boolean.
  export fn write_bool(e: *encoder, b: bool) (void | overflow);

  // Writes a null value.
  export fn write_null(e: *encoder) (void | overflow);

  // Creates an `io::writer` that encodes data written to it as an OctetString.
  export fn octetstrwriter(e: *encoder) (bytewstream | overflow);

  // Writes an integer. 'n' must be stored in big endian order. The highest bit of
  // the first byte marks the sign.
  export fn write_int(e: *encoder, n: []u8) (void | overflow);

  // Writes an integer asuming 'n' is unsigned.
  export fn write_uint(e: *encoder, n: []u8) (void | overflow);

  // Writes 's' as Utf8String.
  export fn write_utf8str(e: *encoder, s: str) (void | overflow);

  // Encodes all buffered data in the `encoder` and returns a slice representing
  // the encoded entry, borrowed from the encoder's buffer.
  export fn encode(e: *encoder) ([]u8 | io::error);

  // Encodes all buffered data in the `encoder` and writes it to the provided
  // `io::handle`.
  export fn encodeto(e: *encoder, dest: io::handle) (size | io::error);

  // Converts an `error` into a user-friendly string.
  export fn strerror(e: error) str;

  // Unwraps an `io::error` returned by ASN.1 readers as an `error`.
  export fn unwrap_err(e: io::error) error;

  // Reads an oid if present in 'db'. Returns `badformat` if the oid is unknown.
  export fn read_oid(d: *decoder, db: *oiddb) (oid | error);

  // Reads any `oid` and returns the DER encoded form. The result is borrowed
  // from 'buf'. See `OIDBUFSZ` for a size estimation.
  export fn read_rawoid(d: *decoder, buf: []u8) ([]u8 | error);

  // Writes given `oid` from the `oiddb` 'db'.
  export fn write_oid(e: *encoder, db: *oiddb, oid: oid) (void | overflow);

  // Looks up DER encoded oid 'raw' in 'db' and returns an `oid` if found, or
  // void otheriwse.
  export fn oid_from_der(db: *oiddb, raw: []u8) (void | oid);

  // Borrows the DER representation of a known oid from 'db'.
  export fn oid_to_der(db: *oiddb, o: oid) []u8;

  // Looks up a str representation of an oid from the database.
  export fn stroid(db: *oiddb, o: oid) str;

  // Returns the dot id as string. The caller must free returned value. This
  // function may fail if the oid overflows the internal buffer, or an invalid
  // value is provided.
  export fn strrawoid(der: []u8) (str | io::error);

  // Returns an `utf8stream` for a supported utag 't', which is one of:
  // * utag::NUMERIC_STRING
  // * utag::PRINTABLE_STRING
  // * utag::IA5_STRING
  // * utag::UTF8_STRING
  // * utag::TELETEX_STRING
  // * utag::BMP_STRING
  // * utag::UNIVERSAL_STRING
  export fn strreader(d: *decoder, t: utag) (utf8stream | error);

  // Reads a printable string into 'buf'.
  export fn read_printstr(d: *decoder, buf: []u8) (size | error);

  // Reads an utf8 string into 'buf' and returns a str that borrows from buf.
  export fn read_utf8str(d: *decoder, buf: []u8) (str | error);

  // Use `asn1::t61_chardecode(in: []u8)` after importing `encoding::asn1`. The result has type `(rune | insufficient | invalid)`.
  export fn t61_chardecode(in: []u8) (rune | insufficient | invalid);

  // String representation of 'c'.
  export fn strclass(c: class) str;

  // String representation of universal tag ids. May return a statically allocated
  // string and will be overwritten on the next call.
  export fn strtag(dh: head) str;

}
