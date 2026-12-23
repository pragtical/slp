import javax.crypto.Cipher;

/**
 * This class provides the functionality of a cryptographic cipher for encryption and decryption.
 */
public class Cipher {

  /**
   * Constant used to initialize cipher to encryption mode.
   */
  public static final int ENCRYPT_MODE;

  /**
   * Constant used to initialize cipher to decryption mode.
   */
  public static final int DECRYPT_MODE;

  /**
   * Constant used to initialize cipher to key-wrapping mode.
   */
  public static final int WRAP_MODE;

  /**
   * Constant used to initialize cipher to key-unwrapping mode.
   */
  public static final int UNWRAP_MODE;

  /**
   * Constant used to indicate the to-be-unwrapped key is a "public key".
   */
  public static final int PUBLIC_KEY;

  /**
   * Constant used to indicate the to-be-unwrapped key is a "private key".
   */
  public static final int PRIVATE_KEY;

  /**
   * Constant used to indicate the to-be-unwrapped key is a "secret key".
   */
  public static final int SECRET_KEY;

  /**
   * Returns a `Cipher` object that implements the specified transformation.
   * @param transformation the name of the transformation, e.g., AES/CBC/PKCS5Padding. See the Cipher section in the Java Security Standard Algorithm Names Specification for information about standard transformation names.
   * @return a `Cipher` object that implements the requested transformation
   * @throws NoSuchAlgorithmException if `transformation` is `null`, empty or in an invalid format; or if a `CipherSpi` implementation is not found or is found but does not support the mode
   * @throws NoSuchPaddingException if a `CipherSpi` implementation is found but does not support the padding scheme
   */
  public static Cipher getInstance(String transformation);

  /**
   * Returns a `Cipher` object that implements the specified transformation.
   * @param transformation the name of the transformation, e.g., AES/CBC/PKCS5Padding. See the Cipher section in the Java Security Standard Algorithm Names Specification for information about standard transformation names.
   * @param provider the name of the provider
   * @return a `Cipher` object that implements the requested transformation
   * @throws IllegalArgumentException if the `provider` is `null` or empty
   * @throws NoSuchAlgorithmException if `transformation` is `null`, empty or in an invalid format; or if a `CipherSpi` implementation from the specified `provider` is not found or is found but does not support the mode
   * @throws NoSuchPaddingException if a `CipherSpi` implementation from the specified `provider` is found but does not support the padding scheme
   * @throws NoSuchProviderException if the specified `provider` is not registered in the security provider list
   */
  public static Cipher getInstance(String transformation, String provider);

  /**
   * Returns a `Cipher` object that implements the specified transformation.
   * @param transformation the name of the transformation, e.g., AES/CBC/PKCS5Padding. See the Cipher section in the Java Security Standard Algorithm Names Specification for information about standard transformation names.
   * @param provider the provider
   * @return a `Cipher` object that implements the requested transformation
   * @throws IllegalArgumentException if the `provider` is `null`
   * @throws NoSuchAlgorithmException if `transformation` is `null`, empty or in an invalid format; or if a `CipherSpi` implementation from the specified `provider` is not found or is found but does not support the mode
   * @throws NoSuchPaddingException if a `CipherSpi` implementation from the specified `provider` is found but does not support the padding scheme
   */
  public static Cipher getInstance(String transformation, Provider provider);

  /**
   * Returns the provider of this `Cipher` object.
   * @return the provider of this `Cipher` object
   */
  public Provider getProvider();

  /**
   * Returns the algorithm name of this `Cipher` object.
   * @return the algorithm name of this `Cipher` object
   */
  public String getAlgorithm();

  /**
   * Returns the block size (in bytes).
   * @return the block size (in bytes), or 0 if this cipher is not a block cipher
   */
  public int getBlockSize();

