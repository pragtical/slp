## Holds the intermediate scene data used by an FBX import.
class FBXState extends GLTFState:

  ## If `true`, the import process used auxiliary nodes called geometry helper nodes. These nodes help preserve the pivots and transformations of the original 3D model during import.
  var allow_geometry_helper_nodes: bool
