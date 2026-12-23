/**
 * Svg fit to view box interface. Members include `preserveAspectRatio` and `viewBox`.
 */
declare class SVGFitToViewBox {

  /**
   * Required preserve aspect ratio for `SVGFitToViewBox`. Supply the field as `preserveAspectRatio: SVGAnimatedPreserveAspectRatio`.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/SVGMarkerElement/preserveAspectRatio)
   */
  preserveAspectRatio: SVGAnimatedPreserveAspectRatio;

  /**
   * Required view box for `SVGFitToViewBox`. Supply the field as `viewBox: SVGAnimatedRect`.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/SVGMarkerElement/viewBox)
   */
  viewBox: SVGAnimatedRect;
}
