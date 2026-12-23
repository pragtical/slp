/**
 * Optional effect timing interface. Pass to `AnimationEffect.updateTiming()`.
 */
declare class OptionalEffectTiming {

  /**
   * Optional delay for `OptionalEffectTiming`. Pass to `AnimationEffect.updateTiming()`.
   */
  delay: number;

  /**
   * Optional direction for `OptionalEffectTiming`. Pass to `AnimationEffect.updateTiming()`.
   */
  direction: PlaybackDirection;

  /**
   * Optional duration for `OptionalEffectTiming`. Pass to `AnimationEffect.updateTiming()`.
   */
  duration: number | string;

  /**
   * Optional easing for `OptionalEffectTiming`. Pass to `AnimationEffect.updateTiming()`.
   */
  easing: string;

  /**
   * Optional end delay for `OptionalEffectTiming`. Pass to `AnimationEffect.updateTiming()`.
   */
  endDelay: number;

  /**
   * Optional fill for `OptionalEffectTiming`. Pass to `AnimationEffect.updateTiming()`.
   */
  fill: FillMode;

  /**
   * Describes at what point in the iteration the animation should start. 0.5 would indicate starting halfway through the first iteration for example, and with this value set, an animation with 2 iterations would end halfway through a third iteration. Defaults to 0.0.
   */
  iterationStart: number;

  /**
   * Optional iterations for `OptionalEffectTiming`. Pass to `AnimationEffect.updateTiming()`.
   */
  iterations: number;

  /**
   * Optional playback rate for `OptionalEffectTiming`. Pass to `AnimationEffect.updateTiming()`.
   */
  playbackRate: number;
}
