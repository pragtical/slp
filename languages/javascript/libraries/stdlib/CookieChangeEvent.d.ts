/**
 * The **`CookieChangeEvent`** interface of the Cookie Store API is the event type of the change event fired at a CookieStore when any cookies are created or deleted. Available only in secure contexts.
 */
declare class CookieChangeEvent extends Event {

  /**
   * The **`changed`** read-only property of the CookieChangeEvent interface returns an array of the cookies that have been changed.
   */
  changed: ReadonlyArray<CookieListItem>;

  /**
   * The **`deleted`** read-only property of the CookieChangeEvent interface returns an array of the cookies that have been deleted by the given CookieChangeEvent instance.
   */
  deleted: ReadonlyArray<CookieListItem>;

  /**
   * Prototype shared by instances of `CookieChangeEvent`. Use it to inspect the instance API.
   */
  static prototype: CookieChangeEvent;

  /**
   * Construct an instance with `new CookieChangeEvent(type, eventInitDict)`.
   *
   * The **`CookieChangeEvent`** interface of the Cookie Store API is the event type of the change event fired at a CookieStore when any cookies are created or deleted. Available only in secure contexts.
   */
  constructor(type: string, eventInitDict?: CookieChangeEventInit);
}
