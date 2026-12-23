package kotlin.io.encoding

/** Returns an input stream that decodes symbols from this input stream using the specified base64 encoding. Please refer to Base64 documentation for more details on the encoding itself.
 * @see kotlin.io.encoding.decodingWith */
fun InputStream.decodingWith(base64: Base64): InputStream
