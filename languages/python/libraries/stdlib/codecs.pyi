"""
codecs -- Python Codec Registry, API and helpers.
"""

BOM32_BE: Any
"""
Declared as `BOM32_BE = b'\xfe\xff'`. Use the symbolic name because values can differ between platforms or releases.
"""

BOM32_LE: Any
"""
Declared as `BOM32_LE = b'\xff\xfe'`. Use the symbolic name because values can differ between platforms or releases.
"""

BOM64_BE: Any
"""
Declared as `BOM64_BE = b'\x00\x00\xfe\xff'`. Use the symbolic name because values can differ between platforms or releases.
"""

BOM64_LE: Any
"""
Declared as `BOM64_LE = b'\xff\xfe\x00\x00'`. Use the symbolic name because values can differ between platforms or releases.
"""

class CodecInfo:
  """
  Codec details when looking up the codec registry
  """

  encode: _Encoder
  """
  The stateless encoding and decoding functions. These must be functions or methods which have the same interface as the ~Codec.encode` and `Codec.decode` methods of Codec instances (see :ref:`Codec Interface). The functions or methods are expected to work in a stateless mode.
  """

  decode: _Decoder
  """
  Decodes *obj* using the codec registered for *encoding*.
  """

  streamreader: _StreamReader
  """
  Streamreader exposed by `CodecInfo`. Read it from the instance as `obj.streamreader`.
  """

  streamwriter: _StreamWriter
  """
  Stream writer and reader classes or factory functions. These have to provide the interface defined by the base classes
  """

  incrementalencoder: _IncrementalEncoder
  """
  Incremental encoder and decoder classes or factory functions. These have to provide the interface defined by the base classes
  """

  incrementaldecoder: _IncrementalDecoder
  """
  Incrementaldecoder exposed by `CodecInfo`. Read it from the instance as `obj.incrementaldecoder`.
  """

  name: str
  """
  The name of the encoding.
  """

class CodecInfo:
  """
  Codec details when looking up the codec registry
  """

  encode: _Encoder
  """
  The stateless encoding and decoding functions. These must be functions or methods which have the same interface as the ~Codec.encode` and `Codec.decode` methods of Codec instances (see :ref:`Codec Interface). The functions or methods are expected to work in a stateless mode.
  """

  decode: _Decoder
  """
  Decodes *obj* using the codec registered for *encoding*.
  """

  streamreader: _StreamReader
  """
  Streamreader exposed by `CodecInfo`. Read it from the instance as `obj.streamreader`.
  """

  streamwriter: _StreamWriter
  """
  Stream writer and reader classes or factory functions. These have to provide the interface defined by the base classes
  """

  incrementalencoder: _IncrementalEncoder
  """
  Incremental encoder and decoder classes or factory functions. These have to provide the interface defined by the base classes
  """

  incrementaldecoder: _IncrementalDecoder
  """
  Incrementaldecoder exposed by `CodecInfo`. Read it from the instance as `obj.incrementaldecoder`.
  """

  name: str
  """
  The name of the encoding.
  """

def getencoder(encoding: str) -> _Encoder:
  """
  Lookup up the codec for the given encoding and return its encoder function.
  """
  ...

def getdecoder(encoding: str) -> _Decoder:
  """
  Lookup up the codec for the given encoding and return its decoder function.
  """
  ...

def getincrementalencoder(encoding: str) -> _IncrementalEncoder:
  """
  Lookup up the codec for the given encoding and return its IncrementalEncoder class or factory function.
  """
  ...

def getincrementaldecoder(encoding: _BufferedEncoding) -> _BufferedIncrementalDecoder:
  """
  Lookup up the codec for the given encoding and return its IncrementalDecoder class or factory function.
  """
  ...

def getincrementaldecoder(encoding: str) -> _IncrementalDecoder:
  """
  Lookup up the codec for the given encoding and return its IncrementalDecoder class or factory function.
  """
  ...

def getreader(encoding: str) -> _StreamReader:
  """
  Lookup up the codec for the given encoding and return its StreamReader class or factory function.
  """
  ...

def getwriter(encoding: str) -> _StreamWriter:
  """
  Lookup up the codec for the given encoding and return its StreamWriter class or factory function.
  """
  ...

def open(filename: str, mode: str='r', encoding: str | None=None, errors: str='strict', buffering: int=-1) -> StreamReaderWriter:
  """
  Open an encoded file using the given mode and return a wrapped version providing transparent encoding/decoding.
  """
  ...

