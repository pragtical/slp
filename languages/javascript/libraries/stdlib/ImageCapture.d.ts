/**
 * The **`ImageCapture`** interface of the MediaStream Image Capture API provides methods to enable the capture of images or photos from a camera or other photographic device. It provides an interface for capturing images from a photographic device referenced through a valid MediaStreamTrack. Available only in secure contexts.
 */
declare class ImageCapture {

  /**
   * The **`track`** read-only property of the ImageCapture interface returns a reference to the MediaStreamTrack passed to the ImageCapture() constructor.
   */
  track: MediaStreamTrack;

  /**
   * The **`getPhotoCapabilities()`** method of the ImageCapture interface returns a Promise that resolves with an object containing the ranges of available configuration options.
   */
  getPhotoCapabilities(): Promise<PhotoCapabilities>;

  /**
   * The **`getPhotoSettings()`** method of the ImageCapture interface returns a Promise that resolves with an object containing the current photo configuration settings.
   */
  getPhotoSettings(): Promise<PhotoSettings>;

  /**
   * The **`grabFrame()`** method of the ImageCapture interface takes a snapshot of the live video in a MediaStreamTrack and returns a Promise that resolves with an ImageBitmap containing the snapshot.
   */
  grabFrame(): Promise<ImageBitmap>;

  /**
   * The **`takePhoto()`** method of the ImageCapture interface takes a single exposure using the video capture device sourcing a MediaStreamTrack and returns a Promise that resolves with a Blob containing the data.
   */
  takePhoto(photoSettings?: PhotoSettings): Promise<Blob>;

  /**
   * Prototype shared by instances of `ImageCapture`. Use it to inspect the instance API.
   */
  static prototype: ImageCapture;

  /**
   * Construct an instance with `new ImageCapture(videoTrack)`.
   *
   * The **`ImageCapture`** interface of the MediaStream Image Capture API provides methods to enable the capture of images or photos from a camera or other photographic device. It provides an interface for capturing images from a photographic device referenced through a valid MediaStreamTrack. Available only in secure contexts.
   */
  constructor(videoTrack: MediaStreamTrack);
}
