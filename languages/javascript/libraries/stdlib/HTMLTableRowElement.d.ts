/**
 * The **`HTMLTableRowElement`** interface provides special properties and methods (beyond the HTMLElement interface it also has available to it by inheritance) for manipulating the layout and presentation of rows in an HTML table.
 */
declare class HTMLTableRowElement extends HTMLElement {

  /**
   * The **`align`** property of the HTMLTableRowElement interface is a string indicating how to horizontally align text in the <tr> table row. Individual cells can override it.
   */
  align: string;

  /**
   * The **`HTMLTableRowElement.bgColor`** property is used to set the background color of a row or retrieve the value of the obsolete bgColor attribute, if present.
   */
  bgColor: string;

  /**
   * The **`cells`** read-only property of the HTMLTableRowElement interface returns a live HTMLCollection containing the cells in the row. The HTMLCollection is live and is automatically updated when cells are added or removed.
   */
  cells: HTMLCollectionOf<HTMLTableCellElement>;

  /**
   * The **`ch`** property of the HTMLTableRowElement interface does nothing. It reflects the char attribute of the <tr> element.
   */
  ch: string;

  /**
   * The **`chOff`** property of the HTMLTableRowElement interface does nothing. It reflects the charoff attribute of the <tr> element.
   */
  chOff: string;

  /**
   * The **`rowIndex`** read-only property of the HTMLTableRowElement interface represents the position of a row within the whole <table>.
   */
  rowIndex: number;

  /**
   * The **`sectionRowIndex`** read-only property of the HTMLTableRowElement interface represents the position of a row within the current section (<thead>, <tbody>, or <tfoot>).
   */
  sectionRowIndex: number;

  /**
   * The **`vAlign`** property of the HTMLTableRowElement interface is a string indicating how to vertically align text in a <tr> table row. Individual cells can override it.
   */
  vAlign: string;

  /**
   * The **`deleteCell()`** method of the HTMLTableRowElement interface removes a specific row cell from a given <tr>.
   */
  deleteCell(index: number): void;

  /**
   * The **`insertCell()`** method of the HTMLTableRowElement interface inserts a new cell (<td>) into a table row (<tr>) and returns a reference to the cell.
   */
  insertCell(index?: number): HTMLTableCellElement;

  /**
   * Choose an event name from the target's event map. The listener receives that event's specific type. Keep its function reference for removal.
   */
  addEventListener(type: K, listener: (this: HTMLTableRowElement, ev: HTMLElementEventMap[K]) => any, options?: boolean | AddEventListenerOptions): void;

  /**
   * Register a handler for a named event, including custom events. Set `once: true` to unregister it after its first call.
   */
  addEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | AddEventListenerOptions): void;

  /**
   * Remove a typed listener for the selected event. Supply the original callback and the same capture setting.
   */
  removeEventListener(type: K, listener: (this: HTMLTableRowElement, ev: HTMLElementEventMap[K]) => any, options?: boolean | EventListenerOptions): void;

  /**
   * Detach the listener registered for this event name. The function reference and capture flag must match the original registration.
   */
  removeEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | EventListenerOptions): void;

  /**
   * Prototype shared by instances of `HTMLTableRowElement`. Use it to inspect the instance API.
   */
  static prototype: HTMLTableRowElement;

  /**
   * Construct an instance with `new HTMLTableRowElement()`.
   *
   * The **`HTMLTableRowElement`** interface provides special properties and methods (beyond the HTMLElement interface it also has available to it by inheritance) for manipulating the layout and presentation of rows in an HTML table.
   */
  constructor();
}
