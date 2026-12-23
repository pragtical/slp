-- | Import `GHC.IO.Handle` to use the exported functions from `base`.
module GHC.IO.Handle where

  -- | Computation hClose hdl makes handle hdl closed. Before the computation finishes, if hdl is writable its buffer is flushed as for hFlush. Performing hClose on a handle that has already been closed has no effect; doing so is not an error. All other operations on a closed handle will fail. If hClose fails for any reason, any further operations (apart from hClose) on the handle will still fail as if hdl had been successfully closed.
  hClose :: Handle -> IO ()

  -- | Apply `GHC.IO.Handle.hClose_help` at type `Handle__ -> IO (Handle__, Maybe SomeException)`.
  hClose_help :: Handle__ -> IO (Handle__, Maybe SomeException)

  -- | Returns a duplicate of the original handle, with its own buffer. The two Handles will share a file pointer, however. The original handle's buffer is flushed, including discarding any input data, before the handle is duplicated.
  hDuplicate :: Handle -> IO Handle

  -- | Makes the second handle a duplicate of the first handle. The second handle will be closed first, if it is not already.
  hDuplicateTo :: Handle -> Handle -> IO ()

  -- | For a handle hdl which attached to a physical file, hFileSize hdl returns the size of that file in 8-bit bytes.
  hFileSize :: Handle -> IO Integer

  -- | The action hFlush hdl causes any items buffered for output in handle hdl to be sent immediately to the operating system.
  hFlush :: Handle -> IO ()

  -- | The action hFlushAll hdl flushes all buffered data in hdl, including any buffered read data. Buffered read data is flushed by seeking the file position back to the point before the buffered data was read, and hence only works if hdl is seekable (see hIsSeekable).
  hFlushAll :: Handle -> IO ()

  -- | hGetBuf hdl buf count reads data from the handle hdl into the buffer buf until either EOF is reached or count 8-bit bytes have been read. It returns the number of bytes actually read. This may be zero if EOF was reached before any data was read (or if count is zero).
  hGetBuf :: Handle -> Ptr a -> Int -> IO Int

  -- | Computation hGetBuffering hdl returns the current buffering mode for hdl.
  hGetBuffering :: Handle -> IO BufferMode

  -- | hGetBufNonBlocking hdl buf count reads data from the handle hdl into the buffer buf until either EOF is reached, or count 8-bit bytes have been read, or there is no more data available to read immediately.
  hGetBufNonBlocking :: Handle -> Ptr a -> Int -> IO Int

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

  -- | If a Handle references a file descriptor, attempt to lock contents of the underlying file in appropriate mode. If the file is already locked in incompatible mode, this function blocks until the lock is established. The lock is automatically released upon closing a Handle.
  hLock :: Handle -> LockMode -> IO ()

  -- | Computation hLookAhead returns the next character from the handle without removing it from the input buffer, blocking until a character is available.
  hLookAhead :: Handle -> IO Char

  -- | hPutBuf hdl buf count writes count 8-bit bytes from the buffer buf to the handle hdl. It returns ().
  hPutBuf :: Handle -> Ptr a -> Int -> IO ()

  -- | &copy; The University of Glasgow and othersLicensed under a BSD-style license (see top of the page). https://downloads.haskell.org/~ghc/9.14.1/docs/libraries/base-4.22.0.0-66f8/GHC-IO-Handle.html
  hPutBufNonBlocking :: Handle -> Ptr a -> Int -> IO Int

  -- | Computation hPutChar hdl ch writes the character ch to the file or channel managed by hdl. Characters may be buffered if buffering is enabled for hdl.
  hPutChar :: Handle -> Char -> IO ()

  -- | Computation hPutStr hdl s writes the string s to the file or channel managed by hdl.
  hPutStr :: Handle -> String -> IO ()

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

  -- | Non-blocking version of hLock.
  hTryLock :: Handle -> LockMode -> IO Bool

  -- | Computation hWaitForInput hdl t waits until input is available on handle hdl. It returns True as soon as input is available on hdl, or False if no input is available within t milliseconds. Note that hWaitForInput waits until one or more full characters are available, which means that it needs to do decoding, and hence may fail with a decoding error.
  hWaitForInput :: Handle -> Int -> IO Bool

  -- | The computation isEOF is identical to hIsEOF, except that it works only on stdin.
  isEOF :: IO Bool

  -- | like mkFileHandle, except that a Handle is created with two independent buffers, one for reading and one for writing. Used for full-duplex streams, such as network sockets.
  mkDuplexHandle :: (RawIO dev, IODevice dev, BufferedIO dev, Typeable dev) => dev -> FilePath -> Maybe TextEncoding -> NewlineMode -> IO Handle

  -- | makes a new Handle
  mkFileHandle :: (RawIO dev, IODevice dev, BufferedIO dev, Typeable dev) => dev -> FilePath -> IOMode -> Maybe TextEncoding -> NewlineMode -> IO Handle

  -- | The native newline representation for the current platform: LF on Unix systems, CRLF on Windows.
  nativeNewline :: Newline

  -- | Use the native newline representation on both input and output
  nativeNewlineMode :: NewlineMode

  -- | Do no newline translation at all.
  noNewlineTranslation :: NewlineMode

  -- | Map '\r\n' into '\n' on input, and '\n' to the native newline representation on output. This mode can be used on any platform, and works with text files using any newline convention. The downside is that readFile >>= writeFile might yield a different file.
  universalNewlineMode :: NewlineMode

  -- | the representation of newlines on input
  inputNL :: NewlineMode -> Newline

  -- | the representation of newlines on output
  outputNL :: NewlineMode -> Newline
