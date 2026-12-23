/**
 * Font face descriptors interface. Members include `ascentOverride`, `descentOverride`, `display` and `featureSettings`.
 */
declare class FontFaceDescriptors {

  /**
   * With an allowable value for `@font-face/ascent-override`.
   */
  ascentOverride: string;

  /**
   * With an allowable value for `@font-face/descent-override`.
   */
  descentOverride: string;

  /**
   * With an allowable value for `@font-face/font-display`.
   */
  display: FontDisplay;

  /**
   * With an allowable value for `font-feature-settings`.
   */
  featureSettings: string;

  /**
   * With an allowable value for `@font-face/line-gap-override`.
   */
  lineGapOverride: string;

  /**
   * With an allowable value for `@font-face/font-stretch`.
   */
  stretch: string;

  /**
   * With an allowable value for `@font-face/font-style`.
   */
  style: string;

  /**
   * With an allowable value for `@font-face/unicode-range`.
   */
  unicodeRange: string;

  /**
   * With an allowable value for `@font-face/font-variation-settings`.
   */
  variationSettings: string;

  /**
   * With an allowable value for `@font-face/font-weight`.
   */
  weight: string;
}
