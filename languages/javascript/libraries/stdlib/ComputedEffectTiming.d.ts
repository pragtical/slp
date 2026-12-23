/**
 * Extends `EffectTiming` with computed effect timing behavior. Returned by `AnimationEffect.getComputedTiming()`.
 */
declare class ComputedEffectTiming extends EffectTiming {

  /**
   * A `number` indicating the total duration in milliseconds of all iterations of the effect. This is equal to `duration` multiplied by `iterations` (or zero if that product would be `NaN`).
   */
  activeDuration: CSSNumberish;

  /**
   * `null` or an integer `number`.
   */
  currentIteration: number | null;

  /**
   * Optional end time for `ComputedEffectTiming`. Returned by `AnimationEffect.getComputedTiming()`.
   */
  endTime: CSSNumberish;

  /**
   * Optional local time for `ComputedEffectTiming`. Returned by `AnimationEffect.getComputedTiming()`.
   */
  localTime: CSSNumberish | null;

  /**
   * Optional progress for `ComputedEffectTiming`. Returned by `AnimationEffect.getComputedTiming()`.
   */
  progress: number | null;

  /**
   * Optional start time for `ComputedEffectTiming`. Returned by `AnimationEffect.getComputedTiming()`.
   */
  startTime: CSSNumberish;
}
