## Object for storing the queries plane alignment result data.
class OpenXRSpatialComponentPlaneAlignmentList extends OpenXRSpatialComponentData:

  ## Returns the plane alignment for the parent entity at this `index`.
  func get_plane_alignment(index: int) -> int: pass

  ## Plane is facing upward.
  const PLANE_ALIGNMENT_HORIZONTAL_UPWARD = 0

  ## Plane is facing downwards.
  const PLANE_ALIGNMENT_HORIZONTAL_DOWNWARD = 1

  ## Plane is vertically aligned.
  const PLANE_ALIGNMENT_VERTICAL = 2

  ## Plane has an arbitrary alignment.
  const PLANE_ALIGNMENT_ARBITRARY = 3
