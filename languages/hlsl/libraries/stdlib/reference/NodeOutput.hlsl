/// HLSL resource type `NodeOutput`. Access these operations on a bound resource.
class NodeOutput {

  /// Use `NodeOutput.GetThreadNodeOutputRecords(in uint numRecords)` to obtain `ThreadNodeOutputRecords`.
  ThreadNodeOutputRecords GetThreadNodeOutputRecords(in uint numRecords);

  /// Use `NodeOutput.GetGroupNodeOutputRecords(in uint numRecords)` to obtain `GroupNodeOutputRecords`.
  GroupNodeOutputRecords GetGroupNodeOutputRecords(in uint numRecords);

  /// Use `NodeOutput.IsValid()` to obtain `bool`.
  bool IsValid();

}
