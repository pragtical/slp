/**
 * Property definition interface. Members include `inherits`, `initialValue`, `name` and `syntax`.
 */
declare class PropertyDefinition {

  /**
   * Required inherits for `PropertyDefinition`. Supply the field as `inherits: boolean`.
   */
  inherits: boolean;

  /**
   * The initial value of the accumulator. If omitted, the first source value is used, and the reducer starts with the second source value. Supplying `undefined` explicitly counts as providing an initial value.
   */
  initialValue: string;

  /**
   * Required name for `PropertyDefinition`. Supply the field as `name: string`.
   */
  name: string;

  /**
   * Optional syntax for `PropertyDefinition`. Supply the field as `syntax: string`.
   */
  syntax: string;
}
