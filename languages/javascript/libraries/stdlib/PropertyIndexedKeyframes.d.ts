/**
 * Property indexed keyframes interface. Pass to `KeyframeEffect.setKeyframes()` and `Animatable.animate()`.
 */
declare class PropertyIndexedKeyframes {

  /**
   * Optional composite for `PropertyIndexedKeyframes`. Pass to `KeyframeEffect.setKeyframes()` and `Animatable.animate()`.
   */
  composite: CompositeOperationOrAuto | CompositeOperationOrAuto[];

  /**
   * Optional easing for `PropertyIndexedKeyframes`. Pass to `KeyframeEffect.setKeyframes()` and `Animatable.animate()`.
   */
  easing: string | string[];

  /**
   * Optional offset for `PropertyIndexedKeyframes`. Pass to `KeyframeEffect.setKeyframes()` and `Animatable.animate()`.
   */
  offset: number | (number | null)[];
}
