/**
 * The **`MediaQueryListEvent`** object stores information on the changes that have happened to a MediaQueryList object — instances are available as the event object on a function referenced by a change event.
 */
declare class MediaQueryListEvent extends Event {

  /**
   * The **`matches`** read-only property of the MediaQueryListEvent interface is a boolean value that is true if the document currently matches the media query list, or false if not.
   */
  matches: boolean;

  /**
   * The **`media`** read-only property of the MediaQueryListEvent interface is a string representing a serialized media query.
   */
  media: string;

  /**
   * Prototype shared by instances of `MediaQueryListEvent`. Use it to inspect the instance API.
   */
  static prototype: MediaQueryListEvent;

  /**
   * Construct an instance with `new MediaQueryListEvent(type, eventInitDict)`.
   *
   * The **`MediaQueryListEvent`** object stores information on the changes that have happened to a MediaQueryList object — instances are available as the event object on a function referenced by a change event.
   */
  constructor(type: string, eventInitDict?: MediaQueryListEventInit);
}
