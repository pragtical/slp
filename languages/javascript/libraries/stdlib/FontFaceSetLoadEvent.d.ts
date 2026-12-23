/**
 * The **`FontFaceSetLoadEvent`** interface of the CSS Font Loading API represents events fired at a FontFaceSet after it starts loading font faces.
 */
declare class FontFaceSetLoadEvent extends Event {

  /**
   * The **`fontfaces`** read-only property of the FontFaceSetLoadEvent interface returns an array of FontFace instances, each of which represents a single usable font.
   */
  fontfaces: ReadonlyArray<FontFace>;

  /**
   * Prototype shared by instances of `FontFaceSetLoadEvent`. Use it to inspect the instance API.
   */
  static prototype: FontFaceSetLoadEvent;

  /**
   * Construct an instance with `new FontFaceSetLoadEvent(type, eventInitDict)`.
   *
   * The **`FontFaceSetLoadEvent`** interface of the CSS Font Loading API represents events fired at a FontFaceSet after it starts loading font faces.
   */
  constructor(type: string, eventInitDict?: FontFaceSetLoadEventInit);
}
