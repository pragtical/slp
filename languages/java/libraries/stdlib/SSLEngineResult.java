import javax.net.ssl.SSLEngineResult;

/**
 * An encapsulation of the result state produced by `SSLEngine` I/O calls.
 */
public class SSLEngineResult {

  /**
   * Initializes a new instance of this class.
   * @param status the return value of the operation.
   * @param handshakeStatus the current handshaking status.
   * @param bytesConsumed the number of bytes consumed from the source ByteBuffer
   * @param bytesProduced the number of bytes placed into the destination ByteBuffer
   * @throws IllegalArgumentException if the `status` or `handshakeStatus` arguments are null, or if `bytesConsumed` or `bytesProduced` is negative.
   */
  public SSLEngineResult(Status status, HandshakeStatus handshakeStatus, int bytesConsumed, int bytesProduced);

  /**
   * Initializes a new instance of this class.
   * @param status the return value of the operation.
   * @param handshakeStatus the current handshaking status.
   * @param bytesConsumed the number of bytes consumed from the source ByteBuffer
   * @param bytesProduced the number of bytes placed into the destination ByteBuffer
   * @param sequenceNumber the sequence number (unsigned long) of the produced or consumed SSL/TLS/DTLS record, or `-1L` if no record produced or consumed
   * @throws IllegalArgumentException if the `status` or `handshakeStatus` arguments are null, or if `bytesConsumed` or `bytesProduced` is negative
   */
  public SSLEngineResult(Status status, HandshakeStatus handshakeStatus, int bytesConsumed, int bytesProduced, long sequenceNumber);

  /**
   * Gets the return value of this `SSLEngine` operation.
   * @return the return value
   */
  public Status getStatus();

  /**
   * Gets the handshake status of this `SSLEngine` operation.
   * @return the handshake status
   */
  public HandshakeStatus getHandshakeStatus();

  /**
   * Returns the number of bytes consumed from the input buffer.
   * @return the number of bytes consumed.
   */
  public int bytesConsumed();

  /**
   * Returns the number of bytes written to the output buffer.
   * @return the number of bytes produced
   */
  public int bytesProduced();

  /**
   * Returns the sequence number of the produced or consumed SSL/TLS/DTLS record (optional operation).
   * @return the sequence number of the produced or consumed SSL/TLS/DTLS record; or `-1L` if no record is produced or consumed, or this operation is not supported by the underlying provider
   */
  public long sequenceNumber();

  /**
   * Returns a String representation of this object.
   */
  public String toString();
}