def EncodedFile(file: _Stream, data_encoding: str, file_encoding: str | None=None, errors: str='strict') -> StreamRecoder:
  """
  Return a wrapped version of file which provides transparent encoding translation.
  """
  ...

def iterencode(iterator: Iterable[str], encoding: str, errors: str='strict') -> Generator[bytes]:
  """
  Encoding iterator.
  """
  ...

def iterdecode(iterator: Iterable[bytes], encoding: str, errors: str='strict') -> Generator[str]:
  """
  Decoding iterator.
  """
  ...

BOM: Literal[b'\xff\xfe', b'\xfe\xff']
"""
These constants define various byte sequences, being Unicode byte order marks (BOMs) for several encodings. They are used in UTF-16 and UTF-32 data streams to indicate the byte order used, and in UTF-8 as a Unicode signature. `BOM_UTF16` is either
"""

BOM_BE: Any
"""
Declared as `BOM_BE = b'\xfe\xff'`. Use the symbolic name because values can differ between platforms or releases.
"""

BOM_LE: Any
"""
Declared as `BOM_LE = b'\xff\xfe'`. Use the symbolic name because values can differ between platforms or releases.
"""

BOM_UTF8: Any
"""
Declared as `BOM_UTF8 = b'\xef\xbb\xbf'`. Use the symbolic name because values can differ between platforms or releases.
"""

BOM_UTF16: Literal[b'\xff\xfe', b'\xfe\xff']
"""
Reference `codecs.BOM_UTF16` by name instead of assuming a particular numeric value. Check availability with `hasattr(codecs, 'BOM_UTF16')` on other platforms.
"""

BOM_UTF16_BE: Any
"""
Declared as `BOM_UTF16_BE = b'\xfe\xff'`. Use the symbolic name because values can differ between platforms or releases.
"""

BOM_UTF16_LE: Any
"""
Declared as `BOM_UTF16_LE = b'\xff\xfe'`. Use the symbolic name because values can differ between platforms or releases.
"""

BOM_UTF32: Literal[b'\xff\xfe\x00\x00', b'\x00\x00\xfe\xff']
"""
Reference `codecs.BOM_UTF32` by name instead of assuming a particular numeric value. Check availability with `hasattr(codecs, 'BOM_UTF32')` on other platforms.
"""

BOM_UTF32_BE: Any
"""
Declared as `BOM_UTF32_BE = b'\x00\x00\xfe\xff'`. Use the symbolic name because values can differ between platforms or releases.
"""

BOM_UTF32_LE: Any
"""
Declared as `BOM_UTF32_LE = b'\xff\xfe\x00\x00'`. Use the symbolic name because values can differ between platforms or releases.
"""

def strict_errors(exception: UnicodeError, /) -> tuple[str | bytes, int]:
  """
  Implements the `'strict'` error handling.
  """
  ...

def replace_errors(exception: UnicodeError, /) -> tuple[str | bytes, int]:
  """
  Implements the `'replace'` error handling.
  """
  ...

def ignore_errors(exception: UnicodeError, /) -> tuple[str | bytes, int]:
  """
  Implements the `'ignore'` error handling.
  """
  ...

def xmlcharrefreplace_errors(exception: UnicodeError, /) -> tuple[str | bytes, int]:
  """
  Implements the `'xmlcharrefreplace'` error handling (for encoding within
  """
  ...

def backslashreplace_errors(exception: UnicodeError, /) -> tuple[str | bytes, int]:
  """
  Implements the `'backslashreplace'` error handling.
  """
  ...

def namereplace_errors(exception: UnicodeError, /) -> tuple[str | bytes, int]:
  """
  Implements the `'namereplace'` error handling (for encoding within
  """
  ...

class Codec:
  """
  Defines the interface for stateless encoders/decoders.
  """

  def encode(self, input: str, errors: str='strict') -> tuple[bytes, int]:
    """
    Encodes the object input and returns a tuple (output object, length consumed).
    """
    ...

  def decode(self, input: bytes, errors: str='strict') -> tuple[str, int]:
    """
    Decodes the object input and returns a tuple (output object, length consumed).
    """
    ...

