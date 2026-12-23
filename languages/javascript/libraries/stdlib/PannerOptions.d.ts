/**
 * Options for panner. Supported fields include `coneInnerAngle`, `coneOuterAngle`, `coneOuterGain` and `distanceModel`.
 */
declare class PannerOptions extends AudioNodeOptions {

  /**
   * The `PannerNode.coneInnerAngle` you want the `PannerNode` to have (the default is `360`.)
   */
  coneInnerAngle: number;

  /**
   * The `PannerNode.coneOuterAngle` you want the `PannerNode` to have (the default is `360`.)
   */
  coneOuterAngle: number;

  /**
   * The `PannerNode.coneOuterGain` you want the `PannerNode` to have. The default is `0`, and its value can be in the range 0–1.
   */
  coneOuterGain: number;

  /**
   * The `PannerNode.distanceModel` you want the `PannerNode` to have (the default is `inverse`.)
   */
  distanceModel: DistanceModelType;

  /**
   * The `PannerNode.maxDistance` you want the `PannerNode` to have. The default is `10000`, and non-positive values are not allowed.
   */
  maxDistance: number;

  /**
   * The `PannerNode.orientationX` you want the `PannerNode` to have (the default is `1`.)
   */
  orientationX: number;

  /**
   * The `PannerNode.orientationY` you want the `PannerNode` to have (the default is `0`.)
   */
  orientationY: number;

  /**
   * The `PannerNode.orientationZ` you want the `PannerNode` to have (the default is `0`.)
   */
  orientationZ: number;

  /**
   * The `PannerNode.panningModel` you want the `PannerNode` to have (the default is `equalpower`.)
   */
  panningModel: PanningModelType;

  /**
   * The `PannerNode.positionX` you want the `PannerNode` to have (the default is `0`.)
   */
  positionX: number;

  /**
   * The `PannerNode.positionY` you want the `PannerNode` to have (the default is `0`.)
   */
  positionY: number;

  /**
   * The `PannerNode.positionZ` you want the `PannerNode` to have (the default is `0`.)
   */
  positionZ: number;

  /**
   * The `PannerNode.refDistance` you want the `PannerNode` to have. The default is `1`, and negative values are not allowed.
   */
  refDistance: number;

  /**
   * The `PannerNode.rolloffFactor` you want the `PannerNode` to have. The default is `1`, and negative values are not allowed.
   */
  rolloffFactor: number;
}
