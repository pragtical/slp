/**
 * The **`DOMException`** interface represents an abnormal event (called an exception) that occurs as a result of calling a method or accessing a property of a web API. This is how error conditions are described in web APIs.
 */
declare class DOMException extends Error {

  /**
   * The **`code`** read-only property of the DOMException interface returns one of the legacy error code constants, or 0 if none match.
   */
  code: number;

  /**
   * The **`message`** read-only property of the DOMException interface returns a string representing a message or description associated with the given error name.
   */
  message: string;

  /**
   * The **`name`** read-only property of the DOMException interface returns a string that contains one of the strings associated with an error name.
   */
  name: string;

  /**
   * Legacy numeric code for index size errors. Prefer checking the exception’s `name` when handling DOM failures.
   */
  INDEX_SIZE_ERR: 1;

  /**
   * Legacy numeric code for domstring size errors. Prefer checking the exception’s `name` when handling DOM failures.
   */
  DOMSTRING_SIZE_ERR: 2;

  /**
   * Legacy numeric code for hierarchy request errors. Prefer checking the exception’s `name` when handling DOM failures.
   */
  HIERARCHY_REQUEST_ERR: 3;

  /**
   * Legacy numeric code for wrong document errors. Prefer checking the exception’s `name` when handling DOM failures.
   */
  WRONG_DOCUMENT_ERR: 4;

  /**
   * Legacy numeric code for invalid character errors. Prefer checking the exception’s `name` when handling DOM failures.
   */
  INVALID_CHARACTER_ERR: 5;

  /**
   * Legacy numeric code for no data allowed errors. Prefer checking the exception’s `name` when handling DOM failures.
   */
  NO_DATA_ALLOWED_ERR: 6;

  /**
   * Legacy numeric code for no modification allowed errors. Prefer checking the exception’s `name` when handling DOM failures.
   */
  NO_MODIFICATION_ALLOWED_ERR: 7;

  /**
   * Legacy numeric code for not found errors. Prefer checking the exception’s `name` when handling DOM failures.
   */
  NOT_FOUND_ERR: 8;

  /**
   * Legacy numeric code for not supported errors. Prefer checking the exception’s `name` when handling DOM failures.
   */
  NOT_SUPPORTED_ERR: 9;

  /**
   * Legacy numeric code for inuse attribute errors. Prefer checking the exception’s `name` when handling DOM failures.
   */
  INUSE_ATTRIBUTE_ERR: 10;

  /**
   * Legacy numeric code for invalid state errors. Prefer checking the exception’s `name` when handling DOM failures.
   */
  INVALID_STATE_ERR: 11;

  /**
   * Legacy numeric code for syntax errors. Prefer checking the exception’s `name` when handling DOM failures.
   */
  SYNTAX_ERR: 12;

  /**
   * Legacy numeric code for invalid modification errors. Prefer checking the exception’s `name` when handling DOM failures.
   */
  INVALID_MODIFICATION_ERR: 13;

  /**
   * Legacy numeric code for namespace errors. Prefer checking the exception’s `name` when handling DOM failures.
   */
  NAMESPACE_ERR: 14;

  /**
   * Legacy numeric code for invalid access errors. Prefer checking the exception’s `name` when handling DOM failures.
   */
  INVALID_ACCESS_ERR: 15;

  /**
   * Legacy numeric code for validation errors. Prefer checking the exception’s `name` when handling DOM failures.
   */
  VALIDATION_ERR: 16;

  /**
   * Legacy numeric code for type mismatch errors. Prefer checking the exception’s `name` when handling DOM failures.
   */
  TYPE_MISMATCH_ERR: 17;

  /**
   * Legacy numeric code for security errors. Prefer checking the exception’s `name` when handling DOM failures.
   */
  SECURITY_ERR: 18;

  /**
   * Legacy numeric code for network errors. Prefer checking the exception’s `name` when handling DOM failures.
   */
  NETWORK_ERR: 19;

  /**
   * Legacy numeric code for abort errors. Prefer checking the exception’s `name` when handling DOM failures.
   */
  ABORT_ERR: 20;

  /**
   * Legacy numeric code for URL mismatch errors. Prefer checking the exception’s `name` when handling DOM failures.
   */
  URL_MISMATCH_ERR: 21;

  /**
   * Legacy numeric code for quota exceeded errors. Prefer checking the exception’s `name` when handling DOM failures.
   */
  QUOTA_EXCEEDED_ERR: 22;

  /**
   * Legacy numeric code for timeout errors. Prefer checking the exception’s `name` when handling DOM failures.
   */
  TIMEOUT_ERR: 23;

  /**
   * Legacy numeric code for invalid node type errors. Prefer checking the exception’s `name` when handling DOM failures.
   */
  INVALID_NODE_TYPE_ERR: 24;

  /**
   * Legacy numeric code for data clone errors. Prefer checking the exception’s `name` when handling DOM failures.
   */
  DATA_CLONE_ERR: 25;