  /**
   * Returns the length in bytes that an output buffer would need to be in order to hold the result of the next `update` or `doFinal` operation, given the input length `inputLen` (in bytes).
   * @param inputLen the input length (in bytes)
   * @return the required output buffer size (in bytes)
   * @throws IllegalStateException if this `Cipher` object is in a wrong state (e.g., has not yet been initialized)
   */
  public int getOutputSize(int inputLen);

  /**
   * Returns the initialization vector (IV) in a new buffer.
   * @return the initialization vector in a new buffer, or `null` if this cipher does not use an IV, or if the IV has not yet been set.
   */
  public byte[] getIV();

  /**
   * Returns the parameters used with this `Cipher` object.
   * @return the parameters used with this cipher, or `null`
   */
  public AlgorithmParameters getParameters();

  /**
   * Returns the exemption mechanism object used with this `Cipher` object.
   * @return the exemption mechanism object used with this `Cipher` object, or `null` if this `Cipher` object does not use any exemption mechanism.
   */
  public ExemptionMechanism getExemptionMechanism();

  /**
   * Initializes this `Cipher` object with a key.
   * @param opmode the operation mode of this `Cipher` object (this is one of the following: `ENCRYPT_MODE`, `DECRYPT_MODE`, `WRAP_MODE` or `UNWRAP_MODE`)
   * @param key the key
   * @throws UnsupportedOperationException if `opmode` is `WRAP_MODE` or `UNWRAP_MODE` but the mode is not implemented by the underlying `CipherSpi`
   * @throws InvalidParameterException if `opmode` is not one of the recognized values
   */
  public void init(int opmode, Key key);

  /**
   * Initializes this `Cipher` object with a key and a source of randomness.
   * @param opmode the operation mode of this `Cipher` object (this is one of the following: `ENCRYPT_MODE`, `DECRYPT_MODE`, `WRAP_MODE` or `UNWRAP_MODE`)
   * @param key the encryption key
   * @param random the source of randomness
   * @throws UnsupportedOperationException if `opmode` is `WRAP_MODE` or `UNWRAP_MODE` but the mode is not implemented by the underlying `CipherSpi`
   * @throws InvalidParameterException if `opmode` is not one of the recognized values
   */
  public void init(int opmode, Key key, SecureRandom random);

  /**
   * Initializes this `Cipher` object with a key and a set of algorithm parameters.
   * @param opmode the operation mode of this `Cipher` object (this is one of the following: `ENCRYPT_MODE`, `DECRYPT_MODE`, `WRAP_MODE` or `UNWRAP_MODE`)
   * @param key the encryption key
   * @param params the algorithm parameters
   * @throws InvalidKeyException if the given key is inappropriate for initializing this cipher, or its keysize exceeds the maximum allowable keysize (as determined from the configured jurisdiction policy files)
   * @throws UnsupportedOperationException if `opmode` is `WRAP_MODE` or `UNWRAP_MODE` but the mode is not implemented by the underlying `CipherSpi`
   * @throws InvalidParameterException if `opmode` is not one of the recognized values
   */
  public void init(int opmode, Key key, AlgorithmParameterSpec params);

  /**
   * Initializes this `Cipher` object with a key, a set of algorithm parameters, and a source of randomness.
   * @param opmode the operation mode of this `Cipher` object (this is one of the following: `ENCRYPT_MODE`, `DECRYPT_MODE`, `WRAP_MODE` or `UNWRAP_MODE`)
   * @param key the encryption key
   * @param params the algorithm parameters
   * @param random the source of randomness
   * @throws InvalidKeyException if the given key is inappropriate for initializing this cipher, or its keysize exceeds the maximum allowable keysize (as determined from the configured jurisdiction policy files)
   * @throws UnsupportedOperationException if `opmode` is `WRAP_MODE` or `UNWRAP_MODE` but the mode is not implemented by the underlying `CipherSpi`
   * @throws InvalidParameterException if `opmode` is not one of the recognized values
   */
  public void init(int opmode, Key key, AlgorithmParameterSpec params, SecureRandom random);

