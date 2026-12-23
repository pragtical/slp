/**
 * The **`HTMLTableElement`** interface provides special properties and methods (beyond the regular HTMLElement object interface it also has available to it by inheritance) for manipulating the layout and presentation of tables in an HTML document.
 */
declare class HTMLTableElement extends HTMLElement {

  /**
   * The **`HTMLTableElement.align`** property represents the alignment of the table.
   */
  align: string;

  /**
   * The bgcolor property of the HTMLTableElement represents the background color of the table.
   */
  bgColor: string;

  /**
   * The **`HTMLTableElement.border`** property represents the border width of the <table> element.
   */
  border: string;

  /**
   * The **`HTMLTableElement.caption`** property represents the table caption. If no caption element is associated with the table, this property is null.
   */
  caption: HTMLTableCaptionElement | null;

  /**
   * The **`HTMLTableElement.cellPadding`** property represents the padding around the individual cells of the table.
   */
  cellPadding: string;

  /**
   * While you should instead use the CSS border-spacing property, the obsolete HTMLTableElement interface's **`cellSpacing`** property represents the spacing around the individual <th> and <td> elements representing a table's cells. Any two cells are separated by the sum of the cellSpacing of each of the two cells.
   */
  cellSpacing: string;

  /**
   * The HTMLTableElement interface's **`frame`** property is a string that indicates which of the table's exterior borders should be drawn.
   */
  frame: string;

  /**
   * The read-only HTMLTableElement property **`rows`** returns a live HTMLCollection of all the rows in the table, including the rows contained within any <thead>, <tfoot>, and <tbody> elements.
   */
  rows: HTMLCollectionOf<HTMLTableRowElement>;

  /**
   * The **`HTMLTableElement.rules`** property indicates which cell borders to render in the table.
   */
  rules: string;

  /**
   * The **`HTMLTableElement.summary`** property represents the table description.
   */
  summary: string;

  /**
   * The **`HTMLTableElement.tBodies`** read-only property returns a live HTMLCollection of the bodies in a <table>.
   */
  tBodies: HTMLCollectionOf<HTMLTableSectionElement>;

  /**
   * The **`HTMLTableElement.tFoot`** property represents the <tfoot> element of a <table>. Its value will be null if there is no such element.
   */
  tFoot: HTMLTableSectionElement | null;

  /**
   * The **`HTMLTableElement.tHead`** represents the <thead> element of a <table>. Its value will be null if there is no such element.
   */
  tHead: HTMLTableSectionElement | null;

  /**
   * The **`HTMLTableElement.width`** property represents the desired width of the table.
   */
  width: string;

  /**
   * The **`HTMLTableElement.createCaption()`** method returns the <caption> element associated with a given <table>. If no <caption> element exists on the table, this method creates it, and then returns it.
   */
  createCaption(): HTMLTableCaptionElement;

  /**
   * The **`createTBody()`** method of HTMLTableElement objects creates and returns a new <tbody> element associated with a given <table>.
   */
  createTBody(): HTMLTableSectionElement;

  /**
   * The **`createTFoot()`** method of HTMLTableElement objects returns the <tfoot> element associated with a given <table>. If no footer exists in the table, this method creates it, and then returns it.
   */
  createTFoot(): HTMLTableSectionElement;

  /**
   * The **`createTHead()`** method of HTMLTableElement objects returns the <thead> element associated with a given <table>. If no header exists in the table, this method creates it, and then returns it.
   */
  createTHead(): HTMLTableSectionElement;

  /**
   * The **`HTMLTableElement.deleteCaption()`** method removes the <caption> element from a given <table>. If there is no <caption> element associated with the table, this method does nothing.
   */
  deleteCaption(): void;

  /**
   * The **`HTMLTableElement.deleteRow()`** method removes a specific row (<tr>) from a given <table>.
   */
  deleteRow(index: number): void;

  /**
   * The **`HTMLTableElement.deleteTFoot()`** method removes the <tfoot> element from a given <table>.
   */
  deleteTFoot(): void;

  /**
   * The **`HTMLTableElement.deleteTHead()`** removes the <thead> element from a given <table>.
   */
  deleteTHead(): void;

  /**
   * The **`insertRow()`** method of the HTMLTableElement interface inserts a new row (<tr>) in a given <table>, and returns a reference to the new row.
   */
  insertRow(index?: number): HTMLTableRowElement;

  /**
   * Choose an event name from the target's event map. The listener receives that event's specific type. Keep its function reference for removal.
   */
  addEventListener(type: K, listener: (this: HTMLTableElement, ev: HTMLElementEventMap[K]) => any, options?: boolean | AddEventListenerOptions): void;

  /**
   * Register a handler for a named event, including custom events. Set `once: true` to unregister it after its first call.
   */
  addEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | AddEventListenerOptions): void;

  /**
   * Remove a typed listener for the selected event. Supply the original callback and the same capture setting.
   */
  removeEventListener(type: K, listener: (this: HTMLTableElement, ev: HTMLElementEventMap[K]) => any, options?: boolean | EventListenerOptions): void;

  /**
   * Detach the listener registered for this event name. The function reference and capture flag must match the original registration.
   */
  removeEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | EventListenerOptions): void;

  /**
   * Prototype shared by instances of `HTMLTableElement`. Use it to inspect the instance API.
   */
  static prototype: HTMLTableElement;

  /**
   * Construct an instance with `new HTMLTableElement()`.
   *
   * The **`HTMLTableElement`** interface provides special properties and methods (beyond the regular HTMLElement object interface it also has available to it by inheritance) for manipulating the layout and presentation of tables in an HTML document.
   */
  constructor();
}
