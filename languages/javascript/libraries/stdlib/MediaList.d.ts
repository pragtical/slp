/**
 * The **`MediaList`** interface represents the media queries of a stylesheet, e.g., those set using a <link> element's media attribute.
 */
declare class MediaList {

  /**
   * The read-only **`length`** property of the MediaList interface returns the number of media queries in the list.
   */
  length: number;

  /**
   * The **`mediaText`** property of the MediaList interface is a stringifier that returns a string representing the MediaList as text, and also allows you to set a new MediaList.
   */
  mediaText: string;

  /**
   * The `toString()` `stringifier` method of the `MediaList` interface returns a string representing the object's values. The value is a comma-separated list of media values in the same format as the `MediaList.mediaText` property.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/MediaList/toString)
   */
  toString(): string;

  /**
   * The **`appendMedium()`** method of the MediaList interface adds a media query to the list. If the media query is already in the collection, this method does nothing.
   */
  appendMedium(medium: string): void;

  /**
   * The **`deleteMedium()`** method of the MediaList interface removes from this MediaList the given media query.
   */
  deleteMedium(medium: string): void;

  /**
   * The **`item()`** method of the MediaList interface returns the media query at the specified index, or null if the specified index doesn't exist.
   */
  item(index: number): string | null;

  /**
   * Prototype shared by instances of `MediaList`. Use it to inspect the instance API.
   */
  static prototype: MediaList;

  /**
   * Construct an instance with `new MediaList()`.
   *
   * The **`MediaList`** interface represents the media queries of a stylesheet, e.g., those set using a <link> element's media attribute.
   */
  constructor();
}
