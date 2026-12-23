/**
 * Extends `SanitizerElementNamespace` with sanitizer element namespace with attributes behavior. Members include `attributes` and `removeAttributes`.
 */
declare class SanitizerElementNamespaceWithAttributes extends SanitizerElementNamespace {

  /**
   * An array indicating the attributes to allow on this (allowed) element when sanitizing HTML.
   */
  attributes: SanitizerAttribute[];

  /**
   * An array indicating the attributes to remove on this (allowed) element when sanitizing HTML.
   */
  removeAttributes: SanitizerAttribute[];
}
