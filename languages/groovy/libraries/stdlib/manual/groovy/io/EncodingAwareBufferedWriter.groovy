import groovy.io.EncodingAwareBufferedWriter;

/** Use `groovy.io.EncodingAwareBufferedWriter` to access these members. */
class EncodingAwareBufferedWriter {

  /** The encoding as returned by the underlying OutputStreamWriter. Can be the historical name. */
  String getEncoding();

  /** The encoding as returned by the underlying OutputStreamWriter. Will be the preferred name. */
  String getNormalizedEncoding();

}
