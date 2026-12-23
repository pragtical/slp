/**
 * The **`HTMLTableCellElement`** interface provides special properties and methods (beyond the regular HTMLElement interface it also has available to it by inheritance) for manipulating the layout and presentation of table cells, either header cells (<th>) or data cells (<td>), in an HTML document.
 */
declare class HTMLTableCellElement extends HTMLElement {

  /**
   * The **`abbr`** property of the HTMLTableCellElement interface indicates an abbreviation associated with the cell. If the cell does not represent a header cell <th>, it is ignored.
   */
  abbr: string;

  /**
   * The **`align`** property of the HTMLTableCellElement interface is a string indicating how to horizontally align text in the <th> or <td> table cell.
   */
  align: string;

  /**
   * Reflects the `axis` setting for the legacy `<tablecell>` element. Prefer modern HTML and CSS for new documents.
   */
  axis: string;

  /**
   * The **`HTMLTableCellElement.bgColor`** property is used to set the background color of a cell or get the value of the obsolete bgColor attribute, if present.
   */
  bgColor: string;

  /**
   * The **`cellIndex`** read-only property of the HTMLTableCellElement interface represents the position of a cell within its row (<tr>). The first cell has an index of 0.
   */
  cellIndex: number;

  /**
   * The **`ch`** property of the HTMLTableCellElement interface does nothing. It reflects the char attribute of the cell element.
   */
  ch: string;

  /**
   * The **`chOff`** property of the HTMLTableCellElement interface does nothing. It reflects the charoff attribute of the cell element.
   */
  chOff: string;

  /**
   * The **`colSpan`** property of the HTMLTableCellElement interface represents the number of columns this cell must span; this lets the cell occupy space across multiple columns of the table. It reflects the colspan attribute.
   */
  colSpan: number;

  /**
   * The **`headers`** property of the HTMLTableCellElement interface contains a list of IDs of <th> elements that are headers for this specific cell.
   */
  headers: string;

  /**
   * A number, in media pixels, representing the height of the video frame (the visible decoded pixels, without aspect ratio adjustments).
   */
  height: string;

  /**
   * The **`noWrap`** property of the HTMLTableCellElement interface returns a Boolean value indicating if the text of the cell may be wrapped on several lines or not.
   */
  noWrap: boolean;

  /**
   * The **`rowSpan`** property of the HTMLTableCellElement interface represents the number of rows this cell must span; this lets the cell occupy space across multiple rows of the table. It reflects the rowspan attribute.
   */
  rowSpan: number;

  /**
   * The **`scope`** property of the HTMLTableCellElement interface indicates the scope of a <th> cell.
   */
  scope: string;

  /**
   * The **`vAlign`** property of the HTMLTableCellElement interface is a string indicating how to vertically align text in a <th> or <td> table cell.
   */
  vAlign: string;

  /**
   * A number, in media pixels, representing the width of the video frame (the visible decoded pixels, without aspect ratio adjustments).
   */
  width: string;

  /**
   * Choose an event name from the target's event map. The listener receives that event's specific type. Keep its function reference for removal.
   */
  addEventListener(type: K, listener: (this: HTMLTableCellElement, ev: HTMLElementEventMap[K]) => any, options?: boolean | AddEventListenerOptions): void;

  /**
   * Register a handler for a named event, including custom events. Set `once: true` to unregister it after its first call.
   */
  addEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | AddEventListenerOptions): void;

  /**
   * Remove a typed listener for the selected event. Supply the original callback and the same capture setting.
   */
  removeEventListener(type: K, listener: (this: HTMLTableCellElement, ev: HTMLElementEventMap[K]) => any, options?: boolean | EventListenerOptions): void;

  /**
   * Detach the listener registered for this event name. The function reference and capture flag must match the original registration.
   */
  removeEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | EventListenerOptions): void;

  /**
   * Prototype shared by instances of `HTMLTableCellElement`. Use it to inspect the instance API.
   */
  static prototype: HTMLTableCellElement;

  /**
   * Construct an instance with `new HTMLTableCellElement()`.
   *
   * The **`HTMLTableCellElement`** interface provides special properties and methods (beyond the regular HTMLElement interface it also has available to it by inheritance) for manipulating the layout and presentation of table cells, either header cells (<th>) or data cells (<td>), in an HTML document.
   */
  constructor();
}