  /**
   * Prototype shared by instances of `DOMException`. Use it to inspect the instance API.
   */
  static prototype: DOMException;

  /**
   * Construct an instance with `new DOMException(message, name)`.
   *
   * The **`DOMException`** interface represents an abnormal event (called an exception) that occurs as a result of calling a method or accessing a property of a web API. This is how error conditions are described in web APIs.
   */
  constructor(message?: string, name?: string);

  /**
   * Legacy numeric code for index size errors. Prefer checking the exception’s `name` when handling DOM failures.
   */
  static INDEX_SIZE_ERR: 1;

  /**
   * Legacy numeric code for domstring size errors. Prefer checking the exception’s `name` when handling DOM failures.
   */
  static DOMSTRING_SIZE_ERR: 2;

  /**
   * Legacy numeric code for hierarchy request errors. Prefer checking the exception’s `name` when handling DOM failures.
   */
  static HIERARCHY_REQUEST_ERR: 3;

  /**
   * Legacy numeric code for wrong document errors. Prefer checking the exception’s `name` when handling DOM failures.
   */
  static WRONG_DOCUMENT_ERR: 4;

  /**
   * Legacy numeric code for invalid character errors. Prefer checking the exception’s `name` when handling DOM failures.
   */
  static INVALID_CHARACTER_ERR: 5;

  /**
   * Legacy numeric code for no data allowed errors. Prefer checking the exception’s `name` when handling DOM failures.
   */
  static NO_DATA_ALLOWED_ERR: 6;

  /**
   * Legacy numeric code for no modification allowed errors. Prefer checking the exception’s `name` when handling DOM failures.
   */
  static NO_MODIFICATION_ALLOWED_ERR: 7;

  /**
   * Legacy numeric code for not found errors. Prefer checking the exception’s `name` when handling DOM failures.
   */
  static NOT_FOUND_ERR: 8;

  /**
   * Legacy numeric code for not supported errors. Prefer checking the exception’s `name` when handling DOM failures.
   */
  static NOT_SUPPORTED_ERR: 9;

  /**
   * Legacy numeric code for inuse attribute errors. Prefer checking the exception’s `name` when handling DOM failures.
   */
  static INUSE_ATTRIBUTE_ERR: 10;

  /**
   * Legacy numeric code for invalid state errors. Prefer checking the exception’s `name` when handling DOM failures.
   */
  static INVALID_STATE_ERR: 11;

  /**
   * Legacy numeric code for syntax errors. Prefer checking the exception’s `name` when handling DOM failures.
   */
  static SYNTAX_ERR: 12;

  /**
   * Legacy numeric code for invalid modification errors. Prefer checking the exception’s `name` when handling DOM failures.
   */
  static INVALID_MODIFICATION_ERR: 13;

  /**
   * Legacy numeric code for namespace errors. Prefer checking the exception’s `name` when handling DOM failures.
   */
  static NAMESPACE_ERR: 14;

  /**
   * Legacy numeric code for invalid access errors. Prefer checking the exception’s `name` when handling DOM failures.
   */
  static INVALID_ACCESS_ERR: 15;

  /**
   * Legacy numeric code for validation errors. Prefer checking the exception’s `name` when handling DOM failures.
   */
  static VALIDATION_ERR: 16;

  /**
   * Legacy numeric code for type mismatch errors. Prefer checking the exception’s `name` when handling DOM failures.
   */
  static TYPE_MISMATCH_ERR: 17;

  /**
   * Legacy numeric code for security errors. Prefer checking the exception’s `name` when handling DOM failures.
   */
  static SECURITY_ERR: 18;

  /**
   * Legacy numeric code for network errors. Prefer checking the exception’s `name` when handling DOM failures.
   */
  static NETWORK_ERR: 19;

  /**
   * Legacy numeric code for abort errors. Prefer checking the exception’s `name` when handling DOM failures.
   */
  static ABORT_ERR: 20;

  /**
   * Legacy numeric code for URL mismatch errors. Prefer checking the exception’s `name` when handling DOM failures.
   */
  static URL_MISMATCH_ERR: 21;

  /**
   * Legacy numeric code for quota exceeded errors. Prefer checking the exception’s `name` when handling DOM failures.
   */
  static QUOTA_EXCEEDED_ERR: 22;

  /**
   * Legacy numeric code for timeout errors. Prefer checking the exception’s `name` when handling DOM failures.
   */
  static TIMEOUT_ERR: 23;

  /**
   * Legacy numeric code for invalid node type errors. Prefer checking the exception’s `name` when handling DOM failures.
   */
  static INVALID_NODE_TYPE_ERR: 24;

  /**
   * Legacy numeric code for data clone errors. Prefer checking the exception’s `name` when handling DOM failures.
   */
  static DATA_CLONE_ERR: 25;
}
