/**
 * The **`HTMLFormControlsCollection`** interface represents a collection of HTML form control elements, returned by the HTMLFormElement interface's elements property.
 */
declare class HTMLFormControlsCollection extends HTMLCollectionBase {

  /**
   * The **`HTMLFormControlsCollection.namedItem()`** method returns the RadioNodeList or the Element in the collection whose name or id match the specified name, or null if no node matches.
   */
  namedItem(name: string): RadioNodeList | Element | null;

  /**
   * Prototype shared by instances of `HTMLFormControlsCollection`. Use it to inspect the instance API.
   */
  static prototype: HTMLFormControlsCollection;

  /**
   * Construct an instance with `new HTMLFormControlsCollection()`.
   *
   * The **`HTMLFormControlsCollection`** interface represents a collection of HTML form control elements, returned by the HTMLFormElement interface's elements property.
   */
  constructor();
}
