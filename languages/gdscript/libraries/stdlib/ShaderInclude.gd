## A snippet of shader code to be included in a `Shader` with `#include`.
class ShaderInclude extends Resource:

  ## Returns the code of the shader include file. The returned text is what the user has written, not the full generated code used internally.
  var code: String