class IncrementalEncoder:
  """
  An IncrementalEncoder encodes an input in multiple steps. The input can be passed piece by piece to the encode() method. The IncrementalEncoder remembers the state of the encoding process between calls to encode().
  """

  errors: str
  """
  Read `value.errors` on a `IncrementalEncoder` instance. The annotated type is `str`.
  """

  def encode(self, input: str, final: bool=False) -> bytes:
    """
    Encodes input and returns the resulting object.
    """
    ...

  def reset(self) -> None:
    """
    Resets the encoder to the initial state.
    """
    ...

  def getstate(self) -> int | str:
    """
    Return the current state of the encoder.
    """
    ...

  def setstate(self, state: int | str) -> None:
    """
    Set the current state of the encoder. state must have been returned by getstate().
    """
    ...

class IncrementalDecoder:
  """
  An IncrementalDecoder decodes an input in multiple steps. The input can be passed piece by piece to the decode() method. The IncrementalDecoder remembers the state of the decoding process between calls to decode().
  """

  errors: str
  """
  Read `value.errors` on a `IncrementalDecoder` instance. The annotated type is `str`.
  """

  def decode(self, input: ReadableBuffer, final: bool=False) -> str:
    """
    Decode input and returns the resulting object.
    """
    ...

  def reset(self) -> None:
    """
    Reset the decoder to the initial state.
    """
    ...

  def getstate(self) -> tuple[bytes, int]:
    """
    Return the current state of the decoder.
    """
    ...

  def setstate(self, state: tuple[bytes, int]) -> None:
    """
    Set the current state of the decoder.
    """
    ...

class BufferedIncrementalEncoder(IncrementalEncoder):
  """
  This subclass of IncrementalEncoder can be used as the baseclass for an incremental encoder if the encoder must keep some of the output in a buffer between calls to encode().
  """

  buffer: str
  """
  Read `value.buffer` on a `BufferedIncrementalEncoder` instance. The annotated type is `str`.
  """

  def encode(self, input: str, final: bool=False) -> bytes:
    """
    Encodes input and returns the resulting object.
    """
    ...

class BufferedIncrementalDecoder(IncrementalDecoder):
  """
  This subclass of IncrementalDecoder can be used as the baseclass for an incremental decoder if the decoder must be able to handle incomplete byte sequences.
  """

  buffer: bytes
  """
  Read `value.buffer` on a `BufferedIncrementalDecoder` instance. The annotated type is `bytes`.
  """

  def decode(self, input: ReadableBuffer, final: bool=False) -> str:
    """
    Decode input and returns the resulting object.
    """
    ...

class StreamWriter(Codec):
  """
  Constructor for a `StreamWriter` instance.
  """

  stream: _WritableStream
  """
  Read `value.stream` on a `StreamWriter` instance. The annotated type is `_WritableStream`.
  """

  errors: str
  """
  Read `value.errors` on a `StreamWriter` instance. The annotated type is `str`.
  """

  def write(self, object: str) -> None:
    """
    Writes the object's contents encoded to self.stream.
    """
    ...

  def writelines(self, list: Iterable[str]) -> None:
    """
    Writes the concatenated list of strings to the stream using .write().
    """
    ...

  def reset(self) -> None:
    """
    Resets the codec buffers used for keeping internal state.
    """
    ...

  def seek(self, offset: int, whence: int=0) -> None:
    """
    Change the stream position to the given *offset*. Behaviour depends on the *whence* parameter. The default value for *whence* is `!SEEK_SET`.
    """
    ...

class StreamReader(Codec):
  """
  Constructor for a `StreamReader` instance.
  """

  stream: _ReadableStream
  """
  Read `value.stream` on a `StreamReader` instance. The annotated type is `_ReadableStream`.
  """

  errors: str
  """
  Read `value.errors` on a `StreamReader` instance. The annotated type is `str`.
  """

  charbuffertype: ClassVar[type]
  """
  Class attribute. Access it on the class with `codecs.StreamReader.charbuffertype`.
  """

  def read(self, size: int=-1, chars: int=-1, firstline: bool=False) -> str:
    """
    Decodes data from the stream self.stream and returns the resulting object.
    """
    ...

  def readline(self, size: int | None=None, keepends: bool=True) -> str:
    """
    Read one line from the input stream and return the decoded data.
    """
    ...

  def readlines(self, sizehint: int | None=None, keepends: bool=True) -> list[str]:
    """
    Read all lines available on the input stream and return them as a list.
    """
    ...

  def reset(self) -> None:
    """
    Resets the codec buffers used for keeping internal state.
    """
    ...

  def seek(self, offset: int, whence: int=0) -> None:
    """
    Set the input stream's current position.
    """
    ...

