/**
 * Options for keyframe effect. Supported fields include `composite`, `iterationComposite` and `pseudoElement`.
 */
declare class KeyframeEffectOptions extends EffectTiming {

  /**
   * Determines how values are combined between this animation and other, separate
   */
  composite: CompositeOperation;

  /**
   * Determines how values build from iteration to iteration in this animation. Can be
   */
  iterationComposite: IterationCompositeOperation;

  /**
   * A `string` containing a `pseudo-element` selector, such as `"::before"`. If present, the effect is applied to the selected pseudo-element of `target`, rather than to `target` itself.
   */
  pseudoElement: string | null;
}
