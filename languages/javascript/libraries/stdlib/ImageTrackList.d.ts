/**
 * The **`ImageTrackList`** interface of the WebCodecs API represents a list of image tracks. Available only in secure contexts.
 */
declare class ImageTrackList {

  /**
   * The **`length`** property of the ImageTrackList interface returns the length of the ImageTrackList.
   */
  length: number;

  /**
   * The **`ready`** property of the ImageTrackList interface returns a Promise that resolves when the ImageTrackList is populated with tracks.
   */
  ready: Promise<void>;

  /**
   * The **`selectedIndex`** property of the ImageTrackList interface returns the index of the selected track.
   */
  selectedIndex: number;

  /**
   * The **`selectedTrack`** property of the ImageTrackList interface returns an ImageTrack object representing the currently selected track.
   */
  selectedTrack: ImageTrack | null;

  /**
   * Prototype shared by instances of `ImageTrackList`. Use it to inspect the instance API.
   */
  static prototype: ImageTrackList;

  /**
   * Construct an instance with `new ImageTrackList()`.
   *
   * The **`ImageTrackList`** interface of the WebCodecs API represents a list of image tracks. Available only in secure contexts.
   */
  constructor();
}
