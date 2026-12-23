"""
HTTP modules.
"""

class HTTPStatus(IntEnum):
  """
  HTTP status codes and reason phrases
  """

  phrase: str
  """
  Phrase exposed by `HTTPStatus`. Read it from the instance as `obj.phrase`.
  """

  description: str
  """
  Description exposed by `HTTPStatus`. Read it from the instance as `obj.description`.
  """

  CONTINUE: int
  """
  Declared as `CONTINUE = 100`. Use the symbolic name because values can differ between platforms or releases.
  """

  SWITCHING_PROTOCOLS: int
  """
  Declared as `SWITCHING_PROTOCOLS = 101`. Use the symbolic name because values can differ between platforms or releases.
  """

  PROCESSING: int
  """
  Declared as `PROCESSING = 102`. Use the symbolic name because values can differ between platforms or releases.
  """

  EARLY_HINTS: int
  """
  Declared as `EARLY_HINTS = 103`. Use the symbolic name because values can differ between platforms or releases.
  """

  OK: int
  """
  Declared as `OK = 200`. Use the symbolic name because values can differ between platforms or releases.
  """

  CREATED: int
  """
  Declared as `CREATED = 201`. Use the symbolic name because values can differ between platforms or releases.
  """

  ACCEPTED: int
  """
  Declared as `ACCEPTED = 202`. Use the symbolic name because values can differ between platforms or releases.
  """

  NON_AUTHORITATIVE_INFORMATION: int
  """
  Declared as `NON_AUTHORITATIVE_INFORMATION = 203`. Use the symbolic name because values can differ between platforms or releases.
  """

  NO_CONTENT: int
  """
  Declared as `NO_CONTENT = 204`. Use the symbolic name because values can differ between platforms or releases.
  """

  RESET_CONTENT: int
  """
  Declared as `RESET_CONTENT = 205`. Use the symbolic name because values can differ between platforms or releases.
  """

  PARTIAL_CONTENT: int
  """
  Declared as `PARTIAL_CONTENT = 206`. Use the symbolic name because values can differ between platforms or releases.
  """

  MULTI_STATUS: int
  """
  Declared as `MULTI_STATUS = 207`. Use the symbolic name because values can differ between platforms or releases.
  """

  ALREADY_REPORTED: int
  """
  Declared as `ALREADY_REPORTED = 208`. Use the symbolic name because values can differ between platforms or releases.
  """

  IM_USED: int
  """
  Declared as `IM_USED = 226`. Use the symbolic name because values can differ between platforms or releases.
  """

  MULTIPLE_CHOICES: int
  """
  Declared as `MULTIPLE_CHOICES = 300`. Use the symbolic name because values can differ between platforms or releases.
  """

  MOVED_PERMANENTLY: int
  """
  Declared as `MOVED_PERMANENTLY = 301`. Use the symbolic name because values can differ between platforms or releases.
  """

  FOUND: int
  """
  Declared as `FOUND = 302`. Use the symbolic name because values can differ between platforms or releases.
  """

  SEE_OTHER: int
  """
  Declared as `SEE_OTHER = 303`. Use the symbolic name because values can differ between platforms or releases.
  """

  NOT_MODIFIED: int
  """
  Declared as `NOT_MODIFIED = 304`. Use the symbolic name because values can differ between platforms or releases.
  """

  USE_PROXY: int
  """
  Declared as `USE_PROXY = 305`. Use the symbolic name because values can differ between platforms or releases.
  """

  TEMPORARY_REDIRECT: int
  """
  Declared as `TEMPORARY_REDIRECT = 307`. Use the symbolic name because values can differ between platforms or releases.
  """

  PERMANENT_REDIRECT: int
  """
  Declared as `PERMANENT_REDIRECT = 308`. Use the symbolic name because values can differ between platforms or releases.
  """

  BAD_REQUEST: int
  """
  Declared as `BAD_REQUEST = 400`. Use the symbolic name because values can differ between platforms or releases.
  """

  UNAUTHORIZED: int
  """
  Declared as `UNAUTHORIZED = 401`. Use the symbolic name because values can differ between platforms or releases.
  """

  PAYMENT_REQUIRED: int
  """
  Declared as `PAYMENT_REQUIRED = 402`. Use the symbolic name because values can differ between platforms or releases.
  """

  FORBIDDEN: int
  """
  Declared as `FORBIDDEN = 403`. Use the symbolic name because values can differ between platforms or releases.
  """

  NOT_FOUND: int
  """
  Declared as `NOT_FOUND = 404`. Use the symbolic name because values can differ between platforms or releases.
  """

  METHOD_NOT_ALLOWED: int
  """
  Declared as `METHOD_NOT_ALLOWED = 405`. Use the symbolic name because values can differ between platforms or releases.
  """

  NOT_ACCEPTABLE: int
  """
  Declared as `NOT_ACCEPTABLE = 406`. Use the symbolic name because values can differ between platforms or releases.
  """

  PROXY_AUTHENTICATION_REQUIRED: int
  """
  Declared as `PROXY_AUTHENTICATION_REQUIRED = 407`. Use the symbolic name because values can differ between platforms or releases.
  """

  REQUEST_TIMEOUT: int
  """
  Declared as `REQUEST_TIMEOUT = 408`. Use the symbolic name because values can differ between platforms or releases.
  """

  CONFLICT: int
  """
  Declared as `CONFLICT = 409`. Use the symbolic name because values can differ between platforms or releases.
  """

  GONE: int
  """
  Declared as `GONE = 410`. Use the symbolic name because values can differ between platforms or releases.
  """

  LENGTH_REQUIRED: int
  """
  Declared as `LENGTH_REQUIRED = 411`. Use the symbolic name because values can differ between platforms or releases.
  """

  PRECONDITION_FAILED: int
  """
  Declared as `PRECONDITION_FAILED = 412`. Use the symbolic name because values can differ between platforms or releases.
  """

  CONTENT_TOO_LARGE: int
  """
  Declared as `CONTENT_TOO_LARGE = 413`. Use the symbolic name because values can differ between platforms or releases.
  """

  REQUEST_ENTITY_TOO_LARGE: int
  """
  Declared as `REQUEST_ENTITY_TOO_LARGE = 413`. Use the symbolic name because values can differ between platforms or releases.
  """

  URI_TOO_LONG: int
  """
  Declared as `URI_TOO_LONG = 414`. Use the symbolic name because values can differ between platforms or releases.
  """

  REQUEST_URI_TOO_LONG: int
  """
  Declared as `REQUEST_URI_TOO_LONG = 414`. Use the symbolic name because values can differ between platforms or releases.
  """

  UNSUPPORTED_MEDIA_TYPE: int
  """
  Declared as `UNSUPPORTED_MEDIA_TYPE = 415`. Use the symbolic name because values can differ between platforms or releases.
  """

  RANGE_NOT_SATISFIABLE: int
  """
  Declared as `RANGE_NOT_SATISFIABLE = 416`. Use the symbolic name because values can differ between platforms or releases.
  """

  REQUESTED_RANGE_NOT_SATISFIABLE: int
  """
  Declared as `REQUESTED_RANGE_NOT_SATISFIABLE = 416`. Use the symbolic name because values can differ between platforms or releases.
  """

  EXPECTATION_FAILED: int
  """
  Declared as `EXPECTATION_FAILED = 417`. Use the symbolic name because values can differ between platforms or releases.
  """

  IM_A_TEAPOT: int
  """
  Declared as `IM_A_TEAPOT = 418`. Use the symbolic name because values can differ between platforms or releases.
  """

  MISDIRECTED_REQUEST: int
  """
  Declared as `MISDIRECTED_REQUEST = 421`. Use the symbolic name because values can differ between platforms or releases.
  """

  UNPROCESSABLE_CONTENT: int
  """
  Declared as `UNPROCESSABLE_CONTENT = 422`. Use the symbolic name because values can differ between platforms or releases.
  """

  UNPROCESSABLE_ENTITY: int
  """
  Declared as `UNPROCESSABLE_ENTITY = 422`. Use the symbolic name because values can differ between platforms or releases.
  """

  LOCKED: int
  """
  Declared as `LOCKED = 423`. Use the symbolic name because values can differ between platforms or releases.
  """

  FAILED_DEPENDENCY: int
  """
  Declared as `FAILED_DEPENDENCY = 424`. Use the symbolic name because values can differ between platforms or releases.
  """

  TOO_EARLY: int
  """
  Declared as `TOO_EARLY = 425`. Use the symbolic name because values can differ between platforms or releases.
  """

  UPGRADE_REQUIRED: int
  """
  Declared as `UPGRADE_REQUIRED = 426`. Use the symbolic name because values can differ between platforms or releases.
  """

  PRECONDITION_REQUIRED: int
  """
  Declared as `PRECONDITION_REQUIRED = 428`. Use the symbolic name because values can differ between platforms or releases.
  """

  TOO_MANY_REQUESTS: int
  """
  Declared as `TOO_MANY_REQUESTS = 429`. Use the symbolic name because values can differ between platforms or releases.
  """

  REQUEST_HEADER_FIELDS_TOO_LARGE: int
  """
  Declared as `REQUEST_HEADER_FIELDS_TOO_LARGE = 431`. Use the symbolic name because values can differ between platforms or releases.
  """

  UNAVAILABLE_FOR_LEGAL_REASONS: int
  """
  Declared as `UNAVAILABLE_FOR_LEGAL_REASONS = 451`. Use the symbolic name because values can differ between platforms or releases.
  """

  INTERNAL_SERVER_ERROR: int
  """
  Declared as `INTERNAL_SERVER_ERROR = 500`. Use the symbolic name because values can differ between platforms or releases.
  """

  NOT_IMPLEMENTED: int
  """
  Declared as `NOT_IMPLEMENTED = 501`. Use the symbolic name because values can differ between platforms or releases.
  """

  BAD_GATEWAY: int
  """
  Declared as `BAD_GATEWAY = 502`. Use the symbolic name because values can differ between platforms or releases.
  """

  SERVICE_UNAVAILABLE: int
  """
  Declared as `SERVICE_UNAVAILABLE = 503`. Use the symbolic name because values can differ between platforms or releases.
  """

  GATEWAY_TIMEOUT: int
  """
  Declared as `GATEWAY_TIMEOUT = 504`. Use the symbolic name because values can differ between platforms or releases.
  """

  HTTP_VERSION_NOT_SUPPORTED: int
  """
  Declared as `HTTP_VERSION_NOT_SUPPORTED = 505`. Use the symbolic name because values can differ between platforms or releases.
  """

  VARIANT_ALSO_NEGOTIATES: int
  """
  Declared as `VARIANT_ALSO_NEGOTIATES = 506`. Use the symbolic name because values can differ between platforms or releases.
  """

  INSUFFICIENT_STORAGE: int
  """
  Declared as `INSUFFICIENT_STORAGE = 507`. Use the symbolic name because values can differ between platforms or releases.
  """

  LOOP_DETECTED: int
  """
  Declared as `LOOP_DETECTED = 508`. Use the symbolic name because values can differ between platforms or releases.
  """

  NOT_EXTENDED: int
  """
  Declared as `NOT_EXTENDED = 510`. Use the symbolic name because values can differ between platforms or releases.
  """

  NETWORK_AUTHENTICATION_REQUIRED: int
  """
  Declared as `NETWORK_AUTHENTICATION_REQUIRED = 511`. Use the symbolic name because values can differ between platforms or releases.
  """

  is_informational: bool
  """
  Returns `100 <= self <= 199`.
  """

  is_success: bool
  """
  Returns `200 <= self <= 299`.
  """

  is_redirection: bool
  """
  Returns `300 <= self <= 399`.
  """

  is_client_error: bool
  """
  Returns `400 <= self <= 499`.
  """

  is_server_error: bool
  """
  Returns `500 <= self <= 599`.
  """