  /**
   * Initializes this `Cipher` object with a key and a set of algorithm parameters.
   * @param opmode the operation mode of this `Cipher` object this is one of the following: `ENCRYPT_MODE`, `DECRYPT_MODE`, `WRAP_MODE` or `UNWRAP_MODE`)
   * @param key the encryption key
   * @param params the algorithm parameters
   * @throws InvalidKeyException if the given key is inappropriate for initializing this cipher, or its keysize exceeds the maximum allowable keysize (as determined from the configured jurisdiction policy files).
   * @throws UnsupportedOperationException if `opmode` is `WRAP_MODE` or `UNWRAP_MODE` but the mode is not implemented by the underlying `CipherSpi`
   * @throws InvalidParameterException if `opmode` is not one of the recognized values
   */
  public void init(int opmode, Key key, AlgorithmParameters params);

  /**
   * Initializes this `Cipher` object with a key, a set of algorithm parameters, and a source of randomness.
   * @param opmode the operation mode of this `Cipher` object (this is one of the following: `ENCRYPT_MODE`, `DECRYPT_MODE`, `WRAP_MODE` or `UNWRAP_MODE`)
   * @param key the encryption key
   * @param params the algorithm parameters
   * @param random the source of randomness
   * @throws InvalidKeyException if the given key is inappropriate for initializing this cipher, or its keysize exceeds the maximum allowable keysize (as determined from the configured jurisdiction policy files)
   * @throws UnsupportedOperationException if `opmode` is `WRAP_MODE` or `UNWRAP_MODE` but the mode is not implemented by the underlying `CipherSpi`
   * @throws InvalidParameterException if `opmode` is not one of the recognized values
   */
  public void init(int opmode, Key key, AlgorithmParameters params, SecureRandom random);

  /**
   * Initializes this `Cipher` object with the public key from the given certificate.
   * @param opmode the operation mode of this `Cipher` object (this is one of the following: `ENCRYPT_MODE`, `DECRYPT_MODE`, `WRAP_MODE` or `UNWRAP_MODE`)
   * @param certificate the certificate
   * @throws UnsupportedOperationException if `opmode` is `WRAP_MODE` or `UNWRAP_MODE` but the mode is not implemented by the underlying `CipherSpi`
   * @throws InvalidParameterException if `opmode` is not one of the recognized values
   */
  public void init(int opmode, Certificate certificate);

  /**
   * Initializes this `Cipher` object with the public key from the given certificate and a source of randomness.
   * @param opmode the operation mode of this `Cipher` object (this is one of the following: `ENCRYPT_MODE`, `DECRYPT_MODE`, `WRAP_MODE` or `UNWRAP_MODE`)
   * @param certificate the certificate
   * @param random the source of randomness
   * @throws UnsupportedOperationException if `opmode` is `WRAP_MODE` or `UNWRAP_MODE` but the mode is not implemented by the underlying `CipherSpi`
   * @throws InvalidParameterException if `opmode` is not one of the recognized values
   */
  public void init(int opmode, Certificate certificate, SecureRandom random);

  /**
   * Continues a multiple-part encryption or decryption operation (depending on how this `Cipher` object was initialized), processing another data part.
   * @param input the input buffer
   * @return the new buffer with the result, or `null` if this cipher is a block cipher and the input data is too short to result in a new block
   * @throws IllegalStateException if this `Cipher` object is in a wrong state (e.g., has not been initialized, or is not in `ENCRYPT_MODE` or `DECRYPT_MODE`)
   */
  public byte[] update(byte[] input);

  /**
   * Continues a multiple-part encryption or decryption operation (depending on how this `Cipher` object was initialized), processing another data part.
   * @param input the input buffer
   * @param inputOffset the offset in `input` where the input starts
   * @param inputLen the input length
   * @return the new buffer with the result, or `null` if this cipher is a block cipher and the input data is too short to result in a new block.
   * @throws IllegalStateException if this `Cipher` object is in a wrong state (e.g., has not been initialized, or is not in `ENCRYPT_MODE` or `DECRYPT_MODE`)
   */
  public byte[] update(byte[] input, int inputOffset, int inputLen);

