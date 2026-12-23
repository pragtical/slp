-- | Import `GHC.IO.Handle.Text` to use the exported functions from `base`.
module GHC.IO.Handle.Text where

  -- | Apply `GHC.IO.Handle.Text.commitBuffer'` at type `RawCharBuffer -> Int -> Int -> Bool -> Bool -> Handle__ -> IO CharBuffer`.
  commitBuffer' :: RawCharBuffer -> Int -> Int -> Bool -> Bool -> Handle__ -> IO CharBuffer

  -- | hGetBuf hdl buf count reads data from the handle hdl into the buffer buf until either EOF is reached or count 8-bit bytes have been read. It returns the number of bytes actually read. This may be zero if EOF was reached before any data was read (or if count is zero).
  hGetBuf :: Handle -> Ptr a -> Int -> IO Int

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

  -- | Computation hGetLine hdl reads a line from the file or channel managed by hdl. hGetLine does not return the newline as part of the result.
  hGetLine :: Handle -> IO String

  -- | hPutBuf hdl buf count writes count 8-bit bytes from the buffer buf to the handle hdl. It returns ().
  hPutBuf :: Handle -> Ptr a -> Int -> IO ()

  -- | Apply `GHC.IO.Handle.Text.hPutBufNonBlocking` at type `Handle -> Ptr a -> Int -> IO Int`.
  hPutBufNonBlocking :: Handle -> Ptr a -> Int -> IO Int

  -- | Computation hPutChar hdl ch writes the character ch to the file or channel managed by hdl. Characters may be buffered if buffering is enabled for hdl.
  hPutChar :: Handle -> Char -> IO ()

  -- | Computation hPutStr hdl s writes the string s to the file or channel managed by hdl.
  hPutStr :: Handle -> String -> IO ()

  -- | The same as hPutStr, but adds a newline character.
  hPutStrLn :: Handle -> String -> IO ()

  -- | Computation hWaitForInput hdl t waits until input is available on handle hdl. It returns True as soon as input is available on hdl, or False if no input is available within t milliseconds. Note that hWaitForInput waits until one or more full characters are available, which means that it needs to do decoding, and hence may fail with a decoding error.
  hWaitForInput :: Handle -> Int -> IO Bool

  -- | Apply `GHC.IO.Handle.Text.memcpy` at type `Ptr a -> Ptr a -> CSize -> IO (Ptr ())`.
  memcpy :: Ptr a -> Ptr a -> CSize -> IO (Ptr ())
