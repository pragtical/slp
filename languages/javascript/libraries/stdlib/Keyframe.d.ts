/**
 * Keyframe interface. Pass to `KeyframeEffect.setKeyframes()` and `Animatable.animate()`.
 */
declare class Keyframe {

  /**
   * Determines how values are combined between this animation and other, separate
   */
  composite: CompositeOperationOrAuto;

  /**
   * The rate of the animation's change over time. Accepts an `easing-function`, such as `"linear"`, `"ease-in"`, `"step-end"`, or `"cubic-bezier(0.42, 0, 0.58, 1)"`. Defaults to `"linear"`.
   */
  easing: string;

  /**
   * The offset of the keyframe specified as a number between `0.0` and `1.0` inclusive or `null`. This is equivalent to specifying start and end states in percentages in CSS stylesheets using `@keyframes`. This will be `null` if the keyframe is automatically spaced.
   */
  offset: number | null;
}
