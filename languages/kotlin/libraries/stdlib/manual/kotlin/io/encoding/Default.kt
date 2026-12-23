package kotlin.io.encoding

/** The encoding specified by RFC 2045 section 6.8, Base64 Content-Transfer-Encoding. */
val Base64.Default.Mime: Base64

/** The encoding specified by RFC 1421 section 4.3.2.4, Base64 Content-Transfer-Encoding. */
val Base64.Default.Pem: Base64

/** The "base64url" encoding specified by RFC 4648 section 5, Base 64 Encoding with URL and Filename Safe Alphabet. */
val Base64.Default.UrlSafe: Base64
