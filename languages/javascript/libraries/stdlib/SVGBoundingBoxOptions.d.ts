/**
 * Options for svg bounding box. Pass to `SVGGraphicsElement.getBBox()`. Supported fields include `clipped`, `fill`, `markers` and `stroke`.
 */
declare class SVGBoundingBoxOptions {

  /**
   * A boolean value indicating whether the bounding box is limited to the part of the element that its `clip-path` leaves visible. Defaults to `false`.
   */
  clipped: boolean;

  /**
   * A boolean value indicating whether the shape of the element is included in the bounding box. Defaults to `true`. The shape is included even when the element has no fill, so an element with `fill` set to `none` still contributes to the bounding box.
   */
  fill: boolean;

  /**
   * A boolean value indicating whether the markers of the element are included in the bounding box. Defaults to `false`. Each marker contributes the shapes drawn inside it, rather than the entire area defined by its `markerWidth` and `markerHeight` attributes.
   */
  markers: boolean;

  /**
   * A boolean value indicating whether the stroke of the element is included in the bounding box, together with its line caps and line joins. Defaults to `false`. It has no effect when the `stroke` property is `none`.
   */
  stroke: boolean;
}
