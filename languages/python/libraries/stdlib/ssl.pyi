"""
This module provides some more Pythonic support for SSL.
"""

socket_error: OSError
"""
Declared as `socket_error = OSError`.
"""

class SSLError(OSError):
  """
  An error occurred in the SSL implementation.
  """

  library: str
  """
  A string mnemonic designating the OpenSSL submodule in which the error occurred, such as `SSL`, `PEM` or `X509`.  The range of possible values depends on the OpenSSL version.
  """

  reason: str
  """
  A string mnemonic designating the reason this error occurred, for example `CERTIFICATE_VERIFY_FAILED`.  The range of possible values depends on the OpenSSL version.
  """

class SSLZeroReturnError(SSLError):
  """
  SSL/TLS session closed cleanly.
  """

class SSLWantReadError(SSLError):
  """
  Non-blocking SSL socket needs to read more data before the requested operation can be completed.
  """

class SSLWantWriteError(SSLError):
  """
  Non-blocking SSL socket needs to write more data before the requested operation can be completed.
  """

class SSLSyscallError(SSLError):
  """
  System error when attempting SSL operation.
  """

class SSLEOFError(SSLError):
  """
  SSL/TLS connection terminated abruptly.
  """

class SSLCertVerificationError(SSLError, ValueError):
  """
  A certificate could not be verified.
  """

  verify_code: int
  """
  A numeric error number that denotes the verification error.
  """

  verify_message: str
  """
  A human readable string of the verification error.
  """

CertificateError: SSLCertVerificationError
"""
Declared as `CertificateError = SSLCertVerificationError`.
"""

class DefaultVerifyPaths(NamedTuple):
  """
  Extends `NamedTuple` for default verify paths. Returned by `ssl.get_default_verify_paths()`.
  """

  cafile: str
  """
  Read `value.cafile` on a `DefaultVerifyPaths` instance. The annotated type is `str`.
  """

  capath: str
  """
  Read `value.capath` on a `DefaultVerifyPaths` instance. The annotated type is `str`.
  """

  openssl_cafile_env: str
  """
  Read `value.openssl_cafile_env` on a `DefaultVerifyPaths` instance. The annotated type is `str`.
  """

  openssl_cafile: str
  """
  Read `value.openssl_cafile` on a `DefaultVerifyPaths` instance. The annotated type is `str`.
  """

  openssl_capath_env: str
  """
  Read `value.openssl_capath_env` on a `DefaultVerifyPaths` instance. The annotated type is `str`.
  """

  openssl_capath: str
  """
  Read `value.openssl_capath` on a `DefaultVerifyPaths` instance. The annotated type is `str`.
  """

def get_default_verify_paths() -> DefaultVerifyPaths:
  """
  Return paths to default cafile and capath.
  """
  ...

class VerifyMode:
  """
  An enumeration.
  """

  CERT_NONE: int
  """
  Declared as `CERT_NONE = 0`. Use the symbolic name because values can differ between platforms or releases.
  """

  CERT_OPTIONAL: int
  """
  Declared as `CERT_OPTIONAL = 1`. Use the symbolic name because values can differ between platforms or releases.
  """

  CERT_REQUIRED: int
  """
  Declared as `CERT_REQUIRED = 2`. Use the symbolic name because values can differ between platforms or releases.
  """

CERT_NONE: VerifyMode.CERT_NONE
"""
Declared as `CERT_NONE = VerifyMode.CERT_NONE`. Use the symbolic name because values can differ between platforms or releases.
"""

CERT_OPTIONAL: VerifyMode.CERT_OPTIONAL
"""
Declared as `CERT_OPTIONAL = VerifyMode.CERT_OPTIONAL`. Use the symbolic name because values can differ between platforms or releases.
"""

CERT_REQUIRED: VerifyMode.CERT_REQUIRED
"""
Declared as `CERT_REQUIRED = VerifyMode.CERT_REQUIRED`. Use the symbolic name because values can differ between platforms or releases.
"""

class VerifyFlags:
  """
  An enumeration.
  """

  VERIFY_DEFAULT: Any
  """
  Declared as `VERIFY_DEFAULT = 0x00`. Use the symbolic name because values can differ between platforms or releases.
  """

  VERIFY_CRL_CHECK_LEAF: Any
  """
  Declared as `VERIFY_CRL_CHECK_LEAF = 0x04`. Use the symbolic name because values can differ between platforms or releases.
  """

  VERIFY_CRL_CHECK_CHAIN: Any
  """
  Declared as `VERIFY_CRL_CHECK_CHAIN = 0x0C`. Use the symbolic name because values can differ between platforms or releases.
  """

  VERIFY_X509_STRICT: Any
  """
  Declared as `VERIFY_X509_STRICT = 0x20`. Use the symbolic name because values can differ between platforms or releases.
  """

  VERIFY_X509_TRUSTED_FIRST: Any
  """
  Declared as `VERIFY_X509_TRUSTED_FIRST = 0x8000`. Use the symbolic name because values can differ between platforms or releases.
  """

  VERIFY_ALLOW_PROXY_CERTS: Any
  """
  Declared as `VERIFY_ALLOW_PROXY_CERTS = 0x40`. Use the symbolic name because values can differ between platforms or releases.
  """

  VERIFY_X509_PARTIAL_CHAIN: Any
  """
  Declared as `VERIFY_X509_PARTIAL_CHAIN = 0x80000`. Use the symbolic name because values can differ between platforms or releases.
  """

VERIFY_DEFAULT: VerifyFlags.VERIFY_DEFAULT
"""
Declared as `VERIFY_DEFAULT = VerifyFlags.VERIFY_DEFAULT`. Use the symbolic name because values can differ between platforms or releases.
"""

VERIFY_CRL_CHECK_LEAF: VerifyFlags.VERIFY_CRL_CHECK_LEAF
"""
Declared as `VERIFY_CRL_CHECK_LEAF = VerifyFlags.VERIFY_CRL_CHECK_LEAF`. Use the symbolic name because values can differ between platforms or releases.
"""

VERIFY_CRL_CHECK_CHAIN: VerifyFlags.VERIFY_CRL_CHECK_CHAIN
"""
Declared as `VERIFY_CRL_CHECK_CHAIN = VerifyFlags.VERIFY_CRL_CHECK_CHAIN`. Use the symbolic name because values can differ between platforms or releases.
"""

VERIFY_X509_STRICT: VerifyFlags.VERIFY_X509_STRICT
"""
Declared as `VERIFY_X509_STRICT = VerifyFlags.VERIFY_X509_STRICT`. Use the symbolic name because values can differ between platforms or releases.
"""

VERIFY_X509_TRUSTED_FIRST: VerifyFlags.VERIFY_X509_TRUSTED_FIRST
"""
Declared as `VERIFY_X509_TRUSTED_FIRST = VerifyFlags.VERIFY_X509_TRUSTED_FIRST`. Use the symbolic name because values can differ between platforms or releases.
"""

VERIFY_ALLOW_PROXY_CERTS: VerifyFlags.VERIFY_ALLOW_PROXY_CERTS
"""
Declared as `VERIFY_ALLOW_PROXY_CERTS = VerifyFlags.VERIFY_ALLOW_PROXY_CERTS`. Use the symbolic name because values can differ between platforms or releases.
"""

VERIFY_X509_PARTIAL_CHAIN: VerifyFlags.VERIFY_X509_PARTIAL_CHAIN
"""
Declared as `VERIFY_X509_PARTIAL_CHAIN = VerifyFlags.VERIFY_X509_PARTIAL_CHAIN`. Use the symbolic name because values can differ between platforms or releases.
"""

PROTOCOL_SSLv23: _SSLMethod.PROTOCOL_SSLv23
"""
Declared as `PROTOCOL_SSLv23 = _SSLMethod.PROTOCOL_SSLv23`.
"""

PROTOCOL_SSLv2: _SSLMethod.PROTOCOL_SSLv2
"""
Declared as `PROTOCOL_SSLv2 = _SSLMethod.PROTOCOL_SSLv2`.
"""

PROTOCOL_SSLv3: _SSLMethod.PROTOCOL_SSLv3
"""
Declared as `PROTOCOL_SSLv3 = _SSLMethod.PROTOCOL_SSLv3`.
"""

PROTOCOL_TLSv1: _SSLMethod.PROTOCOL_TLSv1
"""
Declared as `PROTOCOL_TLSv1 = _SSLMethod.PROTOCOL_TLSv1`.
"""

PROTOCOL_TLSv1_1: _SSLMethod.PROTOCOL_TLSv1_1
"""
Declared as `PROTOCOL_TLSv1_1 = _SSLMethod.PROTOCOL_TLSv1_1`.
"""

PROTOCOL_TLSv1_2: _SSLMethod.PROTOCOL_TLSv1_2
"""
Declared as `PROTOCOL_TLSv1_2 = _SSLMethod.PROTOCOL_TLSv1_2`.
"""

PROTOCOL_TLS: _SSLMethod.PROTOCOL_TLS
"""
Declared as `PROTOCOL_TLS = _SSLMethod.PROTOCOL_TLS`. Use the symbolic name because values can differ between platforms or releases.
"""

