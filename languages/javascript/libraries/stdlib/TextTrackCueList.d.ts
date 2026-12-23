/**
 * The **`TextTrackCueList`** interface of the WebVTT API is an array-like object that represents a dynamically updating list of TextTrackCue objects.
 */
declare class TextTrackCueList {

  /**
   * The **`length`** read-only property of the TextTrackCueList interface returns the number of cues in the list.
   */
  length: number;

  /**
   * The **`getCueById()`** method of the TextTrackCueList interface returns the first VTTCue in the list represented by the TextTrackCueList object whose identifier matches the value of id.
   */
  getCueById(id: string): TextTrackCue | null;

  /**
   * Prototype shared by instances of `TextTrackCueList`. Use it to inspect the instance API.
   */
  static prototype: TextTrackCueList;

  /**
   * Construct an instance with `new TextTrackCueList()`.
   *
   * The **`TextTrackCueList`** interface of the WebVTT API is an array-like object that represents a dynamically updating list of TextTrackCue objects.
   */
  constructor();
}