class StreamReaderWriter(TextIO):
  """
  StreamReaderWriter instances allow wrapping streams which work in both read and write modes.
  """

  stream: _Stream
  """
  Read `value.stream` on a `StreamReaderWriter` instance. The annotated type is `_Stream`.
  """

  def read(self, size: int=-1) -> str:
    """
    Returns `self.reader.read(size)`.
    """
    ...

  def readline(self, size: int | None=None) -> str:
    """
    Returns `self.reader.readline(size, keepends)`.
    """
    ...

  def readlines(self, sizehint: int | None=None) -> list[str]:
    """
    Returns `self.reader.readlines(sizehint, keepends)`.
    """
    ...

  def write(self, data: str) -> None:
    """
    Returns `self.writer.write(data)`.
    """
    ...

  def writelines(self, list: Iterable[str]) -> None:
    """
    Returns `self.writer.writelines(list)`.
    """
    ...

  def reset(self) -> None:
    """
    Reset the encoder to the initial state. The output is discarded: call `.encode(object, final=True)`, passing an empty byte or text string if necessary, to reset the encoder and to get the output.
    """
    ...

  def seek(self, offset: int, whence: int=0) -> None:
    """
    Change the stream position to the given *offset*. Behaviour depends on the *whence* parameter. The default value for *whence* is `!SEEK_SET`.
    """
    ...

  def close(self) -> None:
    """
    Finish using `StreamReaderWriter` and release the resources associated with this instance.
    """
    ...

  def fileno(self) -> int:
    """
    Return the underlying file descriptor (an integer) of the stream if it exists. An `OSError` is raised if the IO object does not use a file descriptor.
    """
    ...

  def flush(self) -> None:
    """
    Flush the write buffers of the stream if applicable. This does nothing for read-only and non-blocking streams.
    """
    ...

  def isatty(self) -> bool:
    """
    Return `True` if the stream is interactive (i.e., connected to a terminal/tty device).
    """
    ...

  def readable(self) -> bool:
    """
    Return `True` if the stream can be read from. If `False`, `!read` will raise `OSError`.
    """
    ...

  def truncate(self, size: int | None=...) -> int:
    """
    Resize the stream to the given *size* in bytes (or the current position if *size* is not specified). The current stream position isn't changed. This resizing can extend or reduce the current file size. In case of extension, the contents of the new file area depend on the platform (on most systems, additional bytes are zero-filled). The new file size is returned.
    """
    ...

  def seekable(self) -> bool:
    """
    Return `True` if the stream supports random access. If `False`, `seek`, `tell` and `truncate` will raise `OSError`.
    """
    ...

  def tell(self) -> int:
    """
    Return the current stream position.
    """
    ...

  def writable(self) -> bool:
    """
    Return `True` if the stream supports writing. If `False`, `!write` and `truncate` will raise `OSError`.
    """
    ...

class StreamRecoder(BinaryIO):
  """
  StreamRecoder instances translate data from one encoding to another.
  """

  data_encoding: str
  """
  Read `value.data_encoding` on a `StreamRecoder` instance. The annotated type is `str`.
  """

  file_encoding: str
  """
  Read `value.file_encoding` on a `StreamRecoder` instance. The annotated type is `str`.
  """

  def read(self, size: int=-1) -> bytes:
    """
    Decodes data from the stream and returns the resulting object.
    """
    ...

  def readline(self, size: int | None=None) -> bytes:
    """
    Read one line from the input stream and return the decoded data.
    """
    ...

  def readlines(self, sizehint: int | None=None) -> list[bytes]:
    """
    Read all lines available on the input stream and return them as a list of lines.
    """
    ...

  def write(self, data: bytes) -> None:
    """
    Writes the object's contents encoded to the stream.
    """
    ...

  def writelines(self, list: Iterable[bytes]) -> None:
    """
    Writes the concatenated iterable of strings to the stream (possibly by reusing the `write` method). Infinite or very large iterables are not supported. The standard bytes-to-bytes codecs do not support this method.
    """
    ...

  def reset(self) -> None:
    """
    Reset the encoder to the initial state. The output is discarded: call `.encode(object, final=True)`, passing an empty byte or text string if necessary, to reset the encoder and to get the output.
    """
    ...

  def seek(self, offset: int, whence: int=0) -> None:
    """
    Move the stream position by the requested offset relative to the selected origin.
    """
    ...

  def close(self) -> None:
    """
    Finish using `StreamRecoder` and release the resources associated with this instance.
    """
    ...

  def fileno(self) -> int:
    """
    Return the integer file descriptor used by the underlying resource. It remains owned by the object.
    """
    ...

  def flush(self) -> None:
    """
    Push buffered data to the underlying destination before continuing.
    """
    ...

  def isatty(self) -> bool:
    """
    Return whether the underlying stream is connected to a terminal.
    """
    ...

  def readable(self) -> bool:
    """
    Return whether the stream permits reading.
    """
    ...

  def truncate(self, size: int | None=...) -> int:
    """
    Truncate using `StreamRecoder`. The result is returned as `int`.
    """
    ...

  def seekable(self) -> bool:
    """
    Return whether the stream supports repositioning.
    """
    ...

  def tell(self) -> int:
    """
    Return the current stream position for a later seek.
    """
    ...

  def writable(self) -> bool:
    """
    Return whether the stream permits writing.
    """
    ...

