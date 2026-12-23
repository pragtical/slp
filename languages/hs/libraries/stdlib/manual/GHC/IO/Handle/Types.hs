-- | Import `GHC.IO.Handle.Types` to use the exported functions from `base`.
module GHC.IO.Handle.Types where

  -- | Apply `GHC.IO.Handle.Types.checkHandleInvariants` at type `Handle__ -> IO ()`.
  checkHandleInvariants :: Handle__ -> IO ()

  -- | isAppendHandleType hdlType returns True if hdlType is AppendHandle.
  isAppendHandleType :: HandleType -> Bool

  -- | isReadableHandleType hdlType returns True if hdlType is one of ReadHandle and ReadWriteHandle.
  isReadableHandleType :: HandleType -> Bool

  -- | isReadWriteHandleType hdlType returns True if hdlType is ReadWriteHandle.
  isReadWriteHandleType :: HandleType -> Bool

  -- | isWritableHandleType hdlType returns True if hdlType is one of AppendHandle, WriteHandle and ReadWriteHandle.
  isWritableHandleType :: HandleType -> Bool

  -- | The native newline representation for the current platform: LF on Unix systems, CRLF on Windows.
  nativeNewline :: Newline

  -- | Use the native newline representation on both input and output
  nativeNewlineMode :: NewlineMode

  -- | Do no newline translation at all.
  noNewlineTranslation :: NewlineMode

  -- | Apply `GHC.IO.Handle.Types.showHandle` at type `FilePath -> String -> String`.
  showHandle :: FilePath -> String -> String

  -- | Map '\r\n' into '\n' on input, and '\n' to the native newline representation on output. This mode can be used on any platform, and works with text files using any newline convention. The downside is that readFile >>= writeFile might yield a different file.
  universalNewlineMode :: NewlineMode

  -- | Apply `GHC.IO.Handle.Types.haDevice` at type `Handle__ -> !dev`.
  haDevice :: Handle__ -> !dev

  -- | Apply `GHC.IO.Handle.Types.haType` at type `Handle__ -> HandleType`.
  haType :: Handle__ -> HandleType

  -- | Apply `GHC.IO.Handle.Types.haByteBuffer` at type `Handle__ -> !(IORef (Buffer Word8))`.
  haByteBuffer :: Handle__ -> !(IORef (Buffer Word8))

  -- | Apply `GHC.IO.Handle.Types.haBufferMode` at type `Handle__ -> BufferMode`.
  haBufferMode :: Handle__ -> BufferMode

  -- | The byte buffer just before we did our last batch of decoding.
  haLastDecode :: Handle__ -> !(IORef (dec_state, Buffer Word8))

  -- | Apply `GHC.IO.Handle.Types.haCharBuffer` at type `Handle__ -> !(IORef (Buffer CharBufElem))`.
  haCharBuffer :: Handle__ -> !(IORef (Buffer CharBufElem))

  -- | Apply `GHC.IO.Handle.Types.haBuffers` at type `Handle__ -> !(IORef (BufferList CharBufElem))`.
  haBuffers :: Handle__ -> !(IORef (BufferList CharBufElem))

  -- | Apply `GHC.IO.Handle.Types.haEncoder` at type `Handle__ -> Maybe (TextEncoder enc_state)`.
  haEncoder :: Handle__ -> Maybe (TextEncoder enc_state)

  -- | Apply `GHC.IO.Handle.Types.haDecoder` at type `Handle__ -> Maybe (TextDecoder dec_state)`.
  haDecoder :: Handle__ -> Maybe (TextDecoder dec_state)

  -- | Apply `GHC.IO.Handle.Types.haCodec` at type `Handle__ -> Maybe TextEncoding`.
  haCodec :: Handle__ -> Maybe TextEncoding

  -- | Apply `GHC.IO.Handle.Types.haInputNL` at type `Handle__ -> Newline`.
  haInputNL :: Handle__ -> Newline

  -- | Apply `GHC.IO.Handle.Types.haOutputNL` at type `Handle__ -> Newline`.
  haOutputNL :: Handle__ -> Newline

  -- | Apply `GHC.IO.Handle.Types.haOtherSide` at type `Handle__ -> Maybe (MVar Handle__)`.
  haOtherSide :: Handle__ -> Maybe (MVar Handle__)

  -- | the representation of newlines on input
  inputNL :: NewlineMode -> Newline

  -- | the representation of newlines on output
  outputNL :: NewlineMode -> Newline