class HTTPMethod(StrEnum):
  """
  HTTP methods and descriptions
  """

  description: str
  """
  Description exposed by `HTTPMethod`. Read it from the instance as `obj.description`.
  """

  CONNECT: str
  """
  Declared as `CONNECT = 'CONNECT'`. Use the symbolic name because values can differ between platforms or releases.
  """

  DELETE: str
  """
  Declared as `DELETE = 'DELETE'`. Use the symbolic name because values can differ between platforms or releases.
  """

  GET: str
  """
  Declared as `GET = 'GET'`. Use the symbolic name because values can differ between platforms or releases.
  """

  HEAD: str
  """
  Declared as `HEAD = 'HEAD'`. Use the symbolic name because values can differ between platforms or releases.
  """

  OPTIONS: str
  """
  Declared as `OPTIONS = 'OPTIONS'`. Use the symbolic name because values can differ between platforms or releases.
  """

  PATCH: str
  """
  Declared as `PATCH = 'PATCH'`. Use the symbolic name because values can differ between platforms or releases.
  """

  POST: str
  """
  Declared as `POST = 'POST'`. Use the symbolic name because values can differ between platforms or releases.
  """

  PUT: str
  """
  Declared as `PUT = 'PUT'`. Use the symbolic name because values can differ between platforms or releases.
  """

  TRACE: str
  """
  Declared as `TRACE = 'TRACE'`. Use the symbolic name because values can differ between platforms or releases.
  """
