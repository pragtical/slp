import http_curl.status

/**
 * 100 continue.
 * @type int
 * @readonly
 */
var CONTINUE

/**
 * 101 switching protocols.
 * @type int
 * @readonly
 */
var SWITCHING_PROTOCOLS

/**
 * 102 processing.
 * @type int
 * @readonly
 */
var PROCESSING

/**
 * 200 ok.
 * @type int
 * @readonly
 */
var OK

/**
 * 201 created.
 * @type int
 * @readonly
 */
var CREATED

/**
 * 202 accepted.
 * @type int
 * @readonly
 */
var ACCEPTED

/**
 * 203 non authoritative information.
 * @type int
 * @readonly
 */
var NON_AUTHORITATIVE_INFORMATION

/**
 * 204 no content.
 * @type int
 * @readonly
 */
var NO_CONTENT

/**
 * 205 reset content.
 * @type int
 * @readonly
 */
var RESET_CONTENT

/**
 * 206 partial content.
 * @type int
 * @readonly
 */
var PARTIAL_CONTENT

/**
 * 207 multi status.
 * @type int
 * @readonly
 */
var MULTI_STATUS

/**
 * 208 already reported.
 * @type int
 * @readonly
 */
var ALREADY_REPORTED

/**
 * 226 im used.
 * @type int
 * @readonly
 */
var IM_USED

/**
 * 300 multiple choices.
 * @type int
 * @readonly
 */
var MULTIPLE_CHOICES

/**
 * 301 moved permanently.
 * @type int
 * @readonly
 */
var MOVED_PERMANENTLY

/**
 * 302 found.
 * @type int
 * @readonly
 */
var FOUND

/**
 * 303 see other.
 * @type int
 * @readonly
 */
var SEE_OTHER

/**
 * 304 not modified.
 * @type int
 * @readonly
 */
var NOT_MODIFIED

/**
 * 305 use proxy.
 * @type int
 * @readonly
 */
var USE_PROXY

/**
 * 307 temporary redirect.
 * @type int
 * @readonly
 */
var TEMPORARY_REDIRECT

/**
 * 308 permanent redirect.
 * @type int
 * @readonly
 */
var PERMANENT_REDIRECT

/**
 * 400 bad request.
 * @type int
 * @readonly
 */
var BAD_REQUEST

/**
 * 401 unauthorized.
 * @type int
 * @readonly
 */
var UNAUTHORIZED

/**
 * 402 payment required.
 * @type int
 * @readonly
 */
var PAYMENT_REQUIRED

/**
 * 403 forbidden.
 * @type int
 * @readonly
 */
var FORBIDDEN

/**
 * 404 not found.
 * @type int
 * @readonly
 */
var NOT_FOUND

/**
 * 405 method not allowed.
 * @type int
 * @readonly
 */
var METHOD_NOT_ALLOWED

/**
 * 406 not acceptable.
 * @type int
 * @readonly
 */
var NOT_ACCEPTABLE

/**
 * 407 proxy authentication required.
 * @type int
 * @readonly
 */
var PROXY_AUTHENTICATION_REQUIRED

/**
 * 408 request timeout.
 * @type int
 * @readonly
 */
var REQUEST_TIMEOUT

/**
 * 409 conflict.
 * @type int
 * @readonly
 */
var CONFLICT

/**
 * 410 gone.
 * @type int
 * @readonly
 */
var GONE

/**
 * 411 length required.
 * @type int
 * @readonly
 */
var LENGTH_REQUIRED

/**
 * 412 precondition failed.
 * @type int
 * @readonly
 */
var PRECONDITION_FAILED

/**
 * 413 payload too large.
 * @type int
 * @readonly
 */
var PAYLOAD_TOO_LARGE

/**
 * 414 request uri too long.
 * @type int
 * @readonly
 */
var REQUEST_URI_TOO_LONG

/**
 * 415 unsupported media type.
 * @type int
 * @readonly
 */
var UNSUPPORTED_MEDIA_TYPE

/**
 * 416 requested range not satisfiable.
 * @type int
 * @readonly
 */
var REQUESTED_RANGE_NOT_SATISFIABLE

/**
 * 417 expectation failed.
 * @type int
 * @readonly
 */
var EXPECTATION_FAILED

/**
 * 418 teapot.
 * @type int
 * @readonly
 */
var TEAPOT

/**
 * 421 misdirected request.
 * @type int
 * @readonly
 */
var MISDIRECTED_REQUEST

/**
 * 422 unprocessable entity.
 * @type int
 * @readonly
 */
var UNPROCESSABLE_ENTITY

/**
 * 423 locked.
 * @type int
 * @readonly
 */
var LOCKED

/**
 * 424 failed dependency.
 * @type int
 * @readonly
 */
var FAILED_DEPENDENCY

/**
 * 426 upgrade required.
 * @type int
 * @readonly
 */
var UPGRADE_REQUIRED

/**
 * 428 precondition required.
 * @type int
 * @readonly
 */
var PRECONDITION_REQUIRED

/**
 * 429 too many requests.
 * @type int
 * @readonly
 */
var TOO_MANY_REQUESTS

/**
 * 431 request header fields too large.
 * @type int
 * @readonly
 */
var REQUEST_HEADER_FIELDS_TOO_LARGE

/**
 * 444 connection closed without response.
 * @type int
 * @readonly
 */
var CONNECTION_CLOSED_WITHOUT_RESPONSE

/**
 * 451 unavailable for legal reasons.
 * @type int
 * @readonly
 */
var UNAVAILABLE_FOR_LEGAL_REASONS

/**
 * 499 client closed request.
 * @type int
 * @readonly
 */
var CLIENT_CLOSED_REQUEST

/**
 * 500 internal server error.
 * @type int
 * @readonly
 */
var INTERNAL_SERVER_ERROR

/**
 * 501 not implemented.
 * @type int
 * @readonly
 */
var NOT_IMPLEMENTED

/**
 * 502 bad gateway.
 * @type int
 * @readonly
 */
var BAD_GATEWAY

/**
 * 503 service unavailable.
 * @type int
 * @readonly
 */
var SERVICE_UNAVAILABLE

/**
 * 504 gateway timeout.
 * @type int
 * @readonly
 */
var GATEWAY_TIMEOUT

/**
 * 505 http version not supported.
 * @type int
 * @readonly
 */
var HTTP_VERSION_NOT_SUPPORTED

/**
 * 506 variant also negotiates.
 * @type int
 * @readonly
 */
var VARIANT_ALSO_NEGOTIATES

/**
 * 507 insufficient storage.
 * @type int
 * @readonly
 */
var INSUFFICIENT_STORAGE

/**
 * 508 loop detected.
 * @type int
 * @readonly
 */
var LOOP_DETECTED

/**
 * 510 not extended.
 * @type int
 * @readonly
 */
var NOT_EXTENDED

/**
 * 511 network authentication required.
 * @type int
 * @readonly
 */
var NETWORK_AUTHENTICATION_REQUIRED

/**
 * 599 network connect timeout error.
 * @type int
 * @readonly
 */
var NETWORK_CONNECT_TIMEOUT_ERROR

/**
 * A map of status code to their string representation..
 * @type dictionary
 * @readonly
 */
var map
