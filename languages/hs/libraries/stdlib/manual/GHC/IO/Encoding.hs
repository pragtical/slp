-- | Import `GHC.IO.Encoding` to use the exported functions from `base`.
module GHC.IO.Encoding where

  -- | Internal encoding of argv
  argvEncoding :: IO TextEncoding

  -- | An encoding in which Unicode code points are translated to bytes by taking the code point modulo 256. When decoding, bytes are translated directly into the equivalent code point.
  char8 :: TextEncoding

  -- | The encoding of the current locale, but allowing arbitrary undecodable bytes to be round-tripped through it.
  getFileSystemEncoding :: IO TextEncoding

  -- | The Unicode encoding of the current locale, but where undecodable bytes are replaced with their closest visual match. Used for the CString marshalling functions in Foreign.C.String
  getForeignEncoding :: IO TextEncoding

  -- | The Unicode encoding of the current locale
  getLocaleEncoding :: IO TextEncoding

  -- | Since: base-4.5.0.0
  initLocaleEncoding :: TextEncoding

  -- | The Latin1 (ISO8859-1) encoding. This encoding maps bytes directly to the first 256 Unicode code points, and is thus not a complete Unicode encoding. An attempt to write a character greater than '\255' to a Handle using the latin1 encoding will result in an error.
  latin1 :: TextEncoding

  -- | Apply `GHC.IO.Encoding.latin1_decode` at type `Buffer Word8 -> CharBuffer -> IO (Buffer Word8, CharBuffer)`.
  latin1_decode :: Buffer Word8 -> CharBuffer -> IO (Buffer Word8, CharBuffer)

  -- | Apply `GHC.IO.Encoding.latin1_encode` at type `CharBuffer -> Buffer Word8 -> IO (CharBuffer, Buffer Word8)`.
  latin1_encode :: CharBuffer -> Buffer Word8 -> IO (CharBuffer, Buffer Word8)

  -- | Look up the named Unicode encoding. May fail with
  mkTextEncoding :: String -> IO TextEncoding

  -- | Since: base-4.5.0.0
  setFileSystemEncoding :: TextEncoding -> IO ()

  -- | Since: base-4.5.0.0
  setForeignEncoding :: TextEncoding -> IO ()

  -- | Set locale encoding for your program. The locale affects how Chars are encoded and decoded when serialized to bytes: e. g., when you read or write files (readFile', writeFile) or use standard input/output (getLine, putStrLn). For instance, if your program prints non-ASCII characters, it is prudent to execute
  setLocaleEncoding :: TextEncoding -> IO ()

  -- | The UTF-16 Unicode encoding (a byte-order-mark should be used to indicate endianness).
  utf16 :: TextEncoding

  -- | The UTF-16 Unicode encoding (big-endian)
  utf16be :: TextEncoding

  -- | The UTF-16 Unicode encoding (little-endian)
  utf16le :: TextEncoding

  -- | The UTF-32 Unicode encoding (a byte-order-mark should be used to indicate endianness).
  utf32 :: TextEncoding

  -- | The UTF-32 Unicode encoding (big-endian)
  utf32be :: TextEncoding

  -- | The UTF-32 Unicode encoding (little-endian)
  utf32le :: TextEncoding

  -- | The UTF-8 Unicode encoding
  utf8 :: TextEncoding

  -- | The UTF-8 Unicode encoding, with a byte-order-mark (BOM; the byte sequence 0xEF 0xBB 0xBF). This encoding behaves like utf8, except that on input, the BOM sequence is ignored at the beginning of the stream, and on output, the BOM sequence is prepended.
  utf8_bom :: TextEncoding

  -- | a string that can be passed to mkTextEncoding to create an equivalent TextEncoding.
  textEncodingName :: TextEncoding -> String

  -- | Creates a means of decoding bytes into characters: the result must not be shared between several byte sequences or simultaneously across threads
  mkTextDecoder :: TextEncoding -> IO (TextDecoder dstate)

  -- | Creates a means of encode characters into bytes: the result must not be shared between several character sequences or simultaneously across threads
  mkTextEncoder :: TextEncoding -> IO (TextEncoder estate)