PROTOCOL_TLS_CLIENT: _SSLMethod.PROTOCOL_TLS_CLIENT
"""
Declared as `PROTOCOL_TLS_CLIENT = _SSLMethod.PROTOCOL_TLS_CLIENT`. Use the symbolic name because values can differ between platforms or releases.
"""

PROTOCOL_TLS_SERVER: _SSLMethod.PROTOCOL_TLS_SERVER
"""
Declared as `PROTOCOL_TLS_SERVER = _SSLMethod.PROTOCOL_TLS_SERVER`. Use the symbolic name because values can differ between platforms or releases.
"""

class Options:
  """
  An enumeration.
  """

  OP_ALL: int
  """
  Read `value.OP_ALL` on a `Options` instance. The annotated type is `int`.
  """

  OP_NO_SSLv2: int
  """
  Declared as `OP_NO_SSLv2 = 0`.
  """

  OP_NO_SSLv3: int
  """
  Declared as `OP_NO_SSLv3 = 33554432`.
  """

  OP_NO_TLSv1: int
  """
  Declared as `OP_NO_TLSv1 = 67108864`.
  """

  OP_NO_TLSv1_1: int
  """
  Declared as `OP_NO_TLSv1_1 = 268435456`.
  """

  OP_NO_TLSv1_2: int
  """
  Declared as `OP_NO_TLSv1_2 = 134217728`.
  """

  OP_NO_TLSv1_3: int
  """
  Declared as `OP_NO_TLSv1_3 = 536870912`.
  """

  OP_CIPHER_SERVER_PREFERENCE: int
  """
  Declared as `OP_CIPHER_SERVER_PREFERENCE = 4194304`. Use the symbolic name because values can differ between platforms or releases.
  """

  OP_SINGLE_DH_USE: int
  """
  Declared as `OP_SINGLE_DH_USE = 0`. Use the symbolic name because values can differ between platforms or releases.
  """

  OP_SINGLE_ECDH_USE: int
  """
  Declared as `OP_SINGLE_ECDH_USE = 0`. Use the symbolic name because values can differ between platforms or releases.
  """

  OP_NO_COMPRESSION: int
  """
  Declared as `OP_NO_COMPRESSION = 131072`. Use the symbolic name because values can differ between platforms or releases.
  """

  OP_NO_TICKET: int
  """
  Declared as `OP_NO_TICKET = 16384`. Use the symbolic name because values can differ between platforms or releases.
  """

  OP_NO_RENEGOTIATION: int
  """
  Declared as `OP_NO_RENEGOTIATION = 1073741824`. Use the symbolic name because values can differ between platforms or releases.
  """

  OP_ENABLE_MIDDLEBOX_COMPAT: int
  """
  Declared as `OP_ENABLE_MIDDLEBOX_COMPAT = 1048576`. Use the symbolic name because values can differ between platforms or releases.
  """

  OP_LEGACY_SERVER_CONNECT: int
  """
  Declared as `OP_LEGACY_SERVER_CONNECT = 4`. Use the symbolic name because values can differ between platforms or releases.
  """

  OP_ENABLE_KTLS: int
  """
  Declared as `OP_ENABLE_KTLS = 8`. Use the symbolic name because values can differ between platforms or releases.
  """

  OP_IGNORE_UNEXPECTED_EOF: int
  """
  Declared as `OP_IGNORE_UNEXPECTED_EOF = 128`. Use the symbolic name because values can differ between platforms or releases.
  """

OP_ALL: Options.OP_ALL
"""
Declared as `OP_ALL = Options.OP_ALL`. Use the symbolic name because values can differ between platforms or releases.
"""

OP_NO_SSLv2: Options.OP_NO_SSLv2
"""
Declared as `OP_NO_SSLv2 = Options.OP_NO_SSLv2`.
"""

OP_NO_SSLv3: Options.OP_NO_SSLv3
"""
Declared as `OP_NO_SSLv3 = Options.OP_NO_SSLv3`.
"""

OP_NO_TLSv1: Options.OP_NO_TLSv1
"""
Declared as `OP_NO_TLSv1 = Options.OP_NO_TLSv1`.
"""

OP_NO_TLSv1_1: Options.OP_NO_TLSv1_1
"""
Declared as `OP_NO_TLSv1_1 = Options.OP_NO_TLSv1_1`.
"""

OP_NO_TLSv1_2: Options.OP_NO_TLSv1_2
"""
Declared as `OP_NO_TLSv1_2 = Options.OP_NO_TLSv1_2`.
"""

OP_NO_TLSv1_3: Options.OP_NO_TLSv1_3
"""
Declared as `OP_NO_TLSv1_3 = Options.OP_NO_TLSv1_3`.
"""

OP_CIPHER_SERVER_PREFERENCE: Options.OP_CIPHER_SERVER_PREFERENCE
"""
Declared as `OP_CIPHER_SERVER_PREFERENCE = Options.OP_CIPHER_SERVER_PREFERENCE`. Use the symbolic name because values can differ between platforms or releases.
"""

OP_SINGLE_DH_USE: Options.OP_SINGLE_DH_USE
"""
Declared as `OP_SINGLE_DH_USE = Options.OP_SINGLE_DH_USE`. Use the symbolic name because values can differ between platforms or releases.
"""

OP_SINGLE_ECDH_USE: Options.OP_SINGLE_ECDH_USE
"""
Declared as `OP_SINGLE_ECDH_USE = Options.OP_SINGLE_ECDH_USE`. Use the symbolic name because values can differ between platforms or releases.
"""

OP_NO_COMPRESSION: Options.OP_NO_COMPRESSION
"""
Declared as `OP_NO_COMPRESSION = Options.OP_NO_COMPRESSION`. Use the symbolic name because values can differ between platforms or releases.
"""

OP_NO_TICKET: Options.OP_NO_TICKET
"""
Declared as `OP_NO_TICKET = Options.OP_NO_TICKET`. Use the symbolic name because values can differ between platforms or releases.
"""

OP_NO_RENEGOTIATION: Options.OP_NO_RENEGOTIATION
"""
Declared as `OP_NO_RENEGOTIATION = Options.OP_NO_RENEGOTIATION`. Use the symbolic name because values can differ between platforms or releases.
"""

OP_ENABLE_MIDDLEBOX_COMPAT: Options.OP_ENABLE_MIDDLEBOX_COMPAT
"""
Declared as `OP_ENABLE_MIDDLEBOX_COMPAT = Options.OP_ENABLE_MIDDLEBOX_COMPAT`. Use the symbolic name because values can differ between platforms or releases.
"""

OP_LEGACY_SERVER_CONNECT: Options.OP_LEGACY_SERVER_CONNECT
"""
Declared as `OP_LEGACY_SERVER_CONNECT = Options.OP_LEGACY_SERVER_CONNECT`. Use the symbolic name because values can differ between platforms or releases.
"""

OP_ENABLE_KTLS: Options.OP_ENABLE_KTLS
"""
Declared as `OP_ENABLE_KTLS = Options.OP_ENABLE_KTLS`. Use the symbolic name because values can differ between platforms or releases.
"""

OP_IGNORE_UNEXPECTED_EOF: Options.OP_IGNORE_UNEXPECTED_EOF
"""
Declared as `OP_IGNORE_UNEXPECTED_EOF = Options.OP_IGNORE_UNEXPECTED_EOF`. Use the symbolic name because values can differ between platforms or releases.
"""

HAS_NEVER_CHECK_COMMON_NAME: bool
"""
Whether the OpenSSL library has built-in support not checking subject common name and `SSLContext.hostname_checks_common_name` is writeable.
"""

CHANNEL_BINDING_TYPES: list[str]
"""
List of supported TLS channel binding types.  Strings in this list can be used as arguments to `SSLSocket.get_channel_binding`.
"""

