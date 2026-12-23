/**
 * The **`MutationObserver`** interface provides the ability to watch for changes being made to the DOM tree. It is designed as a replacement for the older Mutation Events feature, which was part of the DOM3 Events specification.
 */
declare class MutationObserver {

  /**
   * The MutationObserver method **`disconnect()`** tells the observer to stop watching for mutations.
   */
  disconnect(): void;

  /**
   * The MutationObserver method **`observe()`** configures the MutationObserver callback to begin receiving notifications of changes to the DOM that match the given options.
   */
  observe(target: Node, options?: MutationObserverInit): void;

  /**
   * The MutationObserver method **`takeRecords()`** returns a list of all matching DOM changes that have been detected but not yet processed by the observer's callback function, leaving the mutation queue empty.
   */
  takeRecords(): MutationRecord[];

  /**
   * Prototype shared by instances of `MutationObserver`. Use it to inspect the instance API.
   */
  static prototype: MutationObserver;

  /**
   * Construct an instance with `new MutationObserver(callback)`.
   *
   * The **`MutationObserver`** interface provides the ability to watch for changes being made to the DOM tree. It is designed as a replacement for the older Mutation Events feature, which was part of the DOM3 Events specification.
   */
  constructor(callback: MutationCallback);
}
