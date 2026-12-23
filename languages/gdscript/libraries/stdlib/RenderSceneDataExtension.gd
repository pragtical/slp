## This class allows for a RenderSceneData implementation to be made in GDExtension.
class RenderSceneDataExtension extends RenderSceneData:

  ## Implement this in GDExtension to return the camera `Projection`.
  func _get_cam_projection() -> Projection: pass

  ## Implement this in GDExtension to return the camera `Transform3D`.
  func _get_cam_transform() -> Transform3D: pass

  ## Implement this in GDExtension to return the `RID` of the uniform buffer containing the scene data as a UBO.
  func _get_uniform_buffer() -> RID: pass

  ## Implement this in GDExtension to return the view count.
  func _get_view_count() -> int: pass

  ## Implement this in GDExtension to return the eye offset for the given `view`.
  func _get_view_eye_offset(view: int) -> Vector3: pass

  ## Implement this in GDExtension to return the view `Projection` for the given `view`.
  func _get_view_projection(view: int) -> Projection: pass