class AlertDescription:
  """
  An enumeration.
  """

  ALERT_DESCRIPTION_ACCESS_DENIED: int
  """
  Declared as `ALERT_DESCRIPTION_ACCESS_DENIED = 49`. Use the symbolic name because values can differ between platforms or releases.
  """

  ALERT_DESCRIPTION_BAD_CERTIFICATE: int
  """
  Declared as `ALERT_DESCRIPTION_BAD_CERTIFICATE = 42`. Use the symbolic name because values can differ between platforms or releases.
  """

  ALERT_DESCRIPTION_BAD_CERTIFICATE_HASH_VALUE: int
  """
  Declared as `ALERT_DESCRIPTION_BAD_CERTIFICATE_HASH_VALUE = 114`. Use the symbolic name because values can differ between platforms or releases.
  """

  ALERT_DESCRIPTION_BAD_CERTIFICATE_STATUS_RESPONSE: int
  """
  Declared as `ALERT_DESCRIPTION_BAD_CERTIFICATE_STATUS_RESPONSE = 113`. Use the symbolic name because values can differ between platforms or releases.
  """

  ALERT_DESCRIPTION_BAD_RECORD_MAC: int
  """
  Declared as `ALERT_DESCRIPTION_BAD_RECORD_MAC = 20`. Use the symbolic name because values can differ between platforms or releases.
  """

  ALERT_DESCRIPTION_CERTIFICATE_EXPIRED: int
  """
  Declared as `ALERT_DESCRIPTION_CERTIFICATE_EXPIRED = 45`. Use the symbolic name because values can differ between platforms or releases.
  """

  ALERT_DESCRIPTION_CERTIFICATE_REVOKED: int
  """
  Declared as `ALERT_DESCRIPTION_CERTIFICATE_REVOKED = 44`. Use the symbolic name because values can differ between platforms or releases.
  """

  ALERT_DESCRIPTION_CERTIFICATE_UNKNOWN: int
  """
  Declared as `ALERT_DESCRIPTION_CERTIFICATE_UNKNOWN = 46`. Use the symbolic name because values can differ between platforms or releases.
  """

  ALERT_DESCRIPTION_CERTIFICATE_UNOBTAINABLE: int
  """
  Declared as `ALERT_DESCRIPTION_CERTIFICATE_UNOBTAINABLE = 111`. Use the symbolic name because values can differ between platforms or releases.
  """

  ALERT_DESCRIPTION_CLOSE_NOTIFY: int
  """
  Declared as `ALERT_DESCRIPTION_CLOSE_NOTIFY = 0`. Use the symbolic name because values can differ between platforms or releases.
  """

  ALERT_DESCRIPTION_DECODE_ERROR: int
  """
  Declared as `ALERT_DESCRIPTION_DECODE_ERROR = 50`. Use the symbolic name because values can differ between platforms or releases.
  """

  ALERT_DESCRIPTION_DECOMPRESSION_FAILURE: int
  """
  Declared as `ALERT_DESCRIPTION_DECOMPRESSION_FAILURE = 30`. Use the symbolic name because values can differ between platforms or releases.
  """

  ALERT_DESCRIPTION_DECRYPT_ERROR: int
  """
  Declared as `ALERT_DESCRIPTION_DECRYPT_ERROR = 51`. Use the symbolic name because values can differ between platforms or releases.
  """

  ALERT_DESCRIPTION_HANDSHAKE_FAILURE: int
  """
  Declared as `ALERT_DESCRIPTION_HANDSHAKE_FAILURE = 40`. Use the symbolic name because values can differ between platforms or releases.
  """

  ALERT_DESCRIPTION_ILLEGAL_PARAMETER: int
  """
  Declared as `ALERT_DESCRIPTION_ILLEGAL_PARAMETER = 47`. Use the symbolic name because values can differ between platforms or releases.
  """

  ALERT_DESCRIPTION_INSUFFICIENT_SECURITY: int
  """
  Declared as `ALERT_DESCRIPTION_INSUFFICIENT_SECURITY = 71`. Use the symbolic name because values can differ between platforms or releases.
  """

  ALERT_DESCRIPTION_INTERNAL_ERROR: int
  """
  Declared as `ALERT_DESCRIPTION_INTERNAL_ERROR = 80`. Use the symbolic name because values can differ between platforms or releases.
  """

  ALERT_DESCRIPTION_NO_RENEGOTIATION: int
  """
  Declared as `ALERT_DESCRIPTION_NO_RENEGOTIATION = 100`. Use the symbolic name because values can differ between platforms or releases.
  """

  ALERT_DESCRIPTION_PROTOCOL_VERSION: int
  """
  Declared as `ALERT_DESCRIPTION_PROTOCOL_VERSION = 70`. Use the symbolic name because values can differ between platforms or releases.
  """

  ALERT_DESCRIPTION_RECORD_OVERFLOW: int
  """
  Declared as `ALERT_DESCRIPTION_RECORD_OVERFLOW = 22`. Use the symbolic name because values can differ between platforms or releases.
  """

  ALERT_DESCRIPTION_UNEXPECTED_MESSAGE: int
  """
  Declared as `ALERT_DESCRIPTION_UNEXPECTED_MESSAGE = 10`. Use the symbolic name because values can differ between platforms or releases.
  """

  ALERT_DESCRIPTION_UNKNOWN_CA: int
  """
  Declared as `ALERT_DESCRIPTION_UNKNOWN_CA = 48`. Use the symbolic name because values can differ between platforms or releases.
  """

  ALERT_DESCRIPTION_UNKNOWN_PSK_IDENTITY: int
  """
  Declared as `ALERT_DESCRIPTION_UNKNOWN_PSK_IDENTITY = 115`. Use the symbolic name because values can differ between platforms or releases.
  """

  ALERT_DESCRIPTION_UNRECOGNIZED_NAME: int
  """
  Declared as `ALERT_DESCRIPTION_UNRECOGNIZED_NAME = 112`. Use the symbolic name because values can differ between platforms or releases.
  """

  ALERT_DESCRIPTION_UNSUPPORTED_CERTIFICATE: int
  """
  Declared as `ALERT_DESCRIPTION_UNSUPPORTED_CERTIFICATE = 43`. Use the symbolic name because values can differ between platforms or releases.
  """

  ALERT_DESCRIPTION_UNSUPPORTED_EXTENSION: int
  """
  Declared as `ALERT_DESCRIPTION_UNSUPPORTED_EXTENSION = 110`. Use the symbolic name because values can differ between platforms or releases.
  """

  ALERT_DESCRIPTION_USER_CANCELLED: int
  """
  Declared as `ALERT_DESCRIPTION_USER_CANCELLED = 90`. Use the symbolic name because values can differ between platforms or releases.
  """

ALERT_DESCRIPTION_HANDSHAKE_FAILURE: AlertDescription.ALERT_DESCRIPTION_HANDSHAKE_FAILURE
"""
Declared as `ALERT_DESCRIPTION_HANDSHAKE_FAILURE = AlertDescription.ALERT_DESCRIPTION_HANDSHAKE_FAILURE`. Use the symbolic name because values can differ between platforms or releases.
"""

ALERT_DESCRIPTION_INTERNAL_ERROR: AlertDescription.ALERT_DESCRIPTION_INTERNAL_ERROR
"""
Declared as `ALERT_DESCRIPTION_INTERNAL_ERROR = AlertDescription.ALERT_DESCRIPTION_INTERNAL_ERROR`. Use the symbolic name because values can differ between platforms or releases.
"""

ALERT_DESCRIPTION_ACCESS_DENIED: AlertDescription.ALERT_DESCRIPTION_ACCESS_DENIED
"""
Declared as `ALERT_DESCRIPTION_ACCESS_DENIED = AlertDescription.ALERT_DESCRIPTION_ACCESS_DENIED`. Use the symbolic name because values can differ between platforms or releases.
"""

ALERT_DESCRIPTION_BAD_CERTIFICATE: AlertDescription.ALERT_DESCRIPTION_BAD_CERTIFICATE
"""
Declared as `ALERT_DESCRIPTION_BAD_CERTIFICATE = AlertDescription.ALERT_DESCRIPTION_BAD_CERTIFICATE`. Use the symbolic name because values can differ between platforms or releases.
"""

ALERT_DESCRIPTION_BAD_CERTIFICATE_HASH_VALUE: AlertDescription.ALERT_DESCRIPTION_BAD_CERTIFICATE_HASH_VALUE
"""
Declared as `ALERT_DESCRIPTION_BAD_CERTIFICATE_HASH_VALUE = AlertDescription.ALERT_DESCRIPTION_BAD_CERTIFICATE_HASH_VALUE`. Use the symbolic name because values can differ between platforms or releases.
"""

ALERT_DESCRIPTION_BAD_CERTIFICATE_STATUS_RESPONSE: AlertDescription.ALERT_DESCRIPTION_BAD_CERTIFICATE_STATUS_RESPONSE
"""
Declared as `ALERT_DESCRIPTION_BAD_CERTIFICATE_STATUS_RESPONSE = AlertDescription.ALERT_DESCRIPTION_BAD_CERTIFICATE_STATUS_RESPONSE`. Use the symbolic name because values can differ between platforms or releases.
"""

ALERT_DESCRIPTION_BAD_RECORD_MAC: AlertDescription.ALERT_DESCRIPTION_BAD_RECORD_MAC
"""
Declared as `ALERT_DESCRIPTION_BAD_RECORD_MAC = AlertDescription.ALERT_DESCRIPTION_BAD_RECORD_MAC`. Use the symbolic name because values can differ between platforms or releases.
"""

ALERT_DESCRIPTION_CERTIFICATE_EXPIRED: AlertDescription.ALERT_DESCRIPTION_CERTIFICATE_EXPIRED
"""
Declared as `ALERT_DESCRIPTION_CERTIFICATE_EXPIRED = AlertDescription.ALERT_DESCRIPTION_CERTIFICATE_EXPIRED`. Use the symbolic name because values can differ between platforms or releases.
"""