def register(search_function: _SearchFunction, /) -> None:
  """
  Register a codec search function. Search functions are expected to take one argument, being the encoding name in all lower case letters with hyphens and spaces converted to underscores, and return a `CodecInfo` object. In case a search function cannot find a given encoding, it should return `None`.
  """
  ...

def unregister(search_function: _SearchFunction, /) -> None:
  """
  Unregister a codec search function and clear the registry's cache. If the search function is not registered, do nothing.
  """
  ...

def register_error(errors: str, handler: _Handler, /) -> None:
  """
  Register the error handling function *error_handler* under the name *name*. The *error_handler* argument will be called during encoding and decoding in case of an error, when *name* is specified as the errors parameter.
  """
  ...

def lookup_error(name: str, /) -> _Handler:
  """
  Return the error handler previously registered under the name *name*.
  """
  ...

def encode(obj: ReadableBuffer, encoding: _BytesToBytesEncoding, errors: str='strict') -> bytes:
  """
  Encodes *obj* using the codec registered for *encoding*.
  """
  ...

def encode(obj: str, encoding: _StrToStrEncoding, errors: str='strict') -> str:
  """
  Encodes *obj* using the codec registered for *encoding*.
  """
  ...

def encode(obj: str, encoding: str='utf-8', errors: str='strict') -> bytes:
  """
  Encodes *obj* using the codec registered for *encoding*.
  """
  ...

def decode(obj: ReadableBuffer, encoding: _BytesToBytesEncoding, errors: str='strict') -> bytes:
  """
  Decodes *obj* using the codec registered for *encoding*.
  """
  ...

def decode(obj: str, encoding: _StrToStrEncoding, errors: str='strict') -> str:
  """
  Decodes *obj* using the codec registered for *encoding*.
  """
  ...

def decode(obj: str, encoding: Literal['unicode_escape', 'unicode-escape', 'raw_unicode_escape', 'raw-unicode-escape'], errors: str='strict') -> str:
  """
  Decodes *obj* using the codec registered for *encoding*.
  """
  ...

def decode(obj: str, encoding: Literal['hex', 'hex_codec'], errors: str='strict') -> bytes:
  """
  Decodes *obj* using the codec registered for *encoding*.
  """
  ...

def decode(obj: ReadableBuffer, encoding: str='utf-8', errors: str='strict') -> str:
  """
  Decodes *obj* using the codec registered for *encoding*.
  """
  ...

def lookup(encoding: str, /) -> codecs.CodecInfo:
  """
  Looks up the codec info in the Python codec registry and returns a
  """
  ...

def charmap_build(map: str, /) -> _CharMap:
  """
  Return a mapping suitable for encoding with a custom single-byte encoding. Given a str` *string* of up to 256 characters representing a decoding table, returns either a compact internal mapping object `EncodingMap` or a `dictionary mapping character ordinals to byte values. Raises a :exc:`TypeError` on invalid input.
  """
  ...

def ascii_decode(data: ReadableBuffer, errors: str | None=None, /) -> tuple[str, int]:
  """
  Call `codecs.ascii_decode(data, errors)`. The annotated result is `tuple[str, int]`.
  """
  ...

def ascii_encode(str: str, errors: str | None=None, /) -> tuple[bytes, int]:
  """
  Call `codecs.ascii_encode(str, errors)`. The annotated result is `tuple[bytes, int]`.
  """
  ...

