/// HLSL resource type `Stream`. Access these operations on a bound resource.
class Stream {

  /// Use `Stream.Append(in void x)` for its side effects.
  void Append(in void x);

  /// Use `Stream.RestartStrip()` for its side effects.
  void RestartStrip();

}
