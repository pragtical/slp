/**
 * The `SanitizerConfig` dictionary of the HTML Sanitizer API specifies what elements, attributes, comments, and processing instructions are allowed or should be removed when inserting strings of HTML into an `Element` or `ShadowRoot`, or when parsing an HTML string into a `Document`.
 *
 * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/SanitizerConfig)
 */
declare class SanitizerConfig {

  /**
   * An array indicating the attributes to allow when sanitizing HTML.
   */
  attributes: SanitizerAttribute[];

  /**
   * `true` if comments are allowed, and `false` if they are to be removed.
   */
  comments: boolean;

  /**
   * `true` if all `data-*` attributes will be allowed (in which case `data-*` attributes must not be listed in the `attributes` array).
   */
  dataAttributes: boolean;

  /**
   * An array indicating the elements to allow when sanitizing HTML, optionally also specifying their allowed or removed attributes.
   */
  elements: SanitizerElementWithAttributes[];

  /**
   * An array indicating the attributes to remove from elements when sanitizing HTML.
   */
  removeAttributes: SanitizerAttribute[];

  /**
   * An array indicating the elements to remove when sanitizing HTML.
   */
  removeElements: SanitizerElement[];

  /**
   * An array indicating the elements to replace with their content when sanitizing HTML.
   */
  replaceWithChildrenElements: SanitizerElement[];
}