def charmap_decode(data: ReadableBuffer, errors: str | None=None, mapping: _CharMap | None=None, /) -> tuple[str, int]:
  """
  Call `codecs.charmap_decode(data, errors, mapping)`. The annotated result is `tuple[str, int]`.
  """
  ...

def charmap_encode(str: str, errors: str | None=None, mapping: _CharMap | None=None, /) -> tuple[bytes, int]:
  """
  Call `codecs.charmap_encode(str, errors, mapping)`. The annotated result is `tuple[bytes, int]`.
  """
  ...

def escape_decode(data: str | ReadableBuffer, errors: str | None=None, /) -> tuple[bytes, int]:
  """
  Decode *input* from escape sequences back to the original bytes.
  """
  ...

def escape_encode(data: bytes, errors: str | None=None, /) -> tuple[bytes, int]:
  """
  Encode *input* using escape sequences. Similar to how `repr` on bytes produces escaped byte values.
  """
  ...

def latin_1_decode(data: ReadableBuffer, errors: str | None=None, /) -> tuple[str, int]:
  """
  Call `codecs.latin_1_decode(data, errors)`. The annotated result is `tuple[str, int]`.
  """
  ...

def latin_1_encode(str: str, errors: str | None=None, /) -> tuple[bytes, int]:
  """
  Call `codecs.latin_1_encode(str, errors)`. The annotated result is `tuple[bytes, int]`.
  """
  ...

def raw_unicode_escape_decode(data: str | ReadableBuffer, errors: str | None=None, final: bool=True, /) -> tuple[str, int]:
  """
  Call `codecs.raw_unicode_escape_decode(data, errors, final)`. The annotated result is `tuple[str, int]`.
  """
  ...

def raw_unicode_escape_encode(str: str, errors: str | None=None, /) -> tuple[bytes, int]:
  """
  Call `codecs.raw_unicode_escape_encode(str, errors)`. The annotated result is `tuple[bytes, int]`.
  """
  ...

def readbuffer_encode(data: str | ReadableBuffer, errors: str | None=None, /) -> tuple[bytes, int]:
  """
  Return a `tuple` containing the raw bytes of *buffer*, a
  """
  ...

def unicode_escape_decode(data: str | ReadableBuffer, errors: str | None=None, final: bool=True, /) -> tuple[str, int]:
  """
  Call `codecs.unicode_escape_decode(data, errors, final)`. The annotated result is `tuple[str, int]`.
  """
  ...

def unicode_escape_encode(str: str, errors: str | None=None, /) -> tuple[bytes, int]:
  """
  Call `codecs.unicode_escape_encode(str, errors)`. The annotated result is `tuple[bytes, int]`.
  """
  ...

def utf_16_be_decode(data: ReadableBuffer, errors: str | None=None, final: bool=False, /) -> tuple[str, int]:
  """
  Call `codecs.utf_16_be_decode(data, errors, final)`. The annotated result is `tuple[str, int]`.
  """
  ...

def utf_16_be_encode(str: str, errors: str | None=None, /) -> tuple[bytes, int]:
  """
  Call `codecs.utf_16_be_encode(str, errors)`. The annotated result is `tuple[bytes, int]`.
  """
  ...

def utf_16_decode(data: ReadableBuffer, errors: str | None=None, final: bool=False, /) -> tuple[str, int]:
  """
  Call `codecs.utf_16_decode(data, errors, final)`. The annotated result is `tuple[str, int]`.
  """
  ...

def utf_16_encode(str: str, errors: str | None=None, byteorder: int=0, /) -> tuple[bytes, int]:
  """
  Call `codecs.utf_16_encode(str, errors, byteorder)`. The annotated result is `tuple[bytes, int]`.
  """
  ...

def utf_16_ex_decode(data: ReadableBuffer, errors: str | None=None, byteorder: int=0, final: bool=False, /) -> tuple[str, int, int]:
  """
  Call `codecs.utf_16_ex_decode(data, errors, byteorder, final)`. The annotated result is `tuple[str, int, int]`.
  """
  ...

def utf_16_le_decode(data: ReadableBuffer, errors: str | None=None, final: bool=False, /) -> tuple[str, int]:
  """
  Call `codecs.utf_16_le_decode(data, errors, final)`. The annotated result is `tuple[str, int]`.
  """
  ...

def utf_16_le_encode(str: str, errors: str | None=None, /) -> tuple[bytes, int]:
  """
  Call `codecs.utf_16_le_encode(str, errors)`. The annotated result is `tuple[bytes, int]`.
  """
  ...

