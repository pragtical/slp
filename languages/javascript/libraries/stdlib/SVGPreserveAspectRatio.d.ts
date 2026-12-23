/**
 * The **`SVGPreserveAspectRatio`** interface corresponds to the preserveAspectRatio attribute.
 */
declare class SVGPreserveAspectRatio {

  /**
   * The **`align`** read-only property of the SVGPreserveAspectRatio interface reflects the type of the alignment value as specified by one of the SVG_PRESERVEASPECTRATIO_* constants defined on this interface.
   */
  align: number;

  /**
   * The **`meetOrSlice`** read-only property of the SVGPreserveAspectRatio interface reflects the type of the meet-or-slice value as specified by one of the SVG_MEETORSLICE_* constants defined on this interface.
   */
  meetOrSlice: number;

  /**
   * The enumeration was set to a value that is not one of predefined types. It is invalid to attempt to define a new value of this type or to attempt to switch an existing value to this type.
   */
  SVG_PRESERVEASPECTRATIO_UNKNOWN: 0;

  /**
   * Corresponds to value `none` for attribute `preserveAspectRatio`.
   */
  SVG_PRESERVEASPECTRATIO_NONE: 1;

  /**
   * Corresponds to value `xMinYMin` for attribute `preserveAspectRatio`.
   */
  SVG_PRESERVEASPECTRATIO_XMINYMIN: 2;

  /**
   * Corresponds to value `xMidYMin` for attribute `preserveAspectRatio`.
   */
  SVG_PRESERVEASPECTRATIO_XMIDYMIN: 3;

  /**
   * Corresponds to value `xMaxYMin` for attribute `preserveAspectRatio`.
   */
  SVG_PRESERVEASPECTRATIO_XMAXYMIN: 4;

  /**
   * Corresponds to value `xMinYMid` for attribute `preserveAspectRatio`.
   */
  SVG_PRESERVEASPECTRATIO_XMINYMID: 5;

  /**
   * Corresponds to value `xMidYMid` for attribute `preserveAspectRatio`.
   */
  SVG_PRESERVEASPECTRATIO_XMIDYMID: 6;

  /**
   * Corresponds to value `xMaxYMid` for attribute `preserveAspectRatio`.
   */
  SVG_PRESERVEASPECTRATIO_XMAXYMID: 7;

  /**
   * Corresponds to value `xMinYMax` for attribute `preserveAspectRatio`.
   */
  SVG_PRESERVEASPECTRATIO_XMINYMAX: 8;

  /**
   * Corresponds to value `xMidYMax` for attribute `preserveAspectRatio`.
   */
  SVG_PRESERVEASPECTRATIO_XMIDYMAX: 9;

  /**
   * Corresponds to value `xMaxYMax` for attribute `preserveAspectRatio`.
   */
  SVG_PRESERVEASPECTRATIO_XMAXYMAX: 10;

  /**
   * The enumeration was set to a value that is not one of predefined types. It is invalid to attempt to define a new value of this type or to attempt to switch an existing value to this type.
   */
  SVG_MEETORSLICE_UNKNOWN: 0;

  /**
   * Corresponds to value `meet` for attribute `preserveAspectRatio`.
   */
  SVG_MEETORSLICE_MEET: 1;

  /**
   * Corresponds to value `slice` for attribute `preserveAspectRatio`.
   */
  SVG_MEETORSLICE_SLICE: 2;

  /**
   * Prototype shared by instances of `SVGPreserveAspectRatio`. Use it to inspect the instance API.
   */
  static prototype: SVGPreserveAspectRatio;

  /**
   * Construct an instance with `new SVGPreserveAspectRatio()`.
   *
   * The **`SVGPreserveAspectRatio`** interface corresponds to the preserveAspectRatio attribute.
   */
  constructor();

  /**
   * The enumeration was set to a value that is not one of predefined types. It is invalid to attempt to define a new value of this type or to attempt to switch an existing value to this type.
   */
  static SVG_PRESERVEASPECTRATIO_UNKNOWN: 0;

  /**
   * Corresponds to value `none` for attribute `preserveAspectRatio`.
   */
  static SVG_PRESERVEASPECTRATIO_NONE: 1;

  /**
   * Corresponds to value `xMinYMin` for attribute `preserveAspectRatio`.
   */
  static SVG_PRESERVEASPECTRATIO_XMINYMIN: 2;

  /**
   * Corresponds to value `xMidYMin` for attribute `preserveAspectRatio`.
   */
  static SVG_PRESERVEASPECTRATIO_XMIDYMIN: 3;

  /**
   * Corresponds to value `xMaxYMin` for attribute `preserveAspectRatio`.
   */
  static SVG_PRESERVEASPECTRATIO_XMAXYMIN: 4;

  /**
   * Corresponds to value `xMinYMid` for attribute `preserveAspectRatio`.
   */
  static SVG_PRESERVEASPECTRATIO_XMINYMID: 5;

  /**
   * Corresponds to value `xMidYMid` for attribute `preserveAspectRatio`.
   */
  static SVG_PRESERVEASPECTRATIO_XMIDYMID: 6;

  /**
   * Corresponds to value `xMaxYMid` for attribute `preserveAspectRatio`.
   */
  static SVG_PRESERVEASPECTRATIO_XMAXYMID: 7;

  /**
   * Corresponds to value `xMinYMax` for attribute `preserveAspectRatio`.
   */
  static SVG_PRESERVEASPECTRATIO_XMINYMAX: 8;

  /**
   * Corresponds to value `xMidYMax` for attribute `preserveAspectRatio`.
   */
  static SVG_PRESERVEASPECTRATIO_XMIDYMAX: 9;

  /**
   * Corresponds to value `xMaxYMax` for attribute `preserveAspectRatio`.
   */
  static SVG_PRESERVEASPECTRATIO_XMAXYMAX: 10;

  /**
   * The enumeration was set to a value that is not one of predefined types. It is invalid to attempt to define a new value of this type or to attempt to switch an existing value to this type.
   */
  static SVG_MEETORSLICE_UNKNOWN: 0;

  /**
   * Corresponds to value `meet` for attribute `preserveAspectRatio`.
   */
  static SVG_MEETORSLICE_MEET: 1;

  /**
   * Corresponds to value `slice` for attribute `preserveAspectRatio`.
   */
  static SVG_MEETORSLICE_SLICE: 2;
}
