## A 2D texture uniform array to be used within the visual shader graph.
class VisualShaderNodeTexture2DArray extends VisualShaderNodeSample3D:

  ## A source texture array. Used if `VisualShaderNodeSample3D.source` is set to `VisualShaderNodeSample3D.SOURCE_TEXTURE`.
  var texture_array: TextureLayered