def utf_32_be_decode(data: ReadableBuffer, errors: str | None=None, final: bool=False, /) -> tuple[str, int]:
  """
  Call `codecs.utf_32_be_decode(data, errors, final)`. The annotated result is `tuple[str, int]`.
  """
  ...

def utf_32_be_encode(str: str, errors: str | None=None, /) -> tuple[bytes, int]:
  """
  Call `codecs.utf_32_be_encode(str, errors)`. The annotated result is `tuple[bytes, int]`.
  """
  ...

def utf_32_decode(data: ReadableBuffer, errors: str | None=None, final: bool=False, /) -> tuple[str, int]:
  """
  Call `codecs.utf_32_decode(data, errors, final)`. The annotated result is `tuple[str, int]`.
  """
  ...

def utf_32_encode(str: str, errors: str | None=None, byteorder: int=0, /) -> tuple[bytes, int]:
  """
  Call `codecs.utf_32_encode(str, errors, byteorder)`. The annotated result is `tuple[bytes, int]`.
  """
  ...

def utf_32_ex_decode(data: ReadableBuffer, errors: str | None=None, byteorder: int=0, final: bool=False, /) -> tuple[str, int, int]:
  """
  Call `codecs.utf_32_ex_decode(data, errors, byteorder, final)`. The annotated result is `tuple[str, int, int]`.
  """
  ...

def utf_32_le_decode(data: ReadableBuffer, errors: str | None=None, final: bool=False, /) -> tuple[str, int]:
  """
  Call `codecs.utf_32_le_decode(data, errors, final)`. The annotated result is `tuple[str, int]`.
  """
  ...

def utf_32_le_encode(str: str, errors: str | None=None, /) -> tuple[bytes, int]:
  """
  Call `codecs.utf_32_le_encode(str, errors)`. The annotated result is `tuple[bytes, int]`.
  """
  ...

def utf_7_decode(data: ReadableBuffer, errors: str | None=None, final: bool=False, /) -> tuple[str, int]:
  """
  Call `codecs.utf_7_decode(data, errors, final)`. The annotated result is `tuple[str, int]`.
  """
  ...

def utf_7_encode(str: str, errors: str | None=None, /) -> tuple[bytes, int]:
  """
  Call `codecs.utf_7_encode(str, errors)`. The annotated result is `tuple[bytes, int]`.
  """
  ...

def utf_8_decode(data: ReadableBuffer, errors: str | None=None, final: bool=False, /) -> tuple[str, int]:
  """
  Call `codecs.utf_8_decode(data, errors, final)`. The annotated result is `tuple[str, int]`.
  """
  ...

def utf_8_encode(str: str, errors: str | None=None, /) -> tuple[bytes, int]:
  """
  Call `codecs.utf_8_encode(str, errors)`. The annotated result is `tuple[bytes, int]`.
  """
  ...

def mbcs_decode(data: ReadableBuffer, errors: str | None=None, final: bool=False, /) -> tuple[str, int]:
  """
  Call `codecs.mbcs_decode(data, errors, final)`. The annotated result is `tuple[str, int]`.
  """
  ...

def mbcs_encode(str: str, errors: str | None=None, /) -> tuple[bytes, int]:
  """
  Call `codecs.mbcs_encode(str, errors)`. The annotated result is `tuple[bytes, int]`.
  """
  ...

def code_page_decode(codepage: int, data: ReadableBuffer, errors: str | None=None, final: bool=False, /) -> tuple[str, int]:
  """
  Call `codecs.code_page_decode(codepage, data, errors, final)`. The annotated result is `tuple[str, int]`.
  """
  ...

def code_page_encode(code_page: int, str: str, errors: str | None=None, /) -> tuple[bytes, int]:
  """
  Call `codecs.code_page_encode(code_page, str, errors)`. The annotated result is `tuple[bytes, int]`.
  """
  ...

def oem_decode(data: ReadableBuffer, errors: str | None=None, final: bool=False, /) -> tuple[str, int]:
  """
  Call `codecs.oem_decode(data, errors, final)`. The annotated result is `tuple[str, int]`.
  """
  ...

def oem_encode(str: str, errors: str | None=None, /) -> tuple[bytes, int]:
  """
  Call `codecs.oem_encode(str, errors)`. The annotated result is `tuple[bytes, int]`.
  """
  ...
