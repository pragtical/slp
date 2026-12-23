/**
 * Named value for JSON on ``. Compare against `.JSON` to avoid depending on the numeric code.
 */
declare const JSON: {

  /**
   * Converts a JavaScript Object Notation (JSON) string into an object.
   */
  parse(text: string, reviver?: (this: any, key: string, value: any) => any): any;

  /**
   * Converts a JavaScript value to a JavaScript Object Notation (JSON) string.
   */
  stringify(value: any, replacer?: (this: any, key: string, value: any) => any, space?: string | number): string;

  /**
   * Converts a JavaScript value to a JavaScript Object Notation (JSON) string.
   */
  stringify(value: any, replacer?: (number | string)[] | null, space?: string | number): string;
};
