/**
 * URL pattern component result interface. Members include `groups` and `input`.
 */
declare class URLPatternComponentResult {

  /**
   * An object with properties for each match group in the URL part (if any), and the corresponding matched values in the inputs.
   */
  groups: Record<string, string | undefined>;

  /**
   * An object that has separate properties for defining the patterns used to match each part of a URL.
   */
  input: string;
}
