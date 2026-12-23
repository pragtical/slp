// Package cipher implements standard block cipher modes that can be wrapped around low-level block cipher implementations.
package cipher // import "crypto/cipher"

// NewCBCEncrypter returns a BlockMode which encrypts in cipher block chaining mode, using the given Block. The length of iv must be the same as the Block's block size.
func NewCBCEncrypter(b Block, iv []byte) BlockMode

// NewCBCDecrypter returns a BlockMode which decrypts in cipher block chaining mode, using the given Block. The length of iv must be the same as the Block's block size and must match the iv used to encrypt the data.
func NewCBCDecrypter(b Block, iv []byte) BlockMode

// NewCFBEncrypter returns a [Stream] which encrypts with cipher feedback mode, using the given [Block]. The iv must be the same length as the [Block]'s block size.
func NewCFBEncrypter(block Block, iv []byte) Stream

// NewCFBDecrypter returns a [Stream] which decrypts with cipher feedback mode, using the given [Block]. The iv must be the same length as the [Block]'s block size.
func NewCFBDecrypter(block Block, iv []byte) Stream

// A Block represents an implementation of block cipher using a given key. It provides the capability to encrypt or decrypt individual blocks. The mode implementations extend that capability to streams of blocks.
type Block struct{}

  // BlockSize returns the cipher's block size.
  func (v Block) BlockSize() int

  // Encrypt encrypts the first block in src into dst. Dst and src must overlap entirely or not at all.
  func (v Block) Encrypt(dst, src []byte)

  // Decrypt decrypts the first block in src into dst. Dst and src must overlap entirely or not at all.
  func (v Block) Decrypt(dst, src []byte)

// A Stream represents a stream cipher.
type Stream struct{}

  // XORKeyStream XORs each byte in the given slice with a byte from the cipher's key stream. Dst and src must overlap entirely or not at all.
  func (v Stream) XORKeyStream(dst, src []byte)

// A BlockMode represents a block cipher running in a block-based mode (CBC, ECB etc).
type BlockMode struct{}

  // BlockSize returns the mode's block size.
  func (v BlockMode) BlockSize() int

  // CryptBlocks encrypts or decrypts a number of blocks. The length of src must be a multiple of the block size. Dst and src must overlap entirely or not at all.
  func (v BlockMode) CryptBlocks(dst, src []byte)

// AEAD is a cipher mode providing authenticated encryption with associated data. For a description of the methodology, see https://en.wikipedia.org/wiki/Authenticated_encryption.
type AEAD struct{}

  // NonceSize returns the size of the nonce that must be passed to Seal and Open.
  func (v AEAD) NonceSize() int

  // Overhead returns the maximum difference between the lengths of a plaintext and its ciphertext.
  func (v AEAD) Overhead() int

  // Seal encrypts and authenticates plaintext, authenticates the additional data and appends the result to dst, returning the updated slice. The nonce must be NonceSize() bytes long and unique for all time, for a given key.
  func (v AEAD) Seal(dst, nonce, plaintext, additionalData []byte) []byte

  // Open decrypts and authenticates ciphertext, authenticates the additional data and, if successful, appends the resulting plaintext to dst, returning the updated slice. The nonce must be NonceSize() bytes long and both it and the additional data must match the value passed to Seal.
  func (v AEAD) Open(dst, nonce, ciphertext, additionalData []byte) ([]byte, error)

// NewCTR returns a [Stream] which encrypts/decrypts using the given [Block] in counter mode. The length of iv must be the same as the [Block]'s block size.
func NewCTR(block Block, iv []byte) Stream

// NewGCM returns the given 128-bit, block cipher wrapped in Galois Counter Mode with the standard nonce length.
func NewGCM(cipher Block) (AEAD, error)

// NewGCMWithNonceSize returns the given 128-bit, block cipher wrapped in Galois Counter Mode, which accepts nonces of the given length. The length must not be zero.
func NewGCMWithNonceSize(cipher Block, size int) (AEAD, error)

// NewGCMWithTagSize returns the given 128-bit, block cipher wrapped in Galois Counter Mode, which generates tags with the given length.
func NewGCMWithTagSize(cipher Block, tagSize int) (AEAD, error)

// NewGCMWithRandomNonce returns the given cipher wrapped in Galois Counter Mode, with randomly-generated nonces. The cipher must have been created by [crypto/aes.NewCipher].
func NewGCMWithRandomNonce(cipher Block) (AEAD, error)

// StreamReader wraps a [Stream] into an [io.Reader]. It calls XORKeyStream to process each slice of data which passes through.
type StreamReader struct{}

  // S recorded by `StreamReader`. Access this field on the cipher package’s `StreamReader` value.
  S Stream

  // R recorded by `StreamReader`. Access this field on the cipher package’s `StreamReader` value.
  R io.Reader

  // Read for `StreamReader`. Check the returned error before using the result.
  func (v StreamReader) Read(dst []byte) (n int, err error)

// StreamWriter wraps a [Stream] into an io.Writer. It calls XORKeyStream to process each slice of data which passes through. If any [StreamWriter.Write] call returns short then the StreamWriter is out of sync and must be discarded. A StreamWriter has no internal buffering; [StreamWriter.Close] does not need to be called to flush write data.
type StreamWriter struct{}

  // S recorded by `StreamWriter`. Access this field on the cipher package’s `StreamWriter` value.
  S Stream

  // W recorded by `StreamWriter`. Access this field on the cipher package’s `StreamWriter` value.
  W io.Writer

  // unused
  Err error

  // Write for `StreamWriter`. Check the returned error before using the result.
  func (v StreamWriter) Write(src []byte) (n int, err error)

  // Close closes the underlying Writer and returns its Close return value, if the Writer is also an io.Closer. Otherwise it returns nil.
  func (v StreamWriter) Close() error

// NewOFB returns a [Stream] that encrypts or decrypts using the block cipher b in output feedback mode. The initialization vector iv's length must be equal to b's block size.
func NewOFB(b Block, iv []byte) Stream
