/**
 * Pass an options object to `new MediaQueryListEvent()`. Supported fields include `matches` and `media`.
 */
declare class MediaQueryListEventInit extends EventInit {

  /**
   * A boolean value representing the media query status; `true` if it matches, `false` if not. It defaults to `false`.
   */
  matches: boolean;

  /**
   * A string representing a serialized media query. It defaults to `""`.
   */
  media: string;
}
