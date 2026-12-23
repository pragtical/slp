/// HLSL resource type `AppendStructuredBuffer`. Access these operations on a bound resource.
class AppendStructuredBuffer {

  /// Write resource dimensions into output parameters. For mipmapped textures select the level first.
  void GetDimensions(out uint count, out uint stride);

  /// Use `AppendStructuredBuffer.Append(in void value )` for its side effects.
  void Append(in void value );

}
