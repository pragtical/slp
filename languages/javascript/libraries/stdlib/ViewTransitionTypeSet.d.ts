/**
 * The **`ViewTransitionTypeSet`** interface of the View Transition API is a set-like object representing the types of an active view transition. This enables the types to be queried or modified on-the-fly during a transition.
 */
declare class ViewTransitionTypeSet extends Set {

  /**
   * Call the supplied function for each entry in iteration order. The callback's return value is ignored.
   */
  forEach(callbackfn: (value: string, key: string, parent: ViewTransitionTypeSet) => void, thisArg?: any): void;

  /**
   * Prototype shared by instances of `ViewTransitionTypeSet`. Use it to inspect the instance API.
   */
  static prototype: ViewTransitionTypeSet;

  /**
   * Construct an instance with `new ViewTransitionTypeSet()`.
   *
   * The **`ViewTransitionTypeSet`** interface of the View Transition API is a set-like object representing the types of an active view transition. This enables the types to be queried or modified on-the-fly during a transition.
   */
  constructor();
}
