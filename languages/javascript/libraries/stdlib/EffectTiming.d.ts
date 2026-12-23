/**
 * Effect timing interface. Returned by `AnimationEffect.getTiming()`.
 */
declare class EffectTiming {

  /**
   * Optional delay for `EffectTiming`. Returned by `AnimationEffect.getTiming()`.
   */
  delay: number;

  /**
   * Optional direction for `EffectTiming`. Returned by `AnimationEffect.getTiming()`.
   */
  direction: PlaybackDirection;

  /**
   * Optional duration for `EffectTiming`. Returned by `AnimationEffect.getTiming()`.
   */
  duration: number | CSSNumericValue | string;

  /**
   * Optional easing for `EffectTiming`. Returned by `AnimationEffect.getTiming()`.
   */
  easing: string;

  /**
   * Optional end delay for `EffectTiming`. Returned by `AnimationEffect.getTiming()`.
   */
  endDelay: number;

  /**
   * Optional fill for `EffectTiming`. Returned by `AnimationEffect.getTiming()`.
   */
  fill: FillMode;

  /**
   * Describes at what point in the iteration the animation should start. 0.5 would indicate starting halfway through the first iteration for example, and with this value set, an animation with 2 iterations would end halfway through a third iteration. Defaults to 0.0.
   */
  iterationStart: number;

  /**
   * Optional iterations for `EffectTiming`. Returned by `AnimationEffect.getTiming()`.
   */
  iterations: number;

  /**
   * Optional playback rate for `EffectTiming`. Returned by `AnimationEffect.getTiming()`.
   */
  playbackRate: number;
}
