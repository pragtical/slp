/**
 * The **`AudioListener`** interface represents the position and orientation of the unique person listening to the audio scene, and is used in audio spatialization. All PannerNodes spatialize in relation to the AudioListener stored in the BaseAudioContext.listener attribute.
 */
declare class AudioListener {

  /**
   * The **`forwardX`** read-only property of the AudioListener interface is an AudioParam representing the x value of the direction vector defining the forward direction the listener is pointing in.
   */
  forwardX: AudioParam;

  /**
   * The **`forwardY`** read-only property of the AudioListener interface is an AudioParam representing the y value of the direction vector defining the forward direction the listener is pointing in.
   */
  forwardY: AudioParam;

  /**
   * The **`forwardZ`** read-only property of the AudioListener interface is an AudioParam representing the z value of the direction vector defining the forward direction the listener is pointing in.
   */
  forwardZ: AudioParam;

  /**
   * The **`positionX`** read-only property of the AudioListener interface is an AudioParam representing the x position of the listener in 3D cartesian space.
   */
  positionX: AudioParam;

  /**
   * The **`positionY`** read-only property of the AudioListener interface is an AudioParam representing the y position of the listener in 3D cartesian space.
   */
  positionY: AudioParam;

  /**
   * The **`positionZ`** read-only property of the AudioListener interface is an AudioParam representing the z position of the listener in 3D cartesian space.
   */
  positionZ: AudioParam;

  /**
   * The **`upX`** read-only property of the AudioListener interface is an AudioParam representing the x value of the direction vector defining the up direction the listener is pointing in.
   */
  upX: AudioParam;

  /**
   * The **`upY`** read-only property of the AudioListener interface is an AudioParam representing the y value of the direction vector defining the up direction the listener is pointing in.
   */
  upY: AudioParam;

  /**
   * The **`upZ`** read-only property of the AudioListener interface is an AudioParam representing the z value of the direction vector defining the up direction the listener is pointing in.
   */
  upZ: AudioParam;

  /**
   * The **`setOrientation()`** method of the AudioListener interface defines the orientation of the listener.
   */
  setOrientation(x: number, y: number, z: number, xUp: number, yUp: number, zUp: number): void;

  /**
   * The **`setPosition()`** method of the AudioListener Interface defines the position of the listener.
   */
  setPosition(x: number, y: number, z: number): void;

  /**
   * Prototype shared by instances of `AudioListener`. Use it to inspect the instance API.
   */
  static prototype: AudioListener;

  /**
   * Construct an instance with `new AudioListener()`.
   *
   * The **`AudioListener`** interface represents the position and orientation of the unique person listening to the audio scene, and is used in audio spatialization. All PannerNodes spatialize in relation to the AudioListener stored in the BaseAudioContext.listener attribute.
   */
  constructor();
}
