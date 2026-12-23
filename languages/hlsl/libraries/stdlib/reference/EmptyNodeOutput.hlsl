/// HLSL resource type `EmptyNodeOutput`. Access these operations on a bound resource.
class EmptyNodeOutput {

  /// Use `EmptyNodeOutput.GroupIncrementOutputCount(in uint count)` for its side effects.
  void GroupIncrementOutputCount(in uint count);

  /// Use `EmptyNodeOutput.ThreadIncrementOutputCount(in uint count)` for its side effects.
  void ThreadIncrementOutputCount(in uint count);

  /// Use `EmptyNodeOutput.IsValid()` to obtain `bool`.
  bool IsValid();

}
