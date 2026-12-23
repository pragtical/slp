/**
 * Media image interface. Members include `sizes`, `src` and `type`.
 */
declare class MediaImage {

  /**
   * Specifies the resource in multiple sizes so the user agent doesn't have to scale a single image. It defaults to the empty string (`""`).
   */
  sizes: string;

  /**
   * Required source for `MediaImage`. Supply the field as `src: string`.
   */
  src: string;

  /**
   * Optional type for `MediaImage`. Supply the field as `type: string`.
   */
  type: string;
}
