## Texture provided by a `CameraFeed`.
class CameraTexture extends Texture2D:

  ## The ID of the `CameraFeed` for which we want to display the image.
  var camera_feed_id: int

  ## Convenience property that gives access to the active property of the `CameraFeed`.
  var camera_is_active: bool

  ## Overrides `Resource.resource_local_to_scene` on `CameraTexture`. Defaults to `false`.
  var resource_local_to_scene: bool

  ## Which image within the `CameraFeed` we want access to, important if the camera image is split in a Y and CbCr component.
  var which_feed: int
