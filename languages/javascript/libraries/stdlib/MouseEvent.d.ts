/**
 * The **`MouseEvent`** interface represents events that occur due to the user interacting with a pointing device (such as a mouse). Common events using this interface include click, dblclick, mouseup, mousedown.
 */
declare class MouseEvent extends UIEvent {

  /**
   * The **`MouseEvent.altKey`** read-only property is a boolean value that indicates whether the alt key was pressed or not when a given mouse event occurs.
   */
  altKey: boolean;

  /**
   * The **`MouseEvent.button`** read-only property indicates which button was pressed or released on the mouse to trigger the event.
   */
  button: number;

  /**
   * The **`MouseEvent.buttons`** read-only property indicates which buttons are pressed on the mouse (or other input device) when a mouse event is triggered.
   */
  buttons: number;

  /**
   * The **`clientX`** read-only property of the MouseEvent interface provides the horizontal coordinate within the application's viewport at which the event occurred (as opposed to the coordinate within the page).
   */
  clientX: number;

  /**
   * The **`clientY`** read-only property of the MouseEvent interface provides the vertical coordinate within the application's viewport at which the event occurred (as opposed to the coordinate within the page).
   */
  clientY: number;

  /**
   * The **`MouseEvent.ctrlKey`** read-only property is a boolean value that indicates whether the ctrl key was pressed or not when a given mouse event occurs.
   */
  ctrlKey: boolean;

  /**
   * The **`MouseEvent.layerX`** read-only property returns the horizontal coordinate of the event relative to the current layer.
   */
  layerX: number;

  /**
   * The **`MouseEvent.layerY`** read-only property returns the vertical coordinate of the event relative to the current layer.
   */
  layerY: number;

  /**
   * The **`MouseEvent.metaKey`** read-only property is a boolean value that indicates whether the meta key was pressed or not when a given mouse event occurs.
   */
  metaKey: boolean;

  /**
   * The **`movementX`** read-only property of the MouseEvent interface provides the difference in the X coordinate of the mouse (or pointer) between the given move event and the previous move event of the same type.
   */
  movementX: number;

  /**
   * The **`movementY`** read-only property of the MouseEvent interface provides the difference in the Y coordinate of the mouse (or pointer) between the given move event and the previous move event of the same type.
   */
  movementY: number;

  /**
   * The **`offsetX`** read-only property of the MouseEvent interface provides the offset in the X coordinate of the mouse pointer between that event and the padding edge of the target node.
   */
  offsetX: number;

  /**
   * The **`offsetY`** read-only property of the MouseEvent interface provides the offset in the Y coordinate of the mouse pointer between that event and the padding edge of the target node.
   */
  offsetY: number;

  /**
   * The **`pageX`** read-only property of the MouseEvent interface returns the X (horizontal) coordinate (in pixels) at which the mouse was clicked, relative to the left edge of the entire document. This includes any portion of the document not currently visible.
   */
  pageX: number;

  /**
   * The **`pageY`** read-only property of the MouseEvent interface returns the Y (vertical) coordinate (in pixels) at which the mouse was clicked, relative to the top edge of the entire document. This includes any portion of the document not currently visible.
   */
  pageY: number;

  /**
   * The **`MouseEvent.relatedTarget`** read-only property is the secondary target for the mouse event, if there is one.
   */
  relatedTarget: EventTarget | null;

  /**
   * The **`screenX`** read-only property of the MouseEvent interface provides the horizontal coordinate (offset) of the mouse pointer in screen coordinates.
   */
  screenX: number;

  /**
   * The **`screenY`** read-only property of the MouseEvent interface provides the vertical coordinate (offset) of the mouse pointer in screen coordinates.
   */
  screenY: number;

  /**
   * The **`MouseEvent.shiftKey`** read-only property is a boolean value that indicates whether the shift key was pressed or not when a given mouse event occurs.
   */
  shiftKey: boolean;

  /**
   * The **`MouseEvent.x`** property is an alias for the MouseEvent.clientX property.
   */
  x: number;

  /**
   * The **`MouseEvent.y`** property is an alias for the MouseEvent.clientY property.
   */
  y: number;

  /**
   * The **`MouseEvent.getModifierState()`** method returns the current state of the specified modifier key: true if the modifier is active (i.e., the modifier key is pressed or locked), otherwise, false.
   */
  getModifierState(keyArg: string): boolean;

  /**
   * The **`MouseEvent.initMouseEvent()`** method initializes the value of a mouse event once it's been created (normally using the Document.createEvent() method).
   */
  initMouseEvent(typeArg: string, canBubbleArg: boolean, cancelableArg: boolean, viewArg: Window, detailArg: number, screenXArg: number, screenYArg: number, clientXArg: number, clientYArg: number, ctrlKeyArg: boolean, altKeyArg: boolean, shiftKeyArg: boolean, metaKeyArg: boolean, buttonArg: number, relatedTargetArg: EventTarget | null): void;

  /**
   * Prototype shared by instances of `MouseEvent`. Use it to inspect the instance API.
   */
  static prototype: MouseEvent;

  /**
   * Construct an instance with `new MouseEvent(type, eventInitDict)`.
   *
   * The **`MouseEvent`** interface represents events that occur due to the user interacting with a pointing device (such as a mouse). Common events using this interface include click, dblclick, mouseup, mousedown.
   */
  constructor(type: string, eventInitDict?: MouseEventInit);
}
