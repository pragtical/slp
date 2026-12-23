-- | Import `System.IO` to use the exported functions from `base`.
module System.IO where

  -- | The computation appendFile file str function appends the string str, to the file file.
  appendFile :: FilePath -> String -> IO ()

  -- | An encoding in which Unicode code points are translated to bytes by taking the code point modulo 256. When decoding, bytes are translated directly into the equivalent code point.
  char8 :: TextEncoding

  -- | The implementation of mfix for IO.
  fixIO :: (a -> IO a) -> IO a

  -- | Read a single character from the standard input device.
  getChar :: IO Char

  -- | The getContents operation returns all user input as a single string, which is read lazily as it is needed.
  getContents :: IO String

  -- | The getContents' operation returns all user input as a single string, which is fully read before being returned
  getContents' :: IO String

  -- | Read a line from the standard input device.
  getLine :: IO String

  -- | Computation hClose hdl makes handle hdl closed. Before the computation finishes, if hdl is writable its buffer is flushed as for hFlush. Performing hClose on a handle that has already been closed has no effect; doing so is not an error. All other operations on a closed handle will fail. If hClose fails for any reason, any further operations (apart from hClose) on the handle will still fail as if hdl had been successfully closed.
  hClose :: Handle -> IO ()

  -- | For a handle hdl which attached to a physical file, hFileSize hdl returns the size of that file in 8-bit bytes.
  hFileSize :: Handle -> IO Integer

  -- | The action hFlush hdl causes any items buffered for output in handle hdl to be sent immediately to the operating system.
  hFlush :: Handle -> IO ()

  -- | hGetBuf hdl buf count reads data from the handle hdl into the buffer buf until either EOF is reached or count 8-bit bytes have been read. It returns the number of bytes actually read. This may be zero if EOF was reached before any data was read (or if count is zero).
  hGetBuf :: Handle -> Ptr a -> Int -> IO Int

  -- | Computation hGetBuffering hdl returns the current buffering mode for hdl.
  hGetBuffering :: Handle -> IO BufferMode

  -- | hGetBufNonBlocking hdl buf count reads data from the handle hdl into the buffer buf until either EOF is reached, or count 8-bit bytes have been read, or there is no more data available to read immediately.
  hGetBufNonBlocking :: Handle -> Ptr a -> Int -> IO Int

  -- | hGetBufSome hdl buf count reads data from the handle hdl into the buffer buf. If there is any data available to read, then hGetBufSome returns it immediately; it only blocks if there is no data to be read.
  hGetBufSome :: Handle -> Ptr a -> Int -> IO Int

  -- | Computation hGetChar hdl reads a character from the file or channel managed by hdl, blocking until a character is available.
  hGetChar :: Handle -> IO Char

  -- | Computation hGetContents hdl returns the list of characters corresponding to the unread portion of the channel or file managed by hdl, which is put into an intermediate state, semi-closed. In this state, hdl is effectively closed, but items are read from hdl on demand and accumulated in a special list returned by hGetContents hdl.
  hGetContents :: Handle -> IO String

  -- | The hGetContents' operation reads all input on the given handle before returning it as a String and closing the handle.
  hGetContents' :: Handle -> IO String

  -- | Get the echoing status of a handle connected to a terminal.
  hGetEcho :: Handle -> IO Bool

  -- | Return the current TextEncoding for the specified Handle, or Nothing if the Handle is in binary mode.
  hGetEncoding :: Handle -> IO (Maybe TextEncoding)

  -- | Computation hGetLine hdl reads a line from the file or channel managed by hdl. hGetLine does not return the newline as part of the result.
  hGetLine :: Handle -> IO String

  -- | Computation hGetPosn hdl returns the current I/O position of hdl as a value of the abstract type HandlePosn.
  hGetPosn :: Handle -> IO HandlePosn

  -- | hIsOpen hdl returns whether the handle is closed. If the haType of hdl is ClosedHandle this returns True and False otherwise.
  hIsClosed :: Handle -> IO Bool

  -- | For a readable handle hdl, hIsEOF hdl returns True if no further input can be taken from hdl or for a physical file, if the current I/O position is equal to the length of the file. Otherwise, it returns False.
  hIsEOF :: Handle -> IO Bool

  -- | hIsOpen hdl returns whether the handle is open. If the haType of hdl is ClosedHandle or SemiClosedHandle this returns False and True otherwise.
  hIsOpen :: Handle -> IO Bool

  -- | hIsReadable hdl returns whether it is possible to read from the handle.
  hIsReadable :: Handle -> IO Bool

  -- | hIsSeekable hdl returns whether it is possible to hSeek with the given handle.
  hIsSeekable :: Handle -> IO Bool

  -- | Is the handle connected to a terminal?
  hIsTerminalDevice :: Handle -> IO Bool

  -- | hIsWritable hdl returns whether it is possible to write to the handle.
  hIsWritable :: Handle -> IO Bool

  -- | Computation hLookAhead returns the next character from the handle without removing it from the input buffer, blocking until a character is available.
  hLookAhead :: Handle -> IO Char

  -- | Computation hPrint hdl t writes the string representation of t given by the show function to the file or channel managed by hdl and appends a newline.
  hPrint :: Show a => Handle -> a -> IO ()

  -- | hPutBuf hdl buf count writes count 8-bit bytes from the buffer buf to the handle hdl. It returns ().
  hPutBuf :: Handle -> Ptr a -> Int -> IO ()

  -- | Apply `System.IO.hPutBufNonBlocking` at type `Handle -> Ptr a -> Int -> IO Int`.
  hPutBufNonBlocking :: Handle -> Ptr a -> Int -> IO Int

  -- | Computation hPutChar hdl ch writes the character ch to the file or channel managed by hdl. Characters may be buffered if buffering is enabled for hdl.
  hPutChar :: Handle -> Char -> IO ()

  -- | Computation hPutStr hdl s writes the string s to the file or channel managed by hdl.
  hPutStr :: Handle -> String -> IO ()

  -- | The same as hPutStr, but adds a newline character.
  hPutStrLn :: Handle -> String -> IO ()

  -- | Computation hReady hdl indicates whether at least one item is available for input from handle hdl.
  hReady :: Handle -> IO Bool

  -- | Computation hSeek hdl mode i sets the position of handle hdl depending on mode. The offset i is given in terms of 8-bit bytes.
  hSeek :: Handle -> SeekMode -> Integer -> IO ()

  -- | Select binary mode (True) or text mode (False) on a open handle. (See also openBinaryFile.)
  hSetBinaryMode :: Handle -> Bool -> IO ()

  -- | Computation hSetBuffering hdl mode sets the mode of buffering for handle hdl on subsequent reads and writes.
  hSetBuffering :: Handle -> BufferMode -> IO ()

  -- | Set the echoing status of a handle connected to a terminal.
  hSetEcho :: Handle -> Bool -> IO ()

  -- | The action hSetEncoding hdl encoding changes the text encoding for the handle hdl to encoding. The default encoding when a Handle is created is localeEncoding, namely the default encoding for the current locale.
  hSetEncoding :: Handle -> TextEncoding -> IO ()

  -- | hSetFileSize hdl size truncates the physical file with handle hdl to size bytes.
  hSetFileSize :: Handle -> Integer -> IO ()

  -- | Set the NewlineMode on the specified Handle. All buffered data is flushed first.
  hSetNewlineMode :: Handle -> NewlineMode -> IO ()

  -- | If a call to hGetPosn hdl returns a position p, then computation hSetPosn p sets the position of hdl to the position it held at the time of the call to hGetPosn.
  hSetPosn :: HandlePosn -> IO ()

  -- | hShow is in the IO monad, and gives more comprehensive output than the (pure) instance of Show for Handle.
  hShow :: Handle -> IO String

  -- | Computation hTell hdl returns the current position of the handle hdl, as the number of bytes from the beginning of the file. The value returned may be subsequently passed to hSeek to reposition the handle to the current position.
  hTell :: Handle -> IO Integer

  -- | Computation hWaitForInput hdl t waits until input is available on handle hdl. It returns True as soon as input is available on hdl, or False if no input is available within t milliseconds. Note that hWaitForInput waits until one or more full characters are available, which means that it needs to do decoding, and hence may fail with a decoding error.
  hWaitForInput :: Handle -> Int -> IO Bool

  -- | interact f takes the entire input from stdin and applies f to it. The resulting string is written to the stdout device.
  interact :: (String -> String) -> IO ()

  -- | The computation isEOF is identical to hIsEOF, except that it works only on stdin.
  isEOF :: IO Bool

  -- | The Latin1 (ISO8859-1) encoding. This encoding maps bytes directly to the first 256 Unicode code points, and is thus not a complete Unicode encoding. An attempt to write a character greater than '\255' to a Handle using the latin1 encoding will result in an error.
  latin1 :: TextEncoding

  -- | The encoding of the current locale.
  localeEncoding :: TextEncoding

  -- | Look up the named Unicode encoding. May fail with
  mkTextEncoding :: String -> IO TextEncoding

  -- | The native newline representation for the current platform: LF on Unix systems, CRLF on Windows.
  nativeNewline :: Newline

  -- | Use the native newline representation on both input and output
  nativeNewlineMode :: NewlineMode

  -- | Do no newline translation at all.
  noNewlineTranslation :: NewlineMode

  -- | The computation openBinaryFile path mode returns a file handle that can be used to interact with the binary file.
  openBinaryFile :: FilePath -> IOMode -> IO Handle

  -- | Like openTempFile, but opens the file in binary mode. See openBinaryFile for more comments.
  openBinaryTempFile :: FilePath -> String -> IO (FilePath, Handle)

  -- | Like openBinaryTempFile, but uses the default file permissions
  openBinaryTempFileWithDefaultPermissions :: FilePath -> String -> IO (FilePath, Handle)

  -- | The computation openFile path mode returns a file handle that can be used to interact with the file.
  openFile :: FilePath -> IOMode -> IO Handle

  -- | The function creates a temporary file in ReadWrite mode. The created file isn't deleted automatically, so you need to delete it manually.
  openTempFile :: FilePath -> String -> IO (FilePath, Handle)

  -- | Like openTempFile, but uses the default file permissions
  openTempFileWithDefaultPermissions :: FilePath -> String -> IO (FilePath, Handle)

  -- | The print function outputs a value of any printable type to the standard output device. Printable types are those that are instances of class Show; print converts values to strings for output using the show operation and adds a newline.
  print :: Show a => a -> IO ()

  -- | Write a character to the standard output device
  putChar :: Char -> IO ()

  -- | Write a string to the standard output device
  putStr :: String -> IO ()

  -- | The same as putStr, but adds a newline character.
  putStrLn :: String -> IO ()

  -- | The readFile function reads a file and returns the contents of the file as a string.
  readFile :: FilePath -> IO String

  -- | The readFile' function reads a file and returns the contents of the file as a string.
  readFile' :: FilePath -> IO String

  -- | The readIO function is similar to read except that it signals parse failure to the IO monad instead of terminating the program.
  readIO :: Read a => String -> IO a

  -- | The readLn function combines getLine and readIO.
  readLn :: Read a => IO a

  -- | stderr is a handle managing the programs standard error.
  stderr :: Handle

  -- | stdin is a handle managing the programs standard input.
  stdin :: Handle

  -- | stdout is a handle managing the programs standard output.
  stdout :: Handle

  -- | Map '\r\n' into '\n' on input, and '\n' to the native newline representation on output. This mode can be used on any platform, and works with text files using any newline convention. The downside is that readFile >>= writeFile might yield a different file.
  universalNewlineMode :: NewlineMode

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

  -- | The computation withBinaryFile path mode action opens the binary file and runs action with the obtained handle before closing the binary file.
  withBinaryFile :: FilePath -> IOMode -> (Handle -> IO r) -> IO r

  -- | The computation withFile path mode action opens the file and runs action with the obtained handle before closing the file.
  withFile :: FilePath -> IOMode -> (Handle -> IO r) -> IO r

  -- | The computation writeFile file str function writes the string str, to the file file.
  writeFile :: FilePath -> String -> IO ()

  -- | the representation of newlines on input
  inputNL :: NewlineMode -> Newline

  -- | the representation of newlines on output
  outputNL :: NewlineMode -> Newline
