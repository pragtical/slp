/**
 * The **`ContentVisibilityAutoStateChangeEvent`** interface is the event object for the contentvisibilityautostatechange event, which fires on any element with content-visibility: auto set on it when it starts or stops being relevant to the user and skipping its contents.
 */
declare class ContentVisibilityAutoStateChangeEvent extends Event {

  /**
   * The **`skipped`** read-only property of the ContentVisibilityAutoStateChangeEvent interface returns true if the user agent skips the element's contents, or false otherwise.
   */
  skipped: boolean;

  /**
   * Prototype shared by instances of `ContentVisibilityAutoStateChangeEvent`. Use it to inspect the instance API.
   */
  static prototype: ContentVisibilityAutoStateChangeEvent;

  /**
   * Construct an instance with `new ContentVisibilityAutoStateChangeEvent(type, eventInitDict)`.
   *
   * The **`ContentVisibilityAutoStateChangeEvent`** interface is the event object for the contentvisibilityautostatechange event, which fires on any element with content-visibility: auto set on it when it starts or stops being relevant to the user and skipping its contents.
   */
  constructor(type: string, eventInitDict?: ContentVisibilityAutoStateChangeEventInit);
}
