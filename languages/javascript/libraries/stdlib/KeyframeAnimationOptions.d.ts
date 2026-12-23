/**
 * Options for keyframe animation. Pass to `Animatable.animate()`. Supported fields include `id`, `rangeEnd`, `rangeStart` and `timeline`.
 */
declare class KeyframeAnimationOptions extends KeyframeEffectOptions {

  /**
   * Optional ID for `KeyframeAnimationOptions`. Pass to `Animatable.animate()`.
   */
  id: string;

  /**
   * Optional range end for `KeyframeAnimationOptions`. Pass to `Animatable.animate()`.
   */
  rangeEnd: TimelineRangeOffset | CSSNumericValue | CSSKeywordValue | string;

  /**
   * Optional range start for `KeyframeAnimationOptions`. Pass to `Animatable.animate()`.
   */
  rangeStart: TimelineRangeOffset | CSSNumericValue | CSSKeywordValue | string;

  /**
   * Specifies the `timeline` with which to associate the animation, as an object of a type based on the `AnimationTimeline` interface. The default value is `Document.timeline`, but this can be set to `null` as well.
   */
  timeline: AnimationTimeline | null;
}
