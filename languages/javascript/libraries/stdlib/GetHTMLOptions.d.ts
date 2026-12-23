/**
 * Options for get HTML. Pass to `ShadowRoot.getHTML()` and `Element.getHTML()`. Supported fields include `serializableShadowRoots` and `shadowRoots`.
 */
declare class GetHTMLOptions {

  /**
   * A boolean value that specifies whether to include `serializable` shadow roots.
   */
  serializableShadowRoots: boolean;

  /**
   * An array of `ShadowRoot` objects to serialize.
   */
  shadowRoots: ShadowRoot[];
}
