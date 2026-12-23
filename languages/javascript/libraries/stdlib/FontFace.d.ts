/**
 * The **`FontFace`** interface of the CSS Font Loading API represents a single usable font face.
 */
declare class FontFace {

  /**
   * The **`ascentOverride`** property of the FontFace interface returns and sets the ascent metric for the font, the height above the baseline that CSS uses to lay out line boxes in an inline formatting context.
   */
  ascentOverride: string;

  /**
   * The **`descentOverride`** property of the FontFace interface returns and sets the value of the descent-override descriptor. The possible values are normal, indicating that the metric used should be obtained from the font file, or a percentage.
   */
  descentOverride: string;

  /**
   * The **`display`** property of the FontFace interface determines how a font face is displayed based on whether and when it is downloaded and ready to use. This property is equivalent to the CSS font-display descriptor.
   */
  display: FontDisplay;

  /**
   * The **`FontFace.family`** property allows the author to get or set the font family of a FontFace object.
   */
  family: string;

  /**
   * The **`featureSettings`** property of the FontFace interface retrieves or sets infrequently used font features that are not available from a font's variant properties.
   */
  featureSettings: string;

  /**
   * The **`lineGapOverride`** property of the FontFace interface returns and sets the value of the line-gap-override descriptor. The possible values are normal, indicating that the metric used should be obtained from the font file, or a percentage.
   */
  lineGapOverride: string;

  /**
   * The **`loaded`** read-only property of the FontFace interface returns a Promise that resolves with the current FontFace object when the font specified in the object's constructor is done loading or rejects with a SyntaxError.
   */
  loaded: Promise<FontFace>;

  /**
   * The **`status`** read-only property of the FontFace interface returns an enumerated value indicating the status of the font, one of "unloaded", "loading", "loaded", or "error".
   */
  status: FontFaceLoadStatus;

  /**
   * The **`stretch`** property of the FontFace interface retrieves or sets how the font stretches.
   */
  stretch: string;

  /**
   * The **`style`** property of the FontFace interface retrieves or sets the font's style.
   */
  style: string;

  /**
   * The **`unicodeRange`** property of the FontFace interface retrieves or sets the range of unicode code points encompassing the font.
   */
  unicodeRange: string;

  /**
   * The **`variationSettings`** property of the FontFace interface retrieves or sets low-level OpenType or TrueType font variations.
   */
  variationSettings: string;

  /**
   * The **`weight`** property of the FontFace interface retrieves or sets the weight of the font.
   */
  weight: string;

  /**
   * The **`load()`** method of the FontFace interface requests and loads a font whose source was specified as a URL. It returns a Promise that resolves with the current FontFace object.
   */
  load(): Promise<FontFace>;

  /**
   * Prototype shared by instances of `FontFace`. Use it to inspect the instance API.
   */
  static prototype: FontFace;

  /**
   * Construct an instance with `new FontFace(family, source, descriptors)`.
   *
   * The **`FontFace`** interface of the CSS Font Loading API represents a single usable font face.
   */
  constructor(family: string, source: string | BufferSource, descriptors?: FontFaceDescriptors);
}
