-- | Import `GHC.IO.BufferedIO` to use the exported functions from `base`.
module GHC.IO.BufferedIO where

  -- | Prepares an empty write buffer. This lets the device decide how to set up a write buffer: the buffer may need to point to a specific location in memory, for example. This is typically used by the client when switching from reading to writing on a buffered read/write device.
  emptyWriteBuffer :: dev -> Buffer Word8 -> IO (Buffer Word8)

  -- | reads bytes into the buffer, blocking if there are no bytes available. Returns the number of bytes read (zero indicates end-of-file), and the new buffer.
  fillReadBuffer :: dev -> Buffer Word8 -> IO (Int, Buffer Word8)

  -- | reads bytes into the buffer without blocking. Returns the number of bytes read (Nothing indicates end-of-file), and the new buffer.
  fillReadBuffer0 :: dev -> Buffer Word8 -> IO (Maybe Int, Buffer Word8)

  -- | Flush all the data from the supplied write buffer out to the device. The returned buffer should be empty, and ready for writing.
  flushWriteBuffer :: dev -> Buffer Word8 -> IO (Buffer Word8)

  -- | Flush data from the supplied write buffer out to the device without blocking. Returns the number of bytes written and the remaining buffer.
  flushWriteBuffer0 :: dev -> Buffer Word8 -> IO (Int, Buffer Word8)

  -- | allocate a new buffer. The size of the buffer is at the discretion of the device; e.g. for a memory-mapped file the buffer will probably cover the entire file.
  newBuffer :: dev -> BufferState -> IO (Buffer Word8)

  -- | Apply `GHC.IO.BufferedIO.readBuf` at type `RawIO dev => dev -> Buffer Word8 -> IO (Int, Buffer Word8)`.
  readBuf :: RawIO dev => dev -> Buffer Word8 -> IO (Int, Buffer Word8)

  -- | Apply `GHC.IO.BufferedIO.readBufNonBlocking` at type `RawIO dev => dev -> Buffer Word8 -> IO (Maybe Int, Buffer Word8)`.
  readBufNonBlocking :: RawIO dev => dev -> Buffer Word8 -> IO (Maybe Int, Buffer Word8)

  -- | Apply `GHC.IO.BufferedIO.writeBuf` at type `RawIO dev => dev -> Buffer Word8 -> IO (Buffer Word8)`.
  writeBuf :: RawIO dev => dev -> Buffer Word8 -> IO (Buffer Word8)

  -- | &copy; The University of Glasgow and othersLicensed under a BSD-style license (see top of the page). https://downloads.haskell.org/~ghc/9.14.1/docs/libraries/base-4.22.0.0-66f8/GHC-IO-BufferedIO.html
  writeBufNonBlocking :: RawIO dev => dev -> Buffer Word8 -> IO (Int, Buffer Word8)
