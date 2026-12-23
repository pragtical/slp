## Performs a 3D texture lookup within the visual shader graph.
class VisualShaderNodeTexture3D extends VisualShaderNodeSample3D:

  ## A source texture. Used if `VisualShaderNodeSample3D.source` is set to `VisualShaderNodeSample3D.SOURCE_TEXTURE`.
  var texture: Texture3D
