/**
 * Font face set event map interface. Pass to `FontFaceSet.addEventListener()` and `FontFaceSet.removeEventListener()`.
 */
declare class FontFaceSetEventMap {

  /**
   * The `loading` event supplies a `FontFaceSetLoadEvent` to a listener registered for this name.
   */
  loading: FontFaceSetLoadEvent;

  /**
   * The `loadingdone` event supplies a `FontFaceSetLoadEvent` to a listener registered for this name.
   */
  loadingdone: FontFaceSetLoadEvent;

  /**
   * The `loadingerror` event supplies a `FontFaceSetLoadEvent` to a listener registered for this name.
   */
  loadingerror: FontFaceSetLoadEvent;
}
