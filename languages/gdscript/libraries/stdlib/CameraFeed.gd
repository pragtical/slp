## A camera feed gives you access to a single physical camera attached to your device.
class CameraFeed extends RefCounted:

  ## Called when the camera feed is activated.
  func _activate_feed() -> bool: pass

  ## Called when the camera feed is deactivated.
  func _deactivate_feed() -> void: pass

  ## Override this method to define supported formats of the camera feed.
  func _get_formats() -> Array: pass

  ## Override this method to set the format of the camera feed.
  func _set_format(index: int, parameters: Dictionary) -> bool: pass

  ## Returns feed image data type.
  func get_datatype() -> int: pass

  ## Returns the unique ID for this feed.
  func get_id() -> int: pass

  ## Returns the camera's name.
  func get_name() -> String: pass

  ## Returns the position of camera on the device.
  func get_position() -> int: pass

  ## Returns the texture backend ID (usable by some external libraries that need a handle to a texture to write data).
  func get_texture_tex_id(feed_image_type: int) -> int: pass

  ## Sets the feed as external feed provided by another library.
  func set_external(width: int, height: int) -> void: pass

  ## Sets the feed format parameters for the given `index` in the `formats` array. Returns `true` on success. By default, the YUYV encoded stream is transformed to `FEED_RGB`. The YUYV encoded stream output format can be changed by setting `parameters`'s `output` entry to one of the following:
  func set_format(index: int, parameters: Dictionary) -> bool: pass

  ## Sets the camera's name.
  func set_name(name: String) -> void: pass

  ## Sets the position of this camera.
  func set_position(position: int) -> void: pass

  ## Sets RGB image for this feed.
  func set_rgb_image(rgb_image: Image) -> void: pass

  ## Sets YCbCr image for this feed.
  func set_ycbcr_image(ycbcr_image: Image) -> void: pass

  ## Sets Y and CbCr images for this feed.
  func set_ycbcr_images(y_image: Image, cbcr_image: Image) -> void: pass

  ## Emitted when the format has changed.
  signal format_changed()

  ## Emitted when a new frame is available.
  signal frame_changed()

  ## If `true`, the feed is active.
  var feed_is_active: bool

  ## The transform applied to the camera's image.
  var feed_transform: Transform2D

  ## Formats supported by the feed. Each entry is a `Dictionary` describing format parameters.
  var formats: Array

  ## No image set for the feed.
  const FEED_NOIMAGE = 0

  ## Feed supplies RGB images.
  const FEED_RGB = 1

  ## Feed supplies YCbCr images that need to be converted to RGB.
  const FEED_YCBCR = 2

  ## Feed supplies separate Y and CbCr images that need to be combined and converted to RGB.
  const FEED_YCBCR_SEP = 3

  ## Feed supplies external image.
  const FEED_EXTERNAL = 4

  ## Unspecified position.
  const FEED_UNSPECIFIED = 0

  ## Camera is mounted at the front of the device.
  const FEED_FRONT = 1

  ## Camera is mounted at the back of the device.
  const FEED_BACK = 2