  /**
   * Continues a multiple-part encryption or decryption operation (depending on how this `Cipher` object was initialized), processing another data part.
   * @param input the input buffer
   * @param inputOffset the offset in `input` where the input starts
   * @param inputLen the input length
   * @param output the buffer for the result
   * @return the number of bytes stored in `output`
   * @throws IllegalStateException if this `Cipher` object is in a wrong state (e.g., has not been initialized, or is not in `ENCRYPT_MODE` or `DECRYPT_MODE`)
   * @throws ShortBufferException if the given output buffer is too small to hold the result
   */
  public int update(byte[] input, int inputOffset, int inputLen, byte[] output);

  /**
   * Continues a multiple-part encryption or decryption operation (depending on how this `Cipher` object was initialized), processing another data part.
   * @param input the input buffer
   * @param inputOffset the offset in `input` where the input starts
   * @param inputLen the input length
   * @param output the buffer for the result
   * @param outputOffset the offset in `output` where the result is stored
   * @return the number of bytes stored in `output`
   * @throws IllegalStateException if this `Cipher` object is in a wrong state (e.g., has not been initialized, or is not in `ENCRYPT_MODE` or `DECRYPT_MODE`)
   * @throws ShortBufferException if the given output buffer is too small to hold the result
   */
  public int update(byte[] input, int inputOffset, int inputLen, byte[] output, int outputOffset);

  /**
   * Continues a multiple-part encryption or decryption operation (depending on how this `Cipher` object was initialized), processing another data part.
   * @param input the input ByteBuffer
   * @param output the output ByteByffer
   * @return the number of bytes stored in `output`
   * @throws IllegalStateException if this `Cipher` object is in a wrong state (e.g., has not been initialized, or is not in `ENCRYPT_MODE` or `DECRYPT_MODE`)
   * @throws IllegalArgumentException if input and output are the same object
   * @throws ReadOnlyBufferException if the output buffer is read-only
   * @throws ShortBufferException if there is insufficient space in the output buffer
   */
  public int update(ByteBuffer input, ByteBuffer output);

  /**
   * Finishes a multiple-part encryption or decryption operation, depending on how this `Cipher` object was initialized.
   * @return the new buffer with the result
   * @throws IllegalStateException if this `Cipher` object is in an incorrect mode or cannot be reset.
   * @throws BadPaddingException if this `Cipher` object is in decryption mode, and (un)padding has been requested, but the decrypted data is not bounded by the appropriate padding bytes
   * @throws AEADBadTagException if this `Cipher` object is decrypting in an AEAD mode (such as GCM/CCM), and the received authentication tag does not match the calculated value
   */
  public byte[] doFinal();

  /**
   * Finishes a multiple-part encryption or decryption operation, depending on how this `Cipher` object was initialized.
   * @param output the buffer for the result
   * @param outputOffset the offset in `output` where the result is stored
   * @return the number of bytes stored in `output`
   * @throws IllegalStateException if this `Cipher` object is in a wrong state (e.g., has not been initialized, or is not in `ENCRYPT_MODE` or `DECRYPT_MODE`)
   * @throws ShortBufferException if the given output buffer is too small to hold the result
   * @throws BadPaddingException if this `Cipher` object is in decryption mode, and (un)padding has been requested, but the decrypted data is not bounded by the appropriate padding bytes
   * @throws AEADBadTagException if this `Cipher` object is decrypting in an AEAD mode (such as GCM/CCM), and the received authentication tag does not match the calculated value
   */
  public int doFinal(byte[] output, int outputOffset);

  /**
   * Encrypts or decrypts data in a single-part operation, or finishes a multiple-part operation.
   * @param input the input buffer
   * @return the new buffer with the result
   * @throws IllegalStateException if this `Cipher` object is in an incorrect mode or cannot be reset.
   * @throws BadPaddingException if this `Cipher` object is in decryption mode, and (un)padding has been requested, but the decrypted data is not bounded by the appropriate padding bytes
   * @throws AEADBadTagException if this `Cipher` object is decrypting in an AEAD mode (such as GCM/CCM), and the received authentication tag does not match the calculated value
   */
  public byte[] doFinal(byte[] input);

