/// HLSL resource type `ConsumeStructuredBuffer`. Access these operations on a bound resource.
class ConsumeStructuredBuffer {

  /// Write resource dimensions into output parameters. For mipmapped textures select the level first.
  void GetDimensions(out uint count, out uint stride);

  /// Use `ConsumeStructuredBuffer.Consume()` to obtain `T`.
  T Consume();

}
