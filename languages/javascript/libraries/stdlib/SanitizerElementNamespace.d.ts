/**
 * Sanitizer element namespace interface. Members include `name` and `namespace`.
 */
declare class SanitizerElementNamespace {

  /**
   * Required name for `SanitizerElementNamespace`. Supply the field as `name: string`.
   */
  name: string;

  /**
   * A string containing the namespace of the element.
   */
  namespace: string | null;
}