  /**
   * Encrypts or decrypts data in a single-part operation, or finishes a multiple-part operation.
   * @param input the input buffer
   * @param inputOffset the offset in `input` where the input starts
   * @param inputLen the input length
   * @return the new buffer with the result
   * @throws IllegalStateException if this `Cipher` object is in an incorrect mode or cannot be reset.
   * @throws BadPaddingException if this `Cipher` object is in decryption mode, and (un)padding has been requested, but the decrypted data is not bounded by the appropriate padding bytes
   * @throws AEADBadTagException if this `Cipher` object is decrypting in an AEAD mode (such as GCM/CCM), and the received authentication tag does not match the calculated value
   */
  public byte[] doFinal(byte[] input, int inputOffset, int inputLen);

  /**
   * Encrypts or decrypts data in a single-part operation, or finishes a multiple-part operation.
   * @param input the input buffer
   * @param inputOffset the offset in `input` where the input starts
   * @param inputLen the input length
   * @param output the buffer for the result
   * @return the number of bytes stored in `output`
   * @throws IllegalStateException if this `Cipher` object is in an incorrect mode or cannot be reset.
   * @throws ShortBufferException if the given output buffer is too small to hold the result
   * @throws BadPaddingException if this `Cipher` object is in decryption mode, and (un)padding has been requested, but the decrypted data is not bounded by the appropriate padding bytes
   * @throws AEADBadTagException if this `Cipher` object is decrypting in an AEAD mode (such as GCM/CCM), and the received authentication tag does not match the calculated value
   */
  public int doFinal(byte[] input, int inputOffset, int inputLen, byte[] output);

  /**
   * Encrypts or decrypts data in a single-part operation, or finishes a multiple-part operation.
   * @param input the input buffer
   * @param inputOffset the offset in `input` where the input starts
   * @param inputLen the input length
   * @param output the buffer for the result
   * @param outputOffset the offset in `output` where the result is stored
   * @return the number of bytes stored in `output`
   * @throws IllegalStateException if this `Cipher` object is in an incorrect mode or cannot be reset.
   * @throws ShortBufferException if the given output buffer is too small to hold the result
   * @throws BadPaddingException if this `Cipher` object is in decryption mode, and (un)padding has been requested, but the decrypted data is not bounded by the appropriate padding bytes
   * @throws AEADBadTagException if this `Cipher` object is decrypting in an AEAD mode (such as GCM/CCM), and the received authentication tag does not match the calculated value
   */
  public int doFinal(byte[] input, int inputOffset, int inputLen, byte[] output, int outputOffset);

  /**
   * Encrypts or decrypts data in a single-part operation, or finishes a multiple-part operation.
   * @param input the input ByteBuffer
   * @param output the output ByteBuffer
   * @return the number of bytes stored in `output`
   * @throws IllegalStateException if this `Cipher` object is in an incorrect mode or cannot be reset.
   * @throws IllegalArgumentException if input and output are the same object
   * @throws ReadOnlyBufferException if the output buffer is read-only
   * @throws ShortBufferException if there is insufficient space in the output buffer
   * @throws BadPaddingException if this `Cipher` object is in decryption mode, and (un)padding has been requested, but the decrypted data is not bounded by the appropriate padding bytes
   * @throws AEADBadTagException if this `Cipher` object is decrypting in an AEAD mode (such as GCM/CCM), and the received authentication tag does not match the calculated value
   */
  public int doFinal(ByteBuffer input, ByteBuffer output);