ALERT_DESCRIPTION_CERTIFICATE_REVOKED: AlertDescription.ALERT_DESCRIPTION_CERTIFICATE_REVOKED
"""
Declared as `ALERT_DESCRIPTION_CERTIFICATE_REVOKED = AlertDescription.ALERT_DESCRIPTION_CERTIFICATE_REVOKED`. Use the symbolic name because values can differ between platforms or releases.
"""

ALERT_DESCRIPTION_CERTIFICATE_UNKNOWN: AlertDescription.ALERT_DESCRIPTION_CERTIFICATE_UNKNOWN
"""
Declared as `ALERT_DESCRIPTION_CERTIFICATE_UNKNOWN = AlertDescription.ALERT_DESCRIPTION_CERTIFICATE_UNKNOWN`. Use the symbolic name because values can differ between platforms or releases.
"""

ALERT_DESCRIPTION_CERTIFICATE_UNOBTAINABLE: AlertDescription.ALERT_DESCRIPTION_CERTIFICATE_UNOBTAINABLE
"""
Declared as `ALERT_DESCRIPTION_CERTIFICATE_UNOBTAINABLE = AlertDescription.ALERT_DESCRIPTION_CERTIFICATE_UNOBTAINABLE`. Use the symbolic name because values can differ between platforms or releases.
"""

ALERT_DESCRIPTION_CLOSE_NOTIFY: AlertDescription.ALERT_DESCRIPTION_CLOSE_NOTIFY
"""
Declared as `ALERT_DESCRIPTION_CLOSE_NOTIFY = AlertDescription.ALERT_DESCRIPTION_CLOSE_NOTIFY`. Use the symbolic name because values can differ between platforms or releases.
"""

ALERT_DESCRIPTION_DECODE_ERROR: AlertDescription.ALERT_DESCRIPTION_DECODE_ERROR
"""
Declared as `ALERT_DESCRIPTION_DECODE_ERROR = AlertDescription.ALERT_DESCRIPTION_DECODE_ERROR`. Use the symbolic name because values can differ between platforms or releases.
"""

ALERT_DESCRIPTION_DECOMPRESSION_FAILURE: AlertDescription.ALERT_DESCRIPTION_DECOMPRESSION_FAILURE
"""
Declared as `ALERT_DESCRIPTION_DECOMPRESSION_FAILURE = AlertDescription.ALERT_DESCRIPTION_DECOMPRESSION_FAILURE`. Use the symbolic name because values can differ between platforms or releases.
"""

ALERT_DESCRIPTION_DECRYPT_ERROR: AlertDescription.ALERT_DESCRIPTION_DECRYPT_ERROR
"""
Declared as `ALERT_DESCRIPTION_DECRYPT_ERROR = AlertDescription.ALERT_DESCRIPTION_DECRYPT_ERROR`. Use the symbolic name because values can differ between platforms or releases.
"""

ALERT_DESCRIPTION_ILLEGAL_PARAMETER: AlertDescription.ALERT_DESCRIPTION_ILLEGAL_PARAMETER
"""
Declared as `ALERT_DESCRIPTION_ILLEGAL_PARAMETER = AlertDescription.ALERT_DESCRIPTION_ILLEGAL_PARAMETER`. Use the symbolic name because values can differ between platforms or releases.
"""

ALERT_DESCRIPTION_INSUFFICIENT_SECURITY: AlertDescription.ALERT_DESCRIPTION_INSUFFICIENT_SECURITY
"""
Declared as `ALERT_DESCRIPTION_INSUFFICIENT_SECURITY = AlertDescription.ALERT_DESCRIPTION_INSUFFICIENT_SECURITY`. Use the symbolic name because values can differ between platforms or releases.
"""

ALERT_DESCRIPTION_NO_RENEGOTIATION: AlertDescription.ALERT_DESCRIPTION_NO_RENEGOTIATION
"""
Declared as `ALERT_DESCRIPTION_NO_RENEGOTIATION = AlertDescription.ALERT_DESCRIPTION_NO_RENEGOTIATION`. Use the symbolic name because values can differ between platforms or releases.
"""

ALERT_DESCRIPTION_PROTOCOL_VERSION: AlertDescription.ALERT_DESCRIPTION_PROTOCOL_VERSION
"""
Declared as `ALERT_DESCRIPTION_PROTOCOL_VERSION = AlertDescription.ALERT_DESCRIPTION_PROTOCOL_VERSION`. Use the symbolic name because values can differ between platforms or releases.
"""

ALERT_DESCRIPTION_RECORD_OVERFLOW: AlertDescription.ALERT_DESCRIPTION_RECORD_OVERFLOW
"""
Declared as `ALERT_DESCRIPTION_RECORD_OVERFLOW = AlertDescription.ALERT_DESCRIPTION_RECORD_OVERFLOW`. Use the symbolic name because values can differ between platforms or releases.
"""

ALERT_DESCRIPTION_UNEXPECTED_MESSAGE: AlertDescription.ALERT_DESCRIPTION_UNEXPECTED_MESSAGE
"""
Declared as `ALERT_DESCRIPTION_UNEXPECTED_MESSAGE = AlertDescription.ALERT_DESCRIPTION_UNEXPECTED_MESSAGE`. Use the symbolic name because values can differ between platforms or releases.
"""

ALERT_DESCRIPTION_UNKNOWN_CA: AlertDescription.ALERT_DESCRIPTION_UNKNOWN_CA
"""
Declared as `ALERT_DESCRIPTION_UNKNOWN_CA = AlertDescription.ALERT_DESCRIPTION_UNKNOWN_CA`. Use the symbolic name because values can differ between platforms or releases.
"""

ALERT_DESCRIPTION_UNKNOWN_PSK_IDENTITY: AlertDescription.ALERT_DESCRIPTION_UNKNOWN_PSK_IDENTITY
"""
Declared as `ALERT_DESCRIPTION_UNKNOWN_PSK_IDENTITY = AlertDescription.ALERT_DESCRIPTION_UNKNOWN_PSK_IDENTITY`. Use the symbolic name because values can differ between platforms or releases.
"""

ALERT_DESCRIPTION_UNRECOGNIZED_NAME: AlertDescription.ALERT_DESCRIPTION_UNRECOGNIZED_NAME
"""
Declared as `ALERT_DESCRIPTION_UNRECOGNIZED_NAME = AlertDescription.ALERT_DESCRIPTION_UNRECOGNIZED_NAME`. Use the symbolic name because values can differ between platforms or releases.
"""

ALERT_DESCRIPTION_UNSUPPORTED_CERTIFICATE: AlertDescription.ALERT_DESCRIPTION_UNSUPPORTED_CERTIFICATE
"""
Declared as `ALERT_DESCRIPTION_UNSUPPORTED_CERTIFICATE = AlertDescription.ALERT_DESCRIPTION_UNSUPPORTED_CERTIFICATE`. Use the symbolic name because values can differ between platforms or releases.
"""

ALERT_DESCRIPTION_UNSUPPORTED_EXTENSION: AlertDescription.ALERT_DESCRIPTION_UNSUPPORTED_EXTENSION
"""
Declared as `ALERT_DESCRIPTION_UNSUPPORTED_EXTENSION = AlertDescription.ALERT_DESCRIPTION_UNSUPPORTED_EXTENSION`. Use the symbolic name because values can differ between platforms or releases.
"""

ALERT_DESCRIPTION_USER_CANCELLED: AlertDescription.ALERT_DESCRIPTION_USER_CANCELLED
"""
Declared as `ALERT_DESCRIPTION_USER_CANCELLED = AlertDescription.ALERT_DESCRIPTION_USER_CANCELLED`. Use the symbolic name because values can differ between platforms or releases.
"""

class Purpose:
  """
  SSLContext purpose flags with X509v3 Extended Key Usage objects
  """

  SERVER_AUTH: Any
  """
  Declared as `SERVER_AUTH = (129, 'serverAuth', 'TLS Web Server Authentication', '1.3.6.1.5.5.7.3.2')`. Use the symbolic name because values can differ between platforms or releases.
  """

  CLIENT_AUTH: Any
  """
  Declared as `CLIENT_AUTH = (130, 'clientAuth', 'TLS Web Client Authentication', '1.3.6.1.5.5.7.3.1')`. Use the symbolic name because values can differ between platforms or releases.
  """

  def fromnid(self, nid: int) -> _ASN1Object:
    """
    Call `obj.fromnid(nid)` on a `Purpose` instance. The annotated result is `_ASN1Object`.
    """
    ...

  def fromname(self, name: str) -> _ASN1Object:
    """
    Call `obj.fromname(name)` on a `Purpose` instance. The annotated result is `_ASN1Object`.
    """
    ...

