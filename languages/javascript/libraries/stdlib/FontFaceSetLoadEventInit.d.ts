/**
 * Pass an options object to `new FontFaceSetLoadEvent()`. Supported fields include `fontfaces`.
 */
declare class FontFaceSetLoadEventInit extends EventInit {

  /**
   * An array of `FontFace` instances. It defaults to the empty array.
   */
  fontfaces: FontFace[];
}
