## Server keeping track of different cameras accessible in Godot.
class CameraServer extends Object:

  ## Adds the camera `feed` to the camera server.
  func add_feed(feed: CameraFeed) -> void: pass

  ## Returns an array of `CameraFeed`s.
  func feeds() -> CameraFeed[]: pass

  ## Returns the `CameraFeed` corresponding to the camera with the given `index`.
  func get_feed(index: int) -> CameraFeed: pass

  ## Returns the number of `CameraFeed`s registered.
  func get_feed_count() -> int: pass

  ## Removes the specified camera `feed`.
  func remove_feed(feed: CameraFeed) -> void: pass

  ## Emitted when a `CameraFeed` is added (e.g. a webcam is plugged in).
  signal camera_feed_added(id: int)

  ## Emitted when a `CameraFeed` is removed (e.g. a webcam is unplugged).
  signal camera_feed_removed(id: int)

  ## Emitted when camera feeds are updated.
  signal camera_feeds_updated()

  ## If `true`, the server is actively monitoring available camera feeds.
  var monitoring_feeds: bool

  ## The RGBA camera image.
  const FEED_RGBA_IMAGE = 0

  ## The [url=https://en.wikipedia.org/wiki/YCbCr]YCbCr[/url] camera image.
  const FEED_YCBCR_IMAGE = 0

  ## The Y component camera image.
  const FEED_Y_IMAGE = 0

  ## The CbCr component camera image.
  const FEED_CBCR_IMAGE = 1
