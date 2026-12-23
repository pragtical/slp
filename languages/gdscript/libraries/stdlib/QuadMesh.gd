## Class representing a square mesh facing the camera.
class QuadMesh extends PlaneMesh:

  ## Overrides `PlaneMesh.orientation` on `QuadMesh`. Defaults to `2`.
  var orientation: int

  ## Overrides `PlaneMesh.size` on `QuadMesh`. Defaults to `Vector2(1, 1)`.
  var size: Vector2
