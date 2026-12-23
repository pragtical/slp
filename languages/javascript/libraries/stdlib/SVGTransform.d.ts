/**
 * The **`SVGTransform`** interface reflects one of the component transformations within an SVGTransformList; thus, an SVGTransform object corresponds to a single component (e.g., scale(…) or matrix(…)) within a transform attribute.
 */
declare class SVGTransform {

  /**
   * The **`angle`** read-only property of the SVGTransform interface represents the angle of the transformation in degrees.
   */
  angle: number;

  /**
   * The **`matrix`** read-only property of the SVGTransform interface represents the transformation matrix that corresponds to the transformation type.
   */
  matrix: DOMMatrix;

  /**
   * The **`type`** read-only property of the SVGTransform interface represents the type of transformation applied, specified by one of the SVG_TRANSFORM_* constants defined on this interface.
   */
  type: number;

  /**
   * The **`setMatrix()`** method of the SVGTransform interface sets the transform type to SVG_TRANSFORM_MATRIX, with parameter matrix defining the new transformation.
   */
  setMatrix(matrix?: DOMMatrix2DInit): void;

  /**
   * The **`setRotate()`** method of the SVGTransform interface sets the transform type to SVG_TRANSFORM_ROTATE, with parameter angle defining the rotation angle and parameters cx and cy defining the optional center of rotation.
   */
  setRotate(angle: number, cx: number, cy: number): void;

  /**
   * The **`setScale()`** method of the SVGTransform interface sets the transform type to SVG_TRANSFORM_SCALE, with parameters sx and sy defining the scale amounts.
   */
  setScale(sx: number, sy: number): void;

  /**
   * The **`setSkewX()`** method of the SVGTransform interface sets the transform type to SVG_TRANSFORM_SKEWX, with parameter angle defining the amount of skew along the X-axis.
   */
  setSkewX(angle: number): void;

  /**
   * The **`setSkewY()`** method of the SVGTransform interface sets the transform type to SVG_TRANSFORM_SKEWY, with parameter angle defining the amount of skew along the Y-axis.
   */
  setSkewY(angle: number): void;

  /**
   * The **`setTranslate()`** method of the SVGTransform interface sets the transform type to SVG_TRANSFORM_TRANSLATE, with parameters tx and ty defining the translation amounts.
   */
  setTranslate(tx: number, ty: number): void;

  /**
   * The unit type is not one of predefined unit types. It is invalid to attempt to define a new value of this type or to attempt to switch an existing value to this type.
   */
  SVG_TRANSFORM_UNKNOWN: 0;

  /**
   * Named value for transform matrix on `SVGTransform`. Compare against `SVGTransform.SVG_TRANSFORM_MATRIX` to avoid depending on the numeric code.
   */
  SVG_TRANSFORM_MATRIX: 1;

  /**
   * Named value for transform translate on `SVGTransform`. Compare against `SVGTransform.SVG_TRANSFORM_TRANSLATE` to avoid depending on the numeric code.
   */
  SVG_TRANSFORM_TRANSLATE: 2;

  /**
   * Named value for transform scale on `SVGTransform`. Compare against `SVGTransform.SVG_TRANSFORM_SCALE` to avoid depending on the numeric code.
   */
  SVG_TRANSFORM_SCALE: 3;

  /**
   * Named value for transform rotate on `SVGTransform`. Compare against `SVGTransform.SVG_TRANSFORM_ROTATE` to avoid depending on the numeric code.
   */
  SVG_TRANSFORM_ROTATE: 4;

  /**
   * Named value for transform skewx on `SVGTransform`. Compare against `SVGTransform.SVG_TRANSFORM_SKEWX` to avoid depending on the numeric code.
   */
  SVG_TRANSFORM_SKEWX: 5;

  /**
   * Named value for transform skewy on `SVGTransform`. Compare against `SVGTransform.SVG_TRANSFORM_SKEWY` to avoid depending on the numeric code.
   */
  SVG_TRANSFORM_SKEWY: 6;

  /**
   * Prototype shared by instances of `SVGTransform`. Use it to inspect the instance API.
   */
  static prototype: SVGTransform;

  /**
   * Construct an instance with `new SVGTransform()`.
   *
   * The **`SVGTransform`** interface reflects one of the component transformations within an SVGTransformList; thus, an SVGTransform object corresponds to a single component (e.g., scale(…) or matrix(…)) within a transform attribute.
   */
  constructor();

  /**
   * The unit type is not one of predefined unit types. It is invalid to attempt to define a new value of this type or to attempt to switch an existing value to this type.
   */
  static SVG_TRANSFORM_UNKNOWN: 0;

  /**
   * Named value for transform matrix on `SVGTransform`. Compare against `SVGTransform.SVG_TRANSFORM_MATRIX` to avoid depending on the numeric code.
   */
  static SVG_TRANSFORM_MATRIX: 1;

  /**
   * Named value for transform translate on `SVGTransform`. Compare against `SVGTransform.SVG_TRANSFORM_TRANSLATE` to avoid depending on the numeric code.
   */
  static SVG_TRANSFORM_TRANSLATE: 2;

  /**
   * Named value for transform scale on `SVGTransform`. Compare against `SVGTransform.SVG_TRANSFORM_SCALE` to avoid depending on the numeric code.
   */
  static SVG_TRANSFORM_SCALE: 3;

  /**
   * Named value for transform rotate on `SVGTransform`. Compare against `SVGTransform.SVG_TRANSFORM_ROTATE` to avoid depending on the numeric code.
   */
  static SVG_TRANSFORM_ROTATE: 4;

  /**
   * Named value for transform skewx on `SVGTransform`. Compare against `SVGTransform.SVG_TRANSFORM_SKEWX` to avoid depending on the numeric code.
   */
  static SVG_TRANSFORM_SKEWX: 5;

  /**
   * Named value for transform skewy on `SVGTransform`. Compare against `SVGTransform.SVG_TRANSFORM_SKEWY` to avoid depending on the numeric code.
   */
  static SVG_TRANSFORM_SKEWY: 6;
}
