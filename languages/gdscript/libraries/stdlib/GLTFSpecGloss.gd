## Archived glTF extension for specular/glossy materials.
class GLTFSpecGloss extends Resource:

  ## The reflected diffuse factor of the material.
  var diffuse_factor: Color

  ## The diffuse texture.
  var diffuse_img: Image

  ## The glossiness or smoothness of the material.
  var gloss_factor: float

  ## The specular-glossiness texture.
  var spec_gloss_img: Image

  ## The specular RGB color of the material. The alpha channel is unused.
  var specular_factor: Color