class SSLSocket:
  """
  This class implements a subtype of socket.socket that wraps the underlying OS socket in an SSL context when necessary, and provides read and write methods over that channel.
  """

  context: SSLContext
  """
  The `SSLContext` object this SSL socket is tied to.
  """

  server_side: bool
  """
  A boolean which is `True` for server-side sockets and `False` for client-side sockets.
  """

  server_hostname: str | None
  """
  Hostname of the server: `str` type, or `None` for server-side socket or if the hostname was not specified in the constructor.
  """

  session: SSLSession | None
  """
  The `SSLSession` for this SSL connection. The session is available for client and server side sockets after the TLS handshake has been performed. For client sockets the session can be set before
  """

  session_reused: bool | None
  """
  Was the client session reused during handshake
  """

  def connect(self, addr: socket._Address) -> None:
    """
    Connects to remote ADDR, and then wraps the connection in an SSL channel.
    """
    ...

  def connect_ex(self, addr: socket._Address) -> int:
    """
    Connects to remote ADDR, and then wraps the connection in an SSL channel.
    """
    ...

  def recv(self, buflen: int=1024, flags: int=0) -> bytes:
    """
    Receive up to buffersize bytes from the socket. For the optional flags argument, see the Unix manual. When no data is available, block until at least one byte is available or until the remote end is closed. When the remote end is closed and all data is read, return the empty string.
    """
    ...

  def recv_into(self, buffer: WriteableBuffer, nbytes: int | None=None, flags: int=0) -> int:
    """
    A version of recv() that stores its data into a buffer rather than creating a new string. Receive up to buffersize bytes from the socket. If buffersize is not specified (or 0), receive up to the size available in the given buffer.
    """
    ...

  def recvfrom(self, buflen: int=1024, flags: int=0) -> tuple[bytes, socket._RetAddress]:
    """
    Like recv(buffersize, flags) but also return the sender's address info.
    """
    ...

  def recvfrom_into(self, buffer: WriteableBuffer, nbytes: int | None=None, flags: int=0) -> tuple[int, socket._RetAddress]:
    """
    Like recv_into(buffer[, nbytes[, flags]]) but also return the sender's address info.
    """
    ...

  def send(self, data: ReadableBuffer, flags: int=0) -> int:
    """
    Send a data string to the socket. For the optional flags argument, see the Unix manual. Return the number of bytes sent; this may be less than len(data) if the network is busy.
    """
    ...

  def sendall(self, data: ReadableBuffer, flags: int=0) -> None:
    """
    Send a data string to the socket. For the optional flags argument, see the Unix manual. This calls send() repeatedly until all data is sent. If an error occurs, it's impossible to tell how much data has been sent.
    """
    ...

  def sendto(self, data: ReadableBuffer, flags_or_addr: socket._Address, addr: None=None) -> int:
    """
    Like send(data, flags) but allows specifying the destination address. For IP sockets, the address is a pair (hostaddr, port).
    """
    ...

  def sendto(self, data: ReadableBuffer, flags_or_addr: int, addr: socket._Address) -> int:
    """
    Like send(data, flags) but allows specifying the destination address. For IP sockets, the address is a pair (hostaddr, port).
    """
    ...

  def shutdown(self, how: int) -> None:
    """
    Shut down the reading side of the socket (flag == SHUT_RD), the writing side of the socket (flag == SHUT_WR), or both ends (flag == SHUT_RDWR).
    """
    ...

  def read(self, len: int=1024, buffer: WriteableBuffer | None=None) -> bytes:
    """
    Read up to LEN bytes and return them. Return zero-length string on EOF.
    """
    ...

  def write(self, data: ReadableBuffer) -> int:
    """
    Write DATA to the underlying SSL channel. Returns number of bytes of DATA actually transmitted.
    """
    ...

  def do_handshake(self, block: bool=False) -> None:
    """
    Start the SSL/TLS handshake.
    """
    ...

  def getpeercert(self, binary_form: Literal[False]=False) -> _PeerCertRetDictType | None:
    """
    Returns a formatted version of the data in the certificate provided by the other end of the SSL channel.
    """
    ...

  def getpeercert(self, binary_form: Literal[True]) -> bytes | None:
    """
    Returns a formatted version of the data in the certificate provided by the other end of the SSL channel.
    """
    ...

  def getpeercert(self, binary_form: bool) -> _PeerCertRetType:
    """
    Returns a formatted version of the data in the certificate provided by the other end of the SSL channel.
    """
    ...

  def cipher(self) -> tuple[str, str, int] | None:
    """
    Return the currently selected cipher as a 3-tuple ``(name, ssl_version, secret_bits)``.
    """
    ...

  def shared_ciphers(self) -> list[tuple[str, str, int]] | None:
    """
    Return a list of ciphers shared by the client during the handshake or None if this is not a valid server connection.
    """
    ...

  def compression(self) -> str | None:
    """
    Return the current compression algorithm in use, or ``None`` if compression was not negotiated or not supported by one of the peers.
    """
    ...

  def group(self) -> str | None:
    """
    Group using `SSLSocket`. The result is returned as `str | None`.
    """
    ...

  def client_sigalg(self) -> str | None:
    """
    Client sigalg using `SSLSocket`. The result is returned as `str | None`.
    """
    ...

  def server_sigalg(self) -> str | None:
    """
    Server sigalg using `SSLSocket`. The result is returned as `str | None`.
    """
    ...

  def get_channel_binding(self, cb_type: str='tls-unique') -> bytes | None:
    """
    Get channel binding data for current connection. Raise ValueError if the requested `cb_type` is not supported. Return bytes of the data or None if the data is not available (e.g. before the handshake).
    """
    ...

  def selected_alpn_protocol(self) -> str | None:
    """
    Return the currently selected ALPN protocol as a string, or ``None`` if a next protocol was not negotiated or if ALPN is not supported by one of the peers.
    """
    ...

  def selected_npn_protocol(self) -> str | None:
    """
    Return the currently selected NPN protocol as a string, or ``None`` if a next protocol was not negotiated or if NPN is not supported by one of the peers.
    """
    ...

  def accept(self) -> tuple[SSLSocket, socket._RetAddress]:
    """
    Accepts a new connection from a remote client, and returns a tuple containing that new connection wrapped with a server-side SSL channel, and the address of the remote client.
    """
    ...

  def unwrap(self) -> socket.socket:
    """
    Start the SSL shutdown handshake.
    """
    ...

  def version(self) -> str | None:
    """
    Return a string identifying the protocol version used by the current SSL channel.
    """
    ...

  def pending(self) -> int:
    """
    Return the number of bytes that can be read immediately.
    """
    ...

  def verify_client_post_handshake(self) -> None:
    """
    Requests post-handshake authentication (PHA) from a TLS 1.3 client. PHA can only be initiated for a TLS 1.3 connection from a server-side socket, after the initial TLS handshake and with PHA enabled on both sides, see
    """
    ...

  def recvmsg(self, *args: Never, **kwargs: Never) -> Never:
    """
    Receive normal data (up to bufsize bytes) and ancillary data from the socket. The ancbufsize argument sets the size in bytes of the internal buffer used to receive the ancillary data; it defaults to 0, meaning that no ancillary data will be received.
    """
    ...

  def recvmsg_into(self, *args: Never, **kwargs: Never) -> Never:
    """
    Receive normal data and ancillary data from the socket, scattering the non-ancillary data into a series of buffers. The buffers argument must be an iterable of objects that export writable buffers (e.g. bytearray objects); these will be filled with successive chunks of the non-ancillary data until it has all been written or there are no more buffers.
    """
    ...

  def sendmsg(self, *args: Never, **kwargs: Never) -> Never:
    """
    Send normal and ancillary data to the socket, gathering the non-ancillary data from a series of buffers and concatenating it into a single message. The buffers argument specifies the non-ancillary data as an iterable of bytes-like objects (e.g. bytes objects).
    """
    ...

  def get_verified_chain(self) -> list[bytes]:
    """
    Returns verified certificate chain provided by the other end of the SSL channel as a list of DER-encoded bytes.
    """
    ...

  def get_unverified_chain(self) -> list[bytes]:
    """
    Returns raw certificate chain provided by the other end of the SSL channel as a list of DER-encoded bytes.
    """
    ...

def wrap_socket(sock: socket.socket, keyfile: StrOrBytesPath | None=None, certfile: StrOrBytesPath | None=None, server_side: bool=False, cert_reqs: int=VerifyMode.CERT_NONE, ssl_version: int=_SSLMethod.PROTOCOL_TLS, ca_certs: str | None=None, do_handshake_on_connect: bool=True, suppress_ragged_eofs: bool=True, ciphers: str | None=None) -> SSLSocket:
  """
  Wrap an existing Python socket *sock* and return an instance of `SSLContext.sslsocket_class` (default `SSLSocket`). The returned SSL socket is tied to the context, its settings and certificates. *sock* must be a `socket.SOCK_STREAM` socket; other socket types are unsupported.
  """
  ...

def match_hostname(cert: _PeerCertRetDictType, hostname: str) -> None:
  """
  Verify that *cert* (in decoded format as returned by SSLSocket.getpeercert()) matches the *hostname*. RFC 2818 and RFC 6125 rules are followed.
  """
  ...

def cert_time_to_seconds(cert_time: str) -> int:
  """
  Return the time in seconds since the Epoch, given the timestring representing the "notBefore" or "notAfter" date from a certificate in ``"%b %d %H:%M:%S %Y %Z"`` strptime format (C locale).
  """
  ...

