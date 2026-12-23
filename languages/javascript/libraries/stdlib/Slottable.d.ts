/**
 * Slottable interface. Members include `assignedSlot`.
 */
declare class Slottable {

  /**
   * The `assignedSlot` read-only property of the `Element` interface returns an `HTMLSlotElement` representing the `slot` element the node is inserted in.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Element/assignedSlot)
   */
  assignedSlot: HTMLSlotElement | null;
}
