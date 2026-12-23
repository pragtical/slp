/**
 * Options for shadow root. Pass to `Element.attachShadow()`. Include `mode`.
 */
declare class ShadowRootInit {

  /**
   * Set the initial `clonable` value for `ShadowRoot`. The `clonable` read-only property of the `ShadowRoot` interface returns `true` if the shadow root is clonable, and `false` otherwise.
   */
  clonable: boolean;

  /**
   * Set the initial `customElementRegistry` value for `ShadowRoot`. The `customElementRegistry` read-only property of the `ShadowRoot` interface returns the `CustomElementRegistry` object associated with this shadow root, or `null` if one has not been set.
   */
  customElementRegistry: CustomElementRegistry | null;

  /**
   * Set the initial `delegatesFocus` value for `ShadowRoot`. The `delegatesFocus` read-only property of the `ShadowRoot` interface returns `true` if the shadow root delegates focus, and `false` otherwise.
   */
  delegatesFocus: boolean;

  /**
   * Set `mode: "open"` to expose the new root through `element.shadowRoot`. A closed root is accessible through the reference returned by `attachShadow()`.
   */
  mode: ShadowRootMode;

  /**
   * Set the initial `serializable` value for `ShadowRoot`. The `serializable` read-only property of the `ShadowRoot` interface returns `true` if the shadow root is serializable.
   */
  serializable: boolean;

  /**
   * Set the initial `slotAssignment` value for `ShadowRoot`. The read-only `slotAssignment` property of the `ShadowRoot` interface returns the _slot assignment mode_ for the shadow DOM tree. Nodes are either automatically assigned based on name matching (`named`) or manually assigned (`manual`).
   */
  slotAssignment: SlotAssignmentMode;
}
