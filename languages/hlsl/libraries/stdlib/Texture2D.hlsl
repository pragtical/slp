/// Two-dimensional texture resource. Use a sampler state with `Sample` for filtered reads.
class Texture2D {
  /// Sample a texture at the supplied coordinates using the configured sampler.
  T Sample(SamplerState sampler, float2 location);
  /// Fetch a texel at an integer location without filtering.
  T Load(int3 location);
  /// Retrieve the texture dimensions through output parameters.
  void GetDimensions(out uint width, out uint height);
}
