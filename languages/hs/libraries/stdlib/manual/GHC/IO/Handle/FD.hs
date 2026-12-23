-- | Import `GHC.IO.Handle.FD` to use the exported functions from `base`.
module GHC.IO.Handle.FD where

  -- | Turn an existing file descriptor into a Handle. This is used by various external libraries to make Handles.
  fdToHandle :: FD -> IO Handle

  -- | Old API kept to avoid breaking clients
  fdToHandle' :: CInt -> Maybe IODeviceType -> Bool -> FilePath -> IOMode -> Bool -> IO Handle

  -- | Turn an existing Handle into a file descriptor. This function throws an IOError if the Handle does not reference a file descriptor.
  handleToFd :: Handle -> IO FD

  -- | Apply `GHC.IO.Handle.FD.mkHandleFromFD` at type `FD -> IODeviceType -> FilePath -> IOMode -> Bool -> Maybe TextEncoding -> IO Handle`.
  mkHandleFromFD :: FD -> IODeviceType -> FilePath -> IOMode -> Bool -> Maybe TextEncoding -> IO Handle

  -- | Like openFile, but open the file in binary mode. On Windows, reading a file in text mode (which is the default) will translate CRLF to LF, and writing will translate LF to CRLF. This is usually what you want with text files. With binary files this is undesirable; also, as usual under Microsoft operating systems, text mode treats control-Z as EOF. Binary mode turns off all special treatment of end-of-line and end-of-file characters. (See also hSetBinaryMode.)
  openBinaryFile :: FilePath -> IOMode -> IO Handle

  -- | Computation openFile file mode allocates and returns a new, open handle to manage the file file. It manages input if mode is ReadMode, output if mode is WriteMode or AppendMode, and both input and output if mode is ReadWriteMode.
  openFile :: FilePath -> IOMode -> IO Handle

  -- | Like openFile, but opens the file in ordinary blocking mode. This can be useful for opening a FIFO for writing: if we open in non-blocking mode then the open will fail if there are no readers, whereas a blocking open will block until a reader appear.
  openFileBlocking :: FilePath -> IOMode -> IO Handle

  -- | A handle managing output to the Haskell program's standard error channel.
  stderr :: Handle

  -- | A handle managing input from the Haskell program's standard input channel.
  stdin :: Handle

  -- | A handle managing output to the Haskell program's standard output channel.
  stdout :: Handle

  -- | A version of openBinaryFile that takes an action to perform with the handle. If an exception occurs in the action, then the file will be closed automatically. The action should close the file when finished with it so the file does not remain open until the garbage collector collects the handle.
  withBinaryFile :: FilePath -> IOMode -> (Handle -> IO r) -> IO r

  -- | withFile name mode act opens a file like openFile and passes the resulting handle to the computation act. The handle will be closed on exit from withFile, whether by normal termination or by raising an exception. If closing the handle raises an exception, then this exception will be raised by withFile rather than any exception raised by act.
  withFile :: FilePath -> IOMode -> (Handle -> IO r) -> IO r

  -- | withFileBlocking name mode act opens a file like openFileBlocking and passes the resulting handle to the computation act. The handle will be closed on exit from withFileBlocking, whether by normal termination or by raising an exception. If closing the handle raises an exception, then this exception will be raised by withFile rather than any exception raised by act.
  withFileBlocking :: FilePath -> IOMode -> (Handle -> IO r) -> IO r
