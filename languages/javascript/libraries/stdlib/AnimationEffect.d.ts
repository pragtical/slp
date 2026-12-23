/**
 * The **`AnimationEffect`** interface of the Web Animations API is an interface representing animation effects.
 */
declare class AnimationEffect {

  /**
   * The **`getComputedTiming()`** method of the AnimationEffect interface returns the calculated timing properties for this animation effect.
   */
  getComputedTiming(): ComputedEffectTiming;

  /**
   * The **`AnimationEffect.getTiming()`** method of the AnimationEffect interface returns an object containing the timing properties for the Animation Effect.
   */
  getTiming(): EffectTiming;

  /**
   * The **`updateTiming()`** method of the AnimationEffect interface updates the specified timing properties for an animation effect.
   */
  updateTiming(timing?: OptionalEffectTiming): void;

  /**
   * Prototype shared by instances of `AnimationEffect`. Use it to inspect the instance API.
   */
  static prototype: AnimationEffect;

  /**
   * Construct an instance with `new AnimationEffect()`.
   *
   * The **`AnimationEffect`** interface of the Web Animations API is an interface representing animation effects.
   */
  constructor();
}
