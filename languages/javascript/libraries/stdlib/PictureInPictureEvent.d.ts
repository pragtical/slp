/**
 * The **`PictureInPictureEvent`** interface represents picture-in-picture-related events, including enterpictureinpicture, leavepictureinpicture and resize.
 */
declare class PictureInPictureEvent extends Event {

  /**
   * The read-only **`pictureInPictureWindow`** property of the PictureInPictureEvent interface returns the PictureInPictureWindow the event relates to.
   */
  pictureInPictureWindow: PictureInPictureWindow;

  /**
   * Prototype shared by instances of `PictureInPictureEvent`. Use it to inspect the instance API.
   */
  static prototype: PictureInPictureEvent;

  /**
   * Construct an instance with `new PictureInPictureEvent(type, eventInitDict)`.
   *
   * The **`PictureInPictureEvent`** interface represents picture-in-picture-related events, including enterpictureinpicture, leavepictureinpicture and resize.
   */
  constructor(type: string, eventInitDict: PictureInPictureEventInit);
}
