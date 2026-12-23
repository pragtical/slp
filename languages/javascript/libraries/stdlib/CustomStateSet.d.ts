/**
 * The **`CustomStateSet`** interface of the Document Object Model stores a list of states for an autonomous custom element, and allows states to be added and removed from the set.
 */
declare class CustomStateSet extends Set {

  /**
   * Call the supplied function for each entry in iteration order. The callback's return value is ignored.
   */
  forEach(callbackfn: (value: string, key: string, parent: CustomStateSet) => void, thisArg?: any): void;

  /**
   * Prototype shared by instances of `CustomStateSet`. Use it to inspect the instance API.
   */
  static prototype: CustomStateSet;

  /**
   * Construct an instance with `new CustomStateSet()`.
   *
   * The **`CustomStateSet`** interface of the Document Object Model stores a list of states for an autonomous custom element, and allows states to be added and removed from the set.
   */
  constructor();
}
