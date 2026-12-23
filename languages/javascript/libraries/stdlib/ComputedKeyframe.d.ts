/**
 * Computed keyframe interface. Returned by `KeyframeEffect.getKeyframes()`.
 */
declare class ComputedKeyframe {

  /**
   * Required composite for `ComputedKeyframe`. Returned by `KeyframeEffect.getKeyframes()`.
   */
  composite: CompositeOperationOrAuto;

  /**
   * The computed offset for this keyframe, calculated when the list of computed keyframes was produced. Unlike `offset`, above, the `computedOffset` is never `null`.
   */
  computedOffset: number;

  /**
   * Required easing for `ComputedKeyframe`. Returned by `KeyframeEffect.getKeyframes()`.
   */
  easing: string;

  /**
   * Required offset for `ComputedKeyframe`. Returned by `KeyframeEffect.getKeyframes()`.
   */
  offset: number | null;
}
