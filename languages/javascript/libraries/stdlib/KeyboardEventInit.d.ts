/**
 * Pass an options object to `new KeyboardEvent()`. Supported fields include `charCode`, `code`, `isComposing` and `key`.
 */
declare class KeyboardEventInit extends EventModifierInit {

  /**
   * A number, defaulting to `0`, that sets the value of the deprecated `KeyboardEvent.charCode`.
   */
  charCode: number;

  /**
   * A string, defaulting to `""`, that sets the value of `KeyboardEvent.code`.
   */
  code: string;

  /**
   * A boolean value, defaulting to `false`, that sets the value of `KeyboardEvent.isComposing`.
   */
  isComposing: boolean;

  /**
   * A string, defaulting to `""`, that sets the value of `KeyboardEvent.key`.
   */
  key: string;

  /**
   * A number, defaulting to `0`, that sets the value of the deprecated `KeyboardEvent.keyCode`.
   */
  keyCode: number;

  /**
   * A number, defaulting to `0`, that sets the value of `KeyboardEvent.location`.
   */
  location: number;

  /**
   * A boolean value, defaulting to `false`, that sets the value of `KeyboardEvent.repeat`.
   */
  repeat: boolean;
}
