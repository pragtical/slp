/**
 * The **`ImageData`** interface represents the underlying pixel data of an area of a <canvas> element.
 */
declare class ImageData {

  /**
   * The read-only **`ImageData.colorSpace`** property is a string indicating the color space of the image data.
   */
  colorSpace: PredefinedColorSpace;

  /**
   * The readonly **`ImageData.data`** property returns a Uint8ClampedArray or Float16Array that contains the ImageData object's pixel data. Data is stored as a one-dimensional array in the RGBA order.
   */
  data: ImageDataArray;

  /**
   * The readonly **`ImageData.height`** property returns the number of rows in the ImageData object.
   */
  height: number;

  /**
   * The readonly **`ImageData.width`** property returns the number of pixels per row in the ImageData object.
   */
  width: number;

  /**
   * Prototype shared by instances of `ImageData`. Use it to inspect the instance API.
   */
  static prototype: ImageData;

  /**
   * Construct an instance with `new ImageData(sw, sh, settings)`.
   *
   * The **`ImageData`** interface represents the underlying pixel data of an area of a <canvas> element.
   */
  constructor(sw: number, sh: number, settings?: ImageDataSettings);

  /**
   * Construct an instance with `new ImageData(data, sw, sh, settings)`.
   *
   * The **`ImageData`** interface represents the underlying pixel data of an area of a <canvas> element.
   */
  constructor(data: ImageDataArray, sw: number, sh?: number, settings?: ImageDataSettings);
}
