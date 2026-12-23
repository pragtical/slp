/**
 * Pass an options object to `new ToggleEvent()`. Supported fields include `newState`, `oldState` and `source`.
 */
declare class ToggleEventInit extends EventInit {

  /**
   * A string representing the state the element is transitioning to. Can be any value, but events fired by the browser set this to `"open"` or `"closed"`. Defaults to `""`.
   */
  newState: string;

  /**
   * A string representing the state the element is transitioning from. Can be any value, but events fired by the browser set this to `"open"` or `"closed"`. Defaults to `""`.
   */
  oldState: string;

  /**
   * An `Element` representing the HTML popover control element that initiated the toggle. Defaults to `null`.
   */
  source: Element | null;
}