  /**
   * Wrap a key.
   * @param key the key to be wrapped
   * @return the wrapped key
   * @throws IllegalStateException if this `Cipher` object is in a wrong state (e.g., has not been initialized, or is not in `WRAP_MODE`)
   * @throws IllegalBlockSizeException if this cipher is a block cipher, no padding has been requested, and the length of the encoding of the key to be wrapped is not a multiple of the block size
   * @throws InvalidKeyException if it is impossible or unsafe to wrap the key with this cipher (e.g., a hardware protected key is being passed to a software-only cipher)
   * @throws UnsupportedOperationException if the corresponding method in the `CipherSpi` is not supported
   */
  public byte[] wrap(Key key);

  /**
   * Unwrap a previously wrapped key.
   * @param wrappedKey the key to be unwrapped
   * @param wrappedKeyAlgorithm the algorithm associated with the wrapped key
   * @param wrappedKeyType the type of the wrapped key. This must be one of `SECRET_KEY`, `PRIVATE_KEY`, or `PUBLIC_KEY`
   * @return the unwrapped key
   * @throws IllegalStateException if this `Cipher` object is in a wrong state (e.g., has not been initialized, or is not in `UNWRAP_MODE`)
   * @throws NoSuchAlgorithmException if no installed providers can create keys of type `wrappedKeyType` for the `wrappedKeyAlgorithm`
   * @throws InvalidKeyException if `wrappedKey` does not represent a wrapped key of type `wrappedKeyType` for the `wrappedKeyAlgorithm`
   * @throws UnsupportedOperationException if the corresponding method in the `CipherSpi` is not supported
   */
  public Key unwrap(byte[] wrappedKey, String wrappedKeyAlgorithm, int wrappedKeyType);

  /**
   * Returns the maximum key length for the specified transformation according to the installed JCE jurisdiction policy files.
   * @param transformation the cipher transformation
   * @return the maximum key length in bits or `Integer.MAX_VALUE`
   * @throws NullPointerException if `transformation` is `null`
   * @throws NoSuchAlgorithmException if `transformation` is not a valid transformation, i.e. in the form of "algorithm" or "algorithm/mode/padding"
   */
  public static int getMaxAllowedKeyLength(String transformation);

  /**
   * Returns an `AlgorithmParameterSpec` object which contains the maximum `Cipher` parameter value according to the jurisdiction policy file.
   * @param transformation the cipher transformation
   * @return an `AlgorithmParameterSpec` object which holds the maximum value or `null`
   * @throws NullPointerException if `transformation` is `null`
   * @throws NoSuchAlgorithmException if `transformation` is not a valid transformation, i.e. in the form of "algorithm" or "algorithm/mode/padding"
   */
  public static AlgorithmParameterSpec getMaxAllowedParameterSpec(String transformation);

  /**
   * Continues a multi-part update of the Additional Authentication Data (AAD).
   * @param src the buffer containing the Additional Authentication Data
   * @throws IllegalArgumentException if the `src` byte array is `null`
   * @throws UnsupportedOperationException if the corresponding method in the `CipherSpi` has not been overridden by an implementation
   */
  public void updateAAD(byte[] src);

  /**
   * Continues a multi-part update of the Additional Authentication Data (AAD), using a subset of the provided buffer.
   * @param src the buffer containing the AAD
   * @param offset the offset in `src` where the AAD input starts
   * @param len the number of AAD bytes
   * @throws IllegalArgumentException if the `src` byte array is `null`, or the `offset` or `length` is less than 0, or the sum of the `offset` and `len` is greater than the length of the `src` byte array
   * @throws UnsupportedOperationException if the corresponding method in the `CipherSpi` has not been overridden by an implementation
   */
  public void updateAAD(byte[] src, int offset, int len);

  /**
   * Continues a multi-part update of the Additional Authentication Data (AAD).
   * @param src the buffer containing the AAD
   * @throws IllegalArgumentException if the `src ByteBuffer` is `null`
   * @throws UnsupportedOperationException if the corresponding method in the `CipherSpi` has not been overridden by an implementation
   */
  public void updateAAD(ByteBuffer src);

  /**
   * Returns a `String` representation of this `Cipher` object.
   * @return a String describing this `Cipher` object
   */
  public String toString();
}
