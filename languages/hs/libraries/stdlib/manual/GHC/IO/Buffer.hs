-- | Import `GHC.IO.Buffer` to use the exported functions from `base`.
module GHC.IO.Buffer where

  -- | Apply `GHC.IO.Buffer.bufferAdd` at type `Int -> Buffer e -> Buffer e`.
  bufferAdd :: Int -> Buffer e -> Buffer e

  -- | Apply `GHC.IO.Buffer.bufferAddOffset` at type `Int -> Buffer e -> Buffer e`.
  bufferAddOffset :: Int -> Buffer e -> Buffer e

  -- | Apply `GHC.IO.Buffer.bufferAdjustL` at type `Int -> Buffer e -> Buffer e`.
  bufferAdjustL :: Int -> Buffer e -> Buffer e

  -- | Apply `GHC.IO.Buffer.bufferAdjustOffset` at type `Word64 -> Buffer e -> Buffer e`.
  bufferAdjustOffset :: Word64 -> Buffer e -> Buffer e

  -- | Apply `GHC.IO.Buffer.bufferAvailable` at type `Buffer e -> Int`.
  bufferAvailable :: Buffer e -> Int

  -- | Apply `GHC.IO.Buffer.bufferElems` at type `Buffer e -> Int`.
  bufferElems :: Buffer e -> Int

  -- | Apply `GHC.IO.Buffer.bufferOffset` at type `Buffer e -> Word64`.
  bufferOffset :: Buffer e -> Word64

  -- | Apply `GHC.IO.Buffer.bufferRemove` at type `Int -> Buffer e -> Buffer e`.
  bufferRemove :: Int -> Buffer e -> Buffer e

  -- | &copy; The University of Glasgow and othersLicensed under a BSD-style license (see top of the page). https://downloads.haskell.org/~ghc/9.14.1/docs/libraries/base-4.22.0.0-66f8/GHC-IO-Buffer.html
  charSize :: Int

  -- | Apply `GHC.IO.Buffer.checkBuffer` at type `Buffer a -> IO ()`.
  checkBuffer :: Buffer a -> IO ()

  -- | Apply `GHC.IO.Buffer.emptyBuffer` at type `RawBuffer e -> Int -> BufferState -> Buffer e`.
  emptyBuffer :: RawBuffer e -> Int -> BufferState -> Buffer e

  -- | Apply `GHC.IO.Buffer.isEmptyBuffer` at type `Buffer e -> Bool`.
  isEmptyBuffer :: Buffer e -> Bool

  -- | Apply `GHC.IO.Buffer.isFullBuffer` at type `Buffer e -> Bool`.
  isFullBuffer :: Buffer e -> Bool

  -- | Apply `GHC.IO.Buffer.isFullCharBuffer` at type `Buffer e -> Bool`.
  isFullCharBuffer :: Buffer e -> Bool

  -- | Apply `GHC.IO.Buffer.isWriteBuffer` at type `Buffer e -> Bool`.
  isWriteBuffer :: Buffer e -> Bool

  -- | Apply `GHC.IO.Buffer.newBuffer` at type `Int -> Int -> BufferState -> IO (Buffer e)`.
  newBuffer :: Int -> Int -> BufferState -> IO (Buffer e)

  -- | Apply `GHC.IO.Buffer.newByteBuffer` at type `Int -> BufferState -> IO (Buffer Word8)`.
  newByteBuffer :: Int -> BufferState -> IO (Buffer Word8)

  -- | Apply `GHC.IO.Buffer.newCharBuffer` at type `Int -> BufferState -> IO CharBuffer`.
  newCharBuffer :: Int -> BufferState -> IO CharBuffer

  -- | Apply `GHC.IO.Buffer.peekCharBuf` at type `RawCharBuffer -> Int -> IO Char`.
  peekCharBuf :: RawCharBuffer -> Int -> IO Char

  -- | Apply `GHC.IO.Buffer.readCharBuf` at type `RawCharBuffer -> Int -> IO (Char, Int)`.
  readCharBuf :: RawCharBuffer -> Int -> IO (Char, Int)

  -- | Apply `GHC.IO.Buffer.readCharBufPtr` at type `Ptr CharBufElem -> Int -> IO (Char, Int)`.
  readCharBufPtr :: Ptr CharBufElem -> Int -> IO (Char, Int)

  -- | Apply `GHC.IO.Buffer.readWord8Buf` at type `RawBuffer Word8 -> Int -> IO Word8`.
  readWord8Buf :: RawBuffer Word8 -> Int -> IO Word8

  -- | slides the contents of the buffer to the beginning
  slideContents :: Buffer Word8 -> IO (Buffer Word8)

  -- | Apply `GHC.IO.Buffer.summaryBuffer` at type `Buffer a -> String`.
  summaryBuffer :: Buffer a -> String

  -- | Apply `GHC.IO.Buffer.withBuffer` at type `Buffer e -> (Ptr e -> IO a) -> IO a`.
  withBuffer :: Buffer e -> (Ptr e -> IO a) -> IO a

  -- | Apply `GHC.IO.Buffer.withRawBuffer` at type `RawBuffer e -> (Ptr e -> IO a) -> IO a`.
  withRawBuffer :: RawBuffer e -> (Ptr e -> IO a) -> IO a

  -- | Apply `GHC.IO.Buffer.writeCharBuf` at type `RawCharBuffer -> Int -> Char -> IO Int`.
  writeCharBuf :: RawCharBuffer -> Int -> Char -> IO Int

  -- | Apply `GHC.IO.Buffer.writeCharBufPtr` at type `Ptr CharBufElem -> Int -> Char -> IO Int`.
  writeCharBufPtr :: Ptr CharBufElem -> Int -> Char -> IO Int

  -- | Apply `GHC.IO.Buffer.writeWord8Buf` at type `RawBuffer Word8 -> Int -> Word8 -> IO ()`.
  writeWord8Buf :: RawBuffer Word8 -> Int -> Word8 -> IO ()

  -- | Apply `GHC.IO.Buffer.bufRaw` at type `Buffer -> !(RawBuffer e)`.
  bufRaw :: Buffer -> !(RawBuffer e)

  -- | Apply `GHC.IO.Buffer.bufState` at type `Buffer -> BufferState`.
  bufState :: Buffer -> BufferState

  -- | Apply `GHC.IO.Buffer.bufSize` at type `Buffer -> !Int`.
  bufSize :: Buffer -> !Int

  -- | Apply `GHC.IO.Buffer.bufOffset` at type `Buffer -> !Word64`.
  bufOffset :: Buffer -> !Word64

  -- | Apply `GHC.IO.Buffer.bufL` at type `Buffer -> !Int`.
  bufL :: Buffer -> !Int

  -- | Apply `GHC.IO.Buffer.bufR` at type `Buffer -> !Int`.
  bufR :: Buffer -> !Int
