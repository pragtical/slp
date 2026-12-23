## An anchor point in AR space.
class XRAnchor3D extends XRNode3D:

  ## Returns a plane aligned with our anchor; handy for intersection testing.
  func get_plane() -> Plane: pass

  ## Returns the estimated size of the plane that was detected. Say when the anchor relates to a table in the real world, this is the estimated size of the surface of that table.
  func get_size() -> Vector3: pass
