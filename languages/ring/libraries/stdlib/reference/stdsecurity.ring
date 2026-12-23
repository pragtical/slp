load "stdsecurity.ring"

# Create an instance with `new security` after loading `stdsecurity.ring`.
class security

  # Return the `md5` digest of the input string using the OpenSSL binding.
  func md5 cString

  # Return the `sha1` digest of the input string using the OpenSSL binding.
  func sha1 cString

  # Return the `sha256` digest of the input string using the OpenSSL binding.
  func sha256 cString

  # Return the `sha512` digest of the input string using the OpenSSL binding.
  func sha512 cString

  # Return the `sha384` digest of the input string using the OpenSSL binding.
  func sha384 cString

  # Return the `sha224` digest of the input string using the OpenSSL binding.
  func sha224 cString

  # Encrypt the supplied string using the Ring OpenSSL binding and the supplied key and initialization vector.
  func encrypt cString,cKey,cIV

  # Encrypt a string using a named cipher available in the host's OpenSSL binding.
  func encrypt_ex cString,cKey,cIV,cCipher

  # Decode the encrypted bytes using the same key and initialization vector as the writer.
  func decrypt cString,cKey,cIV

  # Decode bytes using the cipher, key and initialization vector selected by the writer.
  func decrypt_ex cString,cKey,cIV,cCipher

  # List the cipher names available in the installed OpenSSL binding.
  func supportedciphers

  # Request the specified number of random bytes from the OpenSSL binding.
  func randbytes nSize
