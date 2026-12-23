## Provides occlusion culling for 3D nodes, which improves performance in closed areas.
class OccluderInstance3D extends VisualInstance3D:

  ## Returns whether or not the specified layer of the `bake_mask` is enabled, given a `layer_number` between 1 and 32.
  func get_bake_mask_value(layer_number: int) -> bool: pass

  ## Based on `value`, enables or disables the specified layer in the `bake_mask`, given a `layer_number` between 1 and 32.
  func set_bake_mask_value(layer_number: int, value: bool) -> void: pass

  ## The visual layers to account for when baking for occluders. Only `MeshInstance3D`s whose `VisualInstance3D.layers` match with this `bake_mask` will be included in the generated occluder mesh. By default, all objects with opaque materials are taken into account for the occluder baking.
  var bake_mask: int

  ## The simplification distance to use for simplifying the generated occluder polygon (in 3D units). Higher values result in a less detailed occluder mesh, which improves performance but reduces culling accuracy.
  var bake_simplification_distance: float

  ## The occluder resource for this `OccluderInstance3D`. You can generate an occluder resource by selecting an `OccluderInstance3D` node then using the Bake Occluders button at the top of the editor.
  var occluder: Occluder3D
