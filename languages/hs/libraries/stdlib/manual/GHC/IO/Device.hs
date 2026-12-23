-- | Import `GHC.IO.Device` to use the exported functions from `base`.
module GHC.IO.Device where

  -- | closes the device. Further operations on the device should produce exceptions.
  close :: a -> IO ()

  -- | returns the IODeviceType corresponding to this device.
  devType :: a -> IO IODeviceType

  -- | duplicates the device, if possible. The new device is expected to share a file pointer with the original device (like Unix dup).
  dup :: a -> IO a

  -- | dup2 source target replaces the target device with the source device. The target device is closed first, if necessary, and then it is made into a duplicate of the first device (like Unix dup2).
  dup2 :: a -> a -> IO a

  -- | returns the current echoing status.
  getEcho :: a -> IO Bool

  -- | return the size of the data.
  getSize :: a -> IO Integer

  -- | returns True if the device supports seek operations.
  isSeekable :: a -> IO Bool

  -- | returns True if the device is a terminal or console.
  isTerminal :: a -> IO Bool

  -- | Read up to the specified number of bytes starting from a specified offset, returning the number of bytes actually read. This function should only block if there is no data available. If there is not enough data available, then the function should just return the available data. A return value of zero indicates that the end of the data stream (e.g. end of file) has been reached.
  read :: a -> Ptr Word8 -> Word64 -> Int -> IO Int

  -- | Read up to the specified number of bytes starting from a specified offset, returning the number of bytes actually read, or Nothing if the end of the stream has been reached.
  readNonBlocking :: a -> Ptr Word8 -> Word64 -> Int -> IO (Maybe Int)

  -- | ready dev write msecs returns True if the device has data to read (if write is False) or space to write new data (if write is True). msecs specifies how long to wait, in milliseconds.
  ready :: a -> Bool -> Int -> IO Bool

  -- | seek to the specified position in the data.
  seek :: a -> SeekMode -> Integer -> IO Integer

  -- | for terminal devices, changes whether characters are echoed on the device.
  setEcho :: a -> Bool -> IO ()

  -- | some devices (e.g. terminals) support a "raw" mode where characters entered are immediately made available to the program. If available, this operation enables raw mode.
  setRaw :: a -> Bool -> IO ()

  -- | change the size of the data.
  setSize :: a -> Integer -> IO ()

  -- | return the current position in the data.
  tell :: a -> IO Integer

  -- | Write the specified number of bytes starting at a given offset.
  write :: a -> Ptr Word8 -> Word64 -> Int -> IO ()

  -- | Write up to the specified number of bytes without blocking starting at a given offset. Returns the actual number of bytes written.
  writeNonBlocking :: a -> Ptr Word8 -> Word64 -> Int -> IO Int
