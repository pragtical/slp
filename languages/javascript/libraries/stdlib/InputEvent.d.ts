/**
 * The **`InputEvent`** interface represents an event notifying the user of editable content changes.
 */
declare class InputEvent extends UIEvent {

  /**
   * The **`data`** read-only property of the InputEvent interface returns a string with inserted characters. This may be an empty string if the change doesn't insert text, such as when characters are deleted.
   */
  data: string | null;

  /**
   * The **`dataTransfer`** read-only property of the InputEvent interface returns a DataTransfer object containing information about richtext or plaintext data being added to or removed from editable content.
   */
  dataTransfer: DataTransfer | null;

  /**
   * The **`inputType`** read-only property of the InputEvent interface returns the type of change made to editable content. Possible changes include for example inserting, deleting, and formatting text.
   */
  inputType: string;

  /**
   * The **`InputEvent.isComposing`** read-only property returns a boolean value indicating if the event is fired after compositionstart and before compositionend.
   */
  isComposing: boolean;

  /**
   * The **`getTargetRanges()`** method of the InputEvent interface returns an array of StaticRange objects that will be affected by a change to the DOM if the input event is not canceled.
   */
  getTargetRanges(): StaticRange[];

  /**
   * Prototype shared by instances of `InputEvent`. Use it to inspect the instance API.
   */
  static prototype: InputEvent;

  /**
   * Construct an instance with `new InputEvent(type, eventInitDict)`.
   *
   * The **`InputEvent`** interface represents an event notifying the user of editable content changes.
   */
  constructor(type: string, eventInitDict?: InputEventInit);
}
