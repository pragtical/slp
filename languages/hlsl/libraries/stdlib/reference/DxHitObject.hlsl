/// HLSL resource type `DxHitObject`. Access these operations on a bound resource.
class DxHitObject {

  /// Use `DxHitObject.MakeNop()` to obtain `DxHitObject`.
  DxHitObject MakeNop();

  /// Use `DxHitObject.MakeMiss(in uint RayFlags, in uint MissShaderIndex, in ray_desc Ray)` to obtain `DxHitObject`.
  DxHitObject MakeMiss(in uint RayFlags, in uint MissShaderIndex, in ray_desc Ray);

  /// Use `DxHitObject.FromRayQuery(in RayQuery rq)` to obtain `DxHitObject`.
  DxHitObject FromRayQuery(in RayQuery rq);

  /// Use `DxHitObject.FromRayQuery(in RayQuery rq, in uint HitKind, in udt Attributes)` to obtain `DxHitObject`.
  DxHitObject FromRayQuery(in RayQuery rq, in uint HitKind, in udt Attributes);

  /// Use `DxHitObject.TraceRay(in acceleration_struct AccelerationStructure, in uint RayFlags, in uint InstanceInclusionMask, in uint RayContributionToHitGroupIndex, in uint MultiplierForGeometryContributionToHitGroupIndex, in uint MissShaderIndex, in ray_desc Ray, inout udt Payload)` to obtain `DxHitObject`.
  DxHitObject TraceRay(in acceleration_struct AccelerationStructure, in uint RayFlags, in uint InstanceInclusionMask, in uint RayContributionToHitGroupIndex, in uint MultiplierForGeometryContributionToHitGroupIndex, in uint MissShaderIndex, in ray_desc Ray, inout udt Payload);

  /// Use `DxHitObject.Invoke(in DxHitObject ho, inout udt Payload)` for its side effects.
  void Invoke(in DxHitObject ho, inout udt Payload);

  /// Use `DxHitObject.IsMiss()` to obtain `bool`.
  bool IsMiss();

  /// Use `DxHitObject.IsHit()` to obtain `bool`.
  bool IsHit();

  /// Use `DxHitObject.IsNop()` to obtain `bool`.
  bool IsNop();

  /// Use `DxHitObject.GetRayFlags()` to obtain `uint`.
  uint GetRayFlags();

  /// Use `DxHitObject.GetRayTMin()` to obtain `float`.
  float GetRayTMin();

  /// Use `DxHitObject.GetRayTCurrent()` to obtain `float`.
  float GetRayTCurrent();

  /// Use `DxHitObject.GetWorldRayOrigin()` to obtain `float3`.
  float3 GetWorldRayOrigin();

  /// Use `DxHitObject.GetWorldRayDirection()` to obtain `float3`.
  float3 GetWorldRayDirection();

  /// Use `DxHitObject.GetObjectRayOrigin()` to obtain `float3`.
  float3 GetObjectRayOrigin();

  /// Use `DxHitObject.GetObjectRayDirection()` to obtain `float3`.
  float3 GetObjectRayDirection();

  /// Use `DxHitObject.GetObjectToWorld3x4()` to obtain `float<3,4>`.
  float<3,4> GetObjectToWorld3x4();

  /// Use `DxHitObject.GetObjectToWorld4x3()` to obtain `float<4,3>`.
  float<4,3> GetObjectToWorld4x3();

  /// Use `DxHitObject.GetWorldToObject3x4()` to obtain `float<3,4>`.
  float<3,4> GetWorldToObject3x4();

  /// Use `DxHitObject.GetWorldToObject4x3()` to obtain `float<4,3>`.
  float<4,3> GetWorldToObject4x3();

  /// Use `DxHitObject.GetGeometryIndex()` to obtain `uint`.
  uint GetGeometryIndex();

  /// Use `DxHitObject.GetInstanceIndex()` to obtain `uint`.
  uint GetInstanceIndex();

  /// Use `DxHitObject.GetInstanceID()` to obtain `uint`.
  uint GetInstanceID();

  /// Use `DxHitObject.GetPrimitiveIndex()` to obtain `uint`.
  uint GetPrimitiveIndex();

  /// Use `DxHitObject.GetHitKind()` to obtain `uint`.
  uint GetHitKind();

  /// Use `DxHitObject.GetShaderTableIndex()` to obtain `uint`.
  uint GetShaderTableIndex();

  /// Use `DxHitObject.GetAttributes(out udt Attributes)` for its side effects.
  void GetAttributes(out udt Attributes);

  /// Use `DxHitObject.SetShaderTableIndex(in uint RecordIndex)` for its side effects.
  void SetShaderTableIndex(in uint RecordIndex);

  /// Use `DxHitObject.LoadLocalRootTableConstant(in uint RootConstantOffsetInBytes)` to obtain `uint`.
  uint LoadLocalRootTableConstant(in uint RootConstantOffsetInBytes);

  /// Use `DxHitObject.GetClusterID()` to obtain `uint`.
  uint GetClusterID();

  /// Use `DxHitObject.TriangleObjectPositions()` to obtain `triangle_positions`.
  triangle_positions TriangleObjectPositions();

}
