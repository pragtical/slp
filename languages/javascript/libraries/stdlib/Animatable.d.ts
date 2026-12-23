/**
 * Animatable interface. Members include `animate` and `getAnimations`.
 */
declare class Animatable {

  /**
   * The `Element` interface's `animate()` method is a shortcut method which creates a new `Animation`, applies it to the element, then plays the animation. It returns the created `Animation` object instance.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Element/animate)
   */
  animate(keyframes: Keyframe[] | PropertyIndexedKeyframes | null, options?: number | KeyframeAnimationOptions): Animation;

  /**
   * The `getAnimations()` method of the `Element` interface returns an array of all `Animation` objects affecting this element, or that are scheduled to do so in the future. It can optionally return `Animation` objects either for descendant elements and their pseudo-elements or just for the specified pseudo-element.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Element/getAnimations)
   */
  getAnimations(options?: GetAnimationsOptions): Animation[];
}
