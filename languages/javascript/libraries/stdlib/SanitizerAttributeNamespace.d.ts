/**
 * Sanitizer attribute namespace interface. Members include `name` and `namespace`.
 */
declare class SanitizerAttributeNamespace {

  /**
   * Required name for `SanitizerAttributeNamespace`. Supply the field as `name: string`.
   */
  name: string;

  /**
   * A string containing the namespace of the element.
   */
  namespace: string | null;
}