def DER_cert_to_PEM_cert(der_cert_bytes: ReadableBuffer) -> str:
  """
  Takes a certificate in binary DER format and returns the PEM version of it as a string.
  """
  ...

def PEM_cert_to_DER_cert(pem_cert_string: str) -> bytes:
  """
  Takes a certificate in ASCII PEM format and returns the DER-encoded version of it as a byte sequence
  """
  ...

def get_server_certificate(addr: tuple[str, int], ssl_version: int=_SSLMethod.PROTOCOL_TLS_CLIENT, ca_certs: str | None=None, timeout: float=...) -> str:
  """
  Retrieve the certificate from the server at the specified address, and return it as a PEM-encoded string. If 'ca_certs' is specified, validate the server cert against it. If 'ssl_version' is specified, use it in the connection attempt. If 'timeout' is specified, use it in the connection attempt.
  """
  ...

class TLSVersion:
  """
  An enumeration.
  """

  MINIMUM_SUPPORTED: int
  """
  Declared as `MINIMUM_SUPPORTED = -2`. Use the symbolic name because values can differ between platforms or releases.
  """

  MAXIMUM_SUPPORTED: int
  """
  Declared as `MAXIMUM_SUPPORTED = -1`. Use the symbolic name because values can differ between platforms or releases.
  """

  SSLv3: int
  """
  Declared as `SSLv3 = 768`.
  """

  TLSv1: int
  """
  Declared as `TLSv1 = 769`.
  """

  TLSv1_1: int
  """
  Declared as `TLSv1_1 = 770`.
  """

  TLSv1_2: int
  """
  Declared as `TLSv1_2 = 771`.
  """

  TLSv1_3: int
  """
  Declared as `TLSv1_3 = 772`.
  """

class SSLContext:
  """
  Create a new SSL context.  You may pass *protocol* which must be one of the `PROTOCOL_*` constants defined in this module.  The parameter specifies which version of the SSL protocol to use.  Typically, the server chooses a particular protocol version, and the client must adapt to the server's choice.  Most of the versions are not interoperable with the other versions.  If not specified, the default is
  """

  options: Options
  """
  An integer representing the set of SSL options enabled on this context. The default value is `OP_ALL`, but you can specify other options such as `OP_NO_SSLv2` by ORing them together.
  """

  verify_flags: VerifyFlags
  """
  The flags for certificate verification operations. You can set flags like
  """

  verify_mode: VerifyMode
  """
  Whether to try to verify other peers' certificates and how to behave if verification fails.  This attribute must be one of
  """

  protocol: _SSLMethod
  """
  The protocol version chosen when constructing the context.  This attribute is read-only.
  """

  hostname_checks_common_name: bool
  """
  Whether `SSLContext.check_hostname` falls back to verify the cert's subject common name in the absence of a subject alternative name extension (default: true).
  """

  maximum_version: TLSVersion
  """
  A `TLSVersion` enum member representing the highest supported TLS version. The value defaults to `TLSVersion.MAXIMUM_SUPPORTED`. The attribute is read-only for protocols other than `PROTOCOL_TLS`,
  """

  minimum_version: TLSVersion
  """
  Like `SSLContext.maximum_version` except it is the lowest supported version or `TLSVersion.MINIMUM_SUPPORTED`.
  """

  sslobject_class: type[SSLObject]
  """
  The return type of `SSLContext.wrap_bio`, defaults to
  """

  sslsocket_class: type[SSLSocket]
  """
  The return type of `SSLContext.wrap_socket`, defaults to
  """

  keylog_filename: str
  """
  Write TLS keys to a keylog file, whenever key material is generated or received. The keylog file is designed for debugging purposes only. The file format is specified by NSS and used by many traffic analyzers such as Wireshark. The log file is opened in append-only mode. Writes are synchronized between threads, but not between processes.
  """

  post_handshake_auth: bool
  """
  Enable TLS 1.3 post-handshake client authentication. Post-handshake auth is disabled by default and a server can only request a TLS client certificate during the initial handshake. When enabled, a server may request a TLS client certificate at any time after the handshake.
  """

  security_level: int
  """
  An integer representing the security level  for the context. This attribute is read-only.
  """

  def load_default_certs(self, purpose: Purpose=Purpose.SERVER_AUTH) -> None:
    """
    Load a set of default "certification authority" (CA) certificates from default locations. On Windows it loads CA certs from the `CA` and `ROOT` system stores. On all systems it calls
    """
    ...

  def load_verify_locations(self, cafile: StrOrBytesPath | None=None, capath: StrOrBytesPath | None=None, cadata: str | ReadableBuffer | None=None) -> None:
    """
    Load a set of "certification authority" (CA) certificates used to validate other peers' certificates when `verify_mode` is other than
    """
    ...

  def get_ca_certs(self, binary_form: Literal[False]=False) -> list[_PeerCertRetDictType]:
    """
    Returns a list of dicts with information of loaded CA certs.
    """
    ...

  def get_ca_certs(self, binary_form: Literal[True]) -> list[bytes]:
    """
    Returns a list of dicts with information of loaded CA certs.
    """
    ...

  def get_ca_certs(self, binary_form: bool=False) -> Any:
    """
    Returns a list of dicts with information of loaded CA certs.
    """
    ...

  def get_ciphers(self) -> list[_Cipher]:
    """
    Get a list of enabled ciphers. The list is in order of cipher priority. See `SSLContext.set_ciphers`.
    """
    ...

  def set_ciphersuites(self, ciphersuites: str, /) -> None:
    """
    Set ciphersuites for `SSLContext`.
    """
    ...

  def get_groups(self, *, include_aliases: bool=False) -> list[str]:
    """
    Read groups from `SSLContext`.
    """
    ...

  def set_groups(self, grouplist: str, /) -> None:
    """
    Set groups for `SSLContext`.
    """
    ...

  def set_client_sigalgs(self, sigalgs: str, /) -> None:
    """
    Set client sigalgs for `SSLContext`.
    """
    ...

  def set_server_sigalgs(self, sigalgs: str, /) -> None:
    """
    Set server sigalgs for `SSLContext`.
    """
    ...

  def set_default_verify_paths(self) -> None:
    """
    Load a set of default "certification authority" (CA) certificates from a filesystem path defined when building the OpenSSL library.  Unfortunately, there's no easy way to know whether this method succeeds: no error is returned if no certificates are to be found.  When the OpenSSL library is provided as part of the operating system, though, it is likely to be configured properly.
    """
    ...

  def set_ciphers(self, cipherlist: str, /) -> None:
    """
    Set the available ciphers for sockets created with this context. It should be a string in the OpenSSL cipher list format . If no cipher can be selected (because compile-time options or other configuration forbids use of all the specified ciphers), an
    """
    ...

  def set_alpn_protocols(self, alpn_protocols: Iterable[str]) -> None:
    """
    Specify which protocols the socket should advertise during the SSL/TLS handshake. It should be a list of ASCII strings, like `['http/1.1', 'spdy/2']`, ordered by preference. The selection of a protocol will happen during the handshake, and will play out according to `7301`. After a successful handshake, the `SSLSocket.selected_alpn_protocol` method will return the agreed-upon protocol.
    """
    ...

  def set_npn_protocols(self, npn_protocols: Iterable[str]) -> None:
    """
    Specify which protocols the socket should advertise during the SSL/TLS handshake. It should be a list of strings, like ['http/1.1', 'spdy/2']`, ordered by preference. The selection of a protocol will happen during the handshake, and will play out according to the `Application Layer Protocol Negotiation . After a successful handshake, the `SSLSocket.selected_npn_protocol` method will return the agreed-upon protocol.
    """
    ...

  def set_servername_callback(self, server_name_callback: _SrvnmeCbType | None) -> None:
    """
    This is a legacy API retained for backwards compatibility. When possible, you should use `sni_callback` instead. The given *server_name_callback* is similar to *sni_callback*, except that when the server hostname is an IDN-encoded internationalized domain name, the *server_name_callback* receives a decoded U-label (`"pythön.org"`).
    """
    ...

  def load_dh_params(self, path: str, /) -> None:
    """
    Load the key generation parameters for Diffie-Hellman (DH) key exchange. Using DH key exchange improves forward secrecy at the expense of computational resources (both on the server and on the client). The *dhfile* parameter should be the path to a file containing DH parameters in PEM format.
    """
    ...

  def set_ecdh_curve(self, name: str, /) -> None:
    """
    Set the curve name for Elliptic Curve-based Diffie-Hellman (ECDH) key exchange.  ECDH is significantly faster than regular DH while arguably as secure.  The *curve_name* parameter should be a string describing a well-known elliptic curve, for example `prime256v1` for a widely supported curve.
    """
    ...

  def wrap_socket(self, sock: socket.socket, server_side: bool=False, do_handshake_on_connect: bool=True, suppress_ragged_eofs: bool=True, server_hostname: str | bytes | None=None, session: SSLSession | None=None) -> SSLSocket:
    """
    Wrap an existing Python socket *sock* and return an instance of
    """
    ...

  def wrap_bio(self, incoming: MemoryBIO, outgoing: MemoryBIO, server_side: bool=False, server_hostname: str | bytes | None=None, session: SSLSession | None=None) -> SSLObject:
    """
    Wrap the BIO objects *incoming* and *outgoing* and return an instance of
    """
    ...

  check_hostname: bool
  """
  Whether to match the peer cert's hostname in
  """

  num_tickets: int
  """
  Control the number of TLS 1.3 session tickets of a
  """

  sni_callback: Callable[[SSLObject, str, SSLContext], None | int] | None
  """
  Register a callback function that will be called after the TLS Client Hello handshake message has been received by the SSL/TLS server when the TLS client specifies a server name indication. The server name indication mechanism is specified in `6066` section 3 - Server Name Indication.
  """

  def cert_store_stats(self) -> dict[str, int]:
    """
    Get statistics about quantities of loaded X.509 certificates, count of X.509 certificates flagged as CA certificates and certificate revocation lists as dictionary.
    """
    ...

  def load_cert_chain(self, certfile: StrOrBytesPath, keyfile: StrOrBytesPath | None=None, password: _PasswordType | None=None) -> None:
    """
    Load a private key and the corresponding certificate.  The *certfile* string must be the path to a single file in PEM format containing the certificate as well as any number of CA certificates needed to establish the certificate's authenticity.  The *keyfile* string, if present, must point to a file containing the private key.  Otherwise the private key will be taken from *certfile* as well.  See the discussion of
    """
    ...

  def session_stats(self) -> dict[str, int]:
    """
    Call `obj.session_stats()` on a `SSLContext` instance. The annotated result is `dict[str, int]`.
    """
    ...

  def set_psk_client_callback(self, callback: Callable[[str | None], tuple[str | None, bytes]] | None) -> None:
    """
    Enables TLS-PSK (pre-shared key) authentication on a client-side connection.
    """
    ...

  def set_psk_server_callback(self, callback: Callable[[str | None], bytes] | None, identity_hint: str | None=None) -> None:
    """
    Enables TLS-PSK (pre-shared key) authentication on a server-side connection.
    """
    ...

