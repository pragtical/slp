## A node for driving standard face meshes from `XRFaceTracker` weights.
class XRFaceModifier3D extends Node3D:

  ## The `XRFaceTracker` path.
  var face_tracker: StringName

  ## The `NodePath` of the face `MeshInstance3D`.
  var target: NodePath
