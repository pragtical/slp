/**
 * Pass an options object to `new InputEvent()`. Supported fields include `data`, `dataTransfer`, `inputType` and `isComposing`.
 */
declare class InputEventInit extends UIEventInit {

  /**
   * A string containing characters to insert.
   */
  data: string | null;

  /**
   * Set the initial `dataTransfer` value for `InputEvent`. The `dataTransfer` read-only property of the `InputEvent` interface returns a `DataTransfer` object containing information about richtext or plaintext data being added to or removed from editable content.
   */
  dataTransfer: DataTransfer | null;

  /**
   * A string specifying the type of change for editable content
   */
  inputType: string;

  /**
   * Set the initial `isComposing` value for `InputEvent`. The `InputEvent.isComposing` read-only property returns a boolean value indicating if the event is fired after `compositionstart` and before `compositionend`.
   */
  isComposing: boolean;

  /**
   * Optional target ranges for `InputEventInit`. Supply the field as `targetRanges: StaticRange[]`.
   */
  targetRanges: StaticRange[];
}