def create_default_context(purpose: Purpose=Purpose.SERVER_AUTH, *, cafile: StrOrBytesPath | None=None, capath: StrOrBytesPath | None=None, cadata: str | ReadableBuffer | None=None) -> SSLContext:
  """
  Create a SSLContext object with default settings.
  """
  ...

class SSLObject:
  """
  This class implements an interface on top of a low-level SSL object as implemented by OpenSSL. This object captures the state of an SSL connection but does not provide any network IO itself. IO needs to be performed through separate "BIO" objects which are OpenSSL's IO abstraction layer.
  """

  context: SSLContext
  """
  The SSLContext that is currently in use.
  """

  server_side: bool
  """
  Whether this is a server-side socket.
  """

  server_hostname: str | None
  """
  The currently set server hostname (for SNI), or ``None`` if no server hostname is set.
  """

  session: SSLSession | None
  """
  The SSLSession for client socket.
  """

  session_reused: bool
  """
  Was the client session reused during handshake
  """

  def read(self, len: int=1024, buffer: WriteableBuffer | None=None) -> bytes:
    """
    Read up to 'len' bytes from the SSL object and return them.
    """
    ...

  def write(self, data: ReadableBuffer) -> int:
    """
    Write 'data' to the SSL object and return the number of bytes written.
    """
    ...

  def getpeercert(self, binary_form: Literal[False]=False) -> _PeerCertRetDictType | None:
    """
    Returns a formatted version of the data in the certificate provided by the other end of the SSL channel.
    """
    ...

  def getpeercert(self, binary_form: Literal[True]) -> bytes | None:
    """
    Returns a formatted version of the data in the certificate provided by the other end of the SSL channel.
    """
    ...

  def getpeercert(self, binary_form: bool) -> _PeerCertRetType:
    """
    Returns a formatted version of the data in the certificate provided by the other end of the SSL channel.
    """
    ...

  def selected_alpn_protocol(self) -> str | None:
    """
    Return the currently selected ALPN protocol as a string, or ``None`` if a next protocol was not negotiated or if ALPN is not supported by one of the peers.
    """
    ...

  def selected_npn_protocol(self) -> str | None:
    """
    Return the currently selected NPN protocol as a string, or ``None`` if a next protocol was not negotiated or if NPN is not supported by one of the peers.
    """
    ...

  def cipher(self) -> tuple[str, str, int] | None:
    """
    Return the currently selected cipher as a 3-tuple ``(name, ssl_version, secret_bits)``.
    """
    ...

  def shared_ciphers(self) -> list[tuple[str, str, int]] | None:
    """
    Return a list of ciphers shared by the client during the handshake or None if this is not a valid server connection.
    """
    ...

  def compression(self) -> str | None:
    """
    Return the current compression algorithm in use, or ``None`` if compression was not negotiated or not supported by one of the peers.
    """
    ...

  def group(self) -> str | None:
    """
    Group using `SSLObject`. The result is returned as `str | None`.
    """
    ...

  def client_sigalg(self) -> str | None:
    """
    Client sigalg using `SSLObject`. The result is returned as `str | None`.
    """
    ...

  def server_sigalg(self) -> str | None:
    """
    Server sigalg using `SSLObject`. The result is returned as `str | None`.
    """
    ...

  def pending(self) -> int:
    """
    Return the number of bytes that can be read immediately.
    """
    ...

  def do_handshake(self) -> None:
    """
    Start the SSL/TLS handshake.
    """
    ...

  def unwrap(self) -> None:
    """
    Start the SSL shutdown handshake.
    """
    ...

  def version(self) -> str | None:
    """
    Return a string identifying the protocol version used by the current SSL channel.
    """
    ...

  def get_channel_binding(self, cb_type: str='tls-unique') -> bytes | None:
    """
    Get channel binding data for current connection. Raise ValueError if the requested `cb_type` is not supported. Return bytes of the data or None if the data is not available (e.g. before the handshake).
    """
    ...

  def verify_client_post_handshake(self) -> None:
    """
    Returns `self._sslobj.verify_client_post_handshake()`.
    """
    ...

  def get_verified_chain(self) -> list[bytes]:
    """
    Returns verified certificate chain provided by the other end of the SSL channel as a list of DER-encoded bytes.
    """
    ...

  def get_unverified_chain(self) -> list[bytes]:
    """
    Returns raw certificate chain provided by the other end of the SSL channel as a list of DER-encoded bytes.
    """
    ...

class SSLErrorNumber:
  """
  An enumeration.
  """

  SSL_ERROR_EOF: int
  """
  Declared as `SSL_ERROR_EOF = 8`. Use the symbolic name because values can differ between platforms or releases.
  """

  SSL_ERROR_INVALID_ERROR_CODE: int
  """
  Declared as `SSL_ERROR_INVALID_ERROR_CODE = 10`. Use the symbolic name because values can differ between platforms or releases.
  """

  SSL_ERROR_SSL: int
  """
  Declared as `SSL_ERROR_SSL = 1`. Use the symbolic name because values can differ between platforms or releases.
  """

  SSL_ERROR_SYSCALL: int
  """
  Declared as `SSL_ERROR_SYSCALL = 5`. Use the symbolic name because values can differ between platforms or releases.
  """

  SSL_ERROR_WANT_CONNECT: int
  """
  Declared as `SSL_ERROR_WANT_CONNECT = 7`. Use the symbolic name because values can differ between platforms or releases.
  """

  SSL_ERROR_WANT_READ: int
  """
  Declared as `SSL_ERROR_WANT_READ = 2`. Use the symbolic name because values can differ between platforms or releases.
  """

  SSL_ERROR_WANT_WRITE: int
  """
  Declared as `SSL_ERROR_WANT_WRITE = 3`. Use the symbolic name because values can differ between platforms or releases.
  """

  SSL_ERROR_WANT_X509_LOOKUP: int
  """
  Declared as `SSL_ERROR_WANT_X509_LOOKUP = 4`. Use the symbolic name because values can differ between platforms or releases.
  """

  SSL_ERROR_ZERO_RETURN: int
  """
  Declared as `SSL_ERROR_ZERO_RETURN = 6`. Use the symbolic name because values can differ between platforms or releases.
  """

SSL_ERROR_EOF: SSLErrorNumber.SSL_ERROR_EOF
"""
Declared as `SSL_ERROR_EOF = SSLErrorNumber.SSL_ERROR_EOF`. Use the symbolic name because values can differ between platforms or releases.
"""

SSL_ERROR_INVALID_ERROR_CODE: SSLErrorNumber.SSL_ERROR_INVALID_ERROR_CODE
"""
Declared as `SSL_ERROR_INVALID_ERROR_CODE = SSLErrorNumber.SSL_ERROR_INVALID_ERROR_CODE`. Use the symbolic name because values can differ between platforms or releases.
"""

SSL_ERROR_SSL: SSLErrorNumber.SSL_ERROR_SSL
"""
Declared as `SSL_ERROR_SSL = SSLErrorNumber.SSL_ERROR_SSL`. Use the symbolic name because values can differ between platforms or releases.
"""

