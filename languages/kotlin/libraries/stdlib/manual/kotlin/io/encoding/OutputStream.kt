package kotlin.io.encoding

/** Returns an output stream that encodes bytes using the specified base64 encoding and writes the result to this output stream. Please refer to Base64 documentation for more details on the encoding itself.
 * @see kotlin.io.encoding.encodingWith */
fun OutputStream.encodingWith(base64: Base64): OutputStream
