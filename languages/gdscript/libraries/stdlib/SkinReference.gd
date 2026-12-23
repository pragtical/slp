## A reference-counted holder object for a skeleton RID used in the `RenderingServer`.
class SkinReference extends RefCounted:

  ## Returns the `RID` owned by this SkinReference, as returned by `RenderingServer.skeleton_create`.
  func get_skeleton() -> RID: pass

  ## Returns the `Skin` connected to this SkinReference. In the case of `MeshInstance3D` with no `MeshInstance3D.skin` assigned, this will reference an internal default `Skin` owned by that `MeshInstance3D`.
  func get_skin() -> Skin: pass