SSL_ERROR_SYSCALL: SSLErrorNumber.SSL_ERROR_SYSCALL
"""
Declared as `SSL_ERROR_SYSCALL = SSLErrorNumber.SSL_ERROR_SYSCALL`. Use the symbolic name because values can differ between platforms or releases.
"""

SSL_ERROR_WANT_CONNECT: SSLErrorNumber.SSL_ERROR_WANT_CONNECT
"""
Declared as `SSL_ERROR_WANT_CONNECT = SSLErrorNumber.SSL_ERROR_WANT_CONNECT`. Use the symbolic name because values can differ between platforms or releases.
"""

SSL_ERROR_WANT_READ: SSLErrorNumber.SSL_ERROR_WANT_READ
"""
Declared as `SSL_ERROR_WANT_READ = SSLErrorNumber.SSL_ERROR_WANT_READ`. Use the symbolic name because values can differ between platforms or releases.
"""

SSL_ERROR_WANT_WRITE: SSLErrorNumber.SSL_ERROR_WANT_WRITE
"""
Declared as `SSL_ERROR_WANT_WRITE = SSLErrorNumber.SSL_ERROR_WANT_WRITE`. Use the symbolic name because values can differ between platforms or releases.
"""

SSL_ERROR_WANT_X509_LOOKUP: SSLErrorNumber.SSL_ERROR_WANT_X509_LOOKUP
"""
Declared as `SSL_ERROR_WANT_X509_LOOKUP = SSLErrorNumber.SSL_ERROR_WANT_X509_LOOKUP`. Use the symbolic name because values can differ between platforms or releases.
"""

SSL_ERROR_ZERO_RETURN: SSLErrorNumber.SSL_ERROR_ZERO_RETURN
"""
Declared as `SSL_ERROR_ZERO_RETURN = SSLErrorNumber.SSL_ERROR_ZERO_RETURN`. Use the symbolic name because values can differ between platforms or releases.
"""

def get_protocol_name(protocol_code: int) -> str:
  """
  Returns `_PROTOCOL_NAMES.get(protocol_code, '<unknown>')`.
  """
  ...

def get_sigalgs() -> list[str]:
  """
  Read sigalgs from `ssl`.
  """
  ...

PEM_FOOTER: str
"""
Reference `ssl.PEM_FOOTER` by name instead of assuming a particular numeric value. Check availability with `hasattr(ssl, 'PEM_FOOTER')` on other platforms.
"""

PEM_HEADER: str
"""
Reference `ssl.PEM_HEADER` by name instead of assuming a particular numeric value. Check availability with `hasattr(ssl, 'PEM_HEADER')` on other platforms.
"""

SOCK_STREAM: socket.SOCK_STREAM
"""
Declared as `SOCK_STREAM = socket.SOCK_STREAM`. Use the symbolic name because values can differ between platforms or releases.
"""

SOL_SOCKET: socket.SOL_SOCKET
"""
Declared as `SOL_SOCKET = socket.SOL_SOCKET`. Use the symbolic name because values can differ between platforms or releases.
"""

SO_TYPE: socket.SO_TYPE
"""
Declared as `SO_TYPE = socket.SO_TYPE`. Use the symbolic name because values can differ between platforms or releases.
"""

HAS_ALPN: bool
"""
Whether the OpenSSL library has built-in support for the *Application-Layer Protocol Negotiation* TLS extension as described in `7301`.
"""

HAS_ECDH: bool
"""
Whether the OpenSSL library has built-in support for the Elliptic Curve-based Diffie-Hellman key exchange.  This should be true unless the feature was explicitly disabled by the distributor.
"""

HAS_NPN: bool
"""
Whether the OpenSSL library has built-in support for the *Next Protocol Negotiation* as described in the Application Layer Protocol Negotiation . When true, you can use the `SSLContext.set_npn_protocols` method to advertise which protocols you want to support.
"""

HAS_SNI: bool
"""
Whether the OpenSSL library has built-in support for the *Server Name Indication* extension (as defined in `6066`).
"""

OPENSSL_VERSION: str
"""
Reference `ssl.OPENSSL_VERSION` by name instead of assuming a particular numeric value. Check availability with `hasattr(ssl, 'OPENSSL_VERSION')` on other platforms.
"""

OPENSSL_VERSION_INFO: tuple[int, int, int, int, int]
"""
Reference `ssl.OPENSSL_VERSION_INFO` by name instead of assuming a particular numeric value. Check availability with `hasattr(ssl, 'OPENSSL_VERSION_INFO')` on other platforms.
"""

OPENSSL_VERSION_NUMBER: int
"""
Reference `ssl.OPENSSL_VERSION_NUMBER` by name instead of assuming a particular numeric value. Check availability with `hasattr(ssl, 'OPENSSL_VERSION_NUMBER')` on other platforms.
"""

HAS_SSLv2: bool
"""
Whether the OpenSSL library has built-in support for the SSL 2.0 protocol.
"""

HAS_SSLv3: bool
"""
Whether the OpenSSL library has built-in support for the SSL 3.0 protocol.
"""

HAS_TLSv1: bool
"""
Whether the OpenSSL library has built-in support for the TLS 1.0 protocol.
"""

HAS_TLSv1_1: bool
"""
Whether the OpenSSL library has built-in support for the TLS 1.1 protocol.
"""

HAS_TLSv1_2: bool
"""
Whether the OpenSSL library has built-in support for the TLS 1.2 protocol.
"""

HAS_TLSv1_3: bool
"""
Whether the OpenSSL library has built-in support for the TLS 1.3 protocol.
"""

class MemoryBIO:
  """
  A memory buffer that can be used to pass data between Python and an SSL protocol instance.
  """

  eof: bool
  """
  A boolean indicating whether the memory BIO is current at the end-of-file position.
  """

  pending: int
  """
  Return the number of bytes currently in the memory buffer.
  """

  def read(self, size: int=-1, /) -> bytes:
    """
    Read up to *n* bytes from the memory buffer. If *n* is not specified or negative, all bytes are returned.
    """
    ...

  def write(self, b: ReadableBuffer, /) -> int:
    """
    Write the bytes from *buf* to the memory BIO. The *buf* argument must be an object supporting the buffer protocol.
    """
    ...

  def write_eof(self) -> None:
    """
    Write an EOF marker to the memory BIO. After this method has been called, it is illegal to call `MemoryBIO.write`. The attribute `eof` will become true after all data currently in the buffer has been read.
    """
    ...

def RAND_add(string: str | ReadableBuffer, entropy: float, /) -> None:
  """
  Mix the given *bytes* into the SSL pseudo-random number generator.  The parameter *entropy* (a float) is a lower bound on the entropy contained in string (so you can always use `0.0`).  See `1750` for more information on sources of entropy.
  """
  ...

def RAND_bytes(n: int, /) -> bytes:
  """
  Return *num* cryptographically strong pseudo-random bytes. Raises an
  """
  ...

def RAND_status() -> bool:
  """
  Return `True` if the SSL pseudo-random number generator has been seeded with 'enough' randomness, and `False` otherwise.  You can use
  """
  ...

class SSLSession:
  """
  Session object used by `SSLSocket.session`.
  """

  has_ticket: bool
  """
  Read `value.has_ticket` on a `SSLSession` instance. The annotated type is `bool`.
  """

  id: bytes
  """
  Read `value.id` on a `SSLSession` instance. The annotated type is `bytes`.
  """

  ticket_lifetime_hint: int
  """
  Read `value.ticket_lifetime_hint` on a `SSLSession` instance. The annotated type is `int`.
  """

  time: int
  """
  Read `value.time` on a `SSLSession` instance. The annotated type is `int`.
  """

  timeout: int
  """
  Read `value.timeout` on a `SSLSession` instance. The annotated type is `int`.
  """

HAS_PSK: bool
"""
Whether the OpenSSL library has built-in support for TLS-PSK.
"""

HAS_PSK_TLS13: bool
"""
Reference `ssl.HAS_PSK_TLS13` by name instead of assuming a particular numeric value. Check availability with `hasattr(ssl, 'HAS_PSK_TLS13')` on other platforms.
"""

HAS_PHA: bool
"""
Whether the OpenSSL library has built-in support for TLS-PHA.
"""

def RAND_pseudo_bytes(n: int, /) -> tuple[bytes, bool]:
  """
  Call `ssl.RAND_pseudo_bytes(n)`. The annotated result is `tuple[bytes, bool]`.
  """
  ...

def enum_certificates(store_name: str) -> _EnumRetType:
  """
  Retrieve certificates from Windows' system cert store. *store_name* may be one of `CA`, `ROOT` or `MY`. Windows may provide additional cert stores, too.
  """
  ...

def enum_crls(store_name: str) -> _EnumRetType:
  """
  Retrieve CRLs from Windows' system cert store. *store_name* may be one of `CA`, `ROOT` or `MY`. Windows may provide additional cert stores, too.
  """
  ...
