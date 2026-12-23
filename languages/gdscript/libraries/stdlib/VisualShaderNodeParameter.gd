## A base type for the parameters within the visual shader graph.
class VisualShaderNodeParameter extends VisualShaderNode:

  ## The index within 0-15 range, which is used to avoid clashes when shader used on multiple materials.
  var instance_index: int

  ## Name of the parameter, by which it can be accessed through the `ShaderMaterial` properties.
  var parameter_name: String

  ## Defines the scope of the parameter.
  var qualifier: int

  ## The parameter will be tied to the `ShaderMaterial` using this shader.
  const QUAL_NONE = 0

  ## The parameter will use a global value, defined in Project Settings.
  const QUAL_GLOBAL = 1

  ## The parameter will be tied to the node with attached `ShaderMaterial` using this shader.
  const QUAL_INSTANCE = 2

  ## The parameter will be tied to the node with attached `ShaderMaterial` using this shader. Enables setting a `instance_index` property.
  const QUAL_INSTANCE_INDEX = 3

  ## Represents the size of the `Qualifier` enum.
  const QUAL_MAX = 4
