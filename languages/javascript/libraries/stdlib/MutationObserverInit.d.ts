/**
 * Pass an options object to `new MutationObserver()`. Pass to `MutationObserver.observe()`. Supported fields include `attributeFilter`, `attributeOldValue`, `attributes` and `characterData`.
 */
declare class MutationObserverInit {

  /**
   * Set to a list of attribute local names (without namespace) if not all attribute mutations need to be observed and attributes is true or omitted.
   */
  attributeFilter: string[];

  /**
   * Set to true if attributes is true or omitted and target's attribute value before the mutation needs to be recorded.
   */
  attributeOldValue: boolean;

  /**
   * Set to true if mutations to target's attributes are to be observed. Can be omitted if attributeOldValue or attributeFilter is specified.
   */
  attributes: boolean;

  /**
   * Set to true if mutations to target's data are to be observed. Can be omitted if characterDataOldValue is specified.
   */
  characterData: boolean;

  /**
   * Set to true if characterData is set to true or omitted and target's data before the mutation needs to be recorded.
   */
  characterDataOldValue: boolean;

  /**
   * Set to true if mutations to target's children are to be observed.
   */
  childList: boolean;

  /**
   * Set to true if mutations to not just target, but also target's descendants are to be observed.
   */
  subtree: boolean;
}
