/// HLSL resource type `RayQuery`. Access these operations on a bound resource.
class RayQuery {

  /// Use `RayQuery.TraceRayInline(in acceleration_struct AccelerationStructure, in uint RayFlags, in uint InstanceInclusionMask, in ray_desc Ray)` for its side effects.
  void TraceRayInline(in acceleration_struct AccelerationStructure, in uint RayFlags, in uint InstanceInclusionMask, in ray_desc Ray);

  /// Use `RayQuery.Proceed()` to obtain `bool`.
  bool Proceed();

  /// Terminates the current draw or dispatch call being executed. Minimum shader model: 4.
  void Abort();

  /// Use `RayQuery.CommitNonOpaqueTriangleHit()` for its side effects.
  void CommitNonOpaqueTriangleHit();

  /// Use `RayQuery.CommitProceduralPrimitiveHit(in float t)` for its side effects.
  void CommitProceduralPrimitiveHit(in float t);

  /// Use `RayQuery.CommittedStatus()` to obtain `uint`.
  uint CommittedStatus();

  /// Use `RayQuery.CandidateType()` to obtain `uint`.
  uint CandidateType();

  /// Use `RayQuery.CandidateObjectToWorld3x4()` to obtain `float<3,4>`.
  float<3,4> CandidateObjectToWorld3x4();

  /// Use `RayQuery.CandidateObjectToWorld4x3()` to obtain `float<4,3>`.
  float<4,3> CandidateObjectToWorld4x3();

  /// Use `RayQuery.CandidateWorldToObject3x4()` to obtain `float<3,4>`.
  float<3,4> CandidateWorldToObject3x4();

  /// Use `RayQuery.CandidateWorldToObject4x3()` to obtain `float<4,3>`.
  float<4,3> CandidateWorldToObject4x3();

  /// Use `RayQuery.CommittedObjectToWorld3x4()` to obtain `float<3,4>`.
  float<3,4> CommittedObjectToWorld3x4();

  /// Use `RayQuery.CommittedObjectToWorld4x3()` to obtain `float<4,3>`.
  float<4,3> CommittedObjectToWorld4x3();

  /// Use `RayQuery.CommittedWorldToObject3x4()` to obtain `float<3,4>`.
  float<3,4> CommittedWorldToObject3x4();

  /// Use `RayQuery.CommittedWorldToObject4x3()` to obtain `float<4,3>`.
  float<4,3> CommittedWorldToObject4x3();

  /// Use `RayQuery.CandidateProceduralPrimitiveNonOpaque()` to obtain `bool`.
  bool CandidateProceduralPrimitiveNonOpaque();

  /// Use `RayQuery.CandidateTriangleFrontFace()` to obtain `bool`.
  bool CandidateTriangleFrontFace();

  /// Use `RayQuery.CommittedTriangleFrontFace()` to obtain `bool`.
  bool CommittedTriangleFrontFace();

  /// Use `RayQuery.CandidateTriangleBarycentrics()` to obtain `float2`.
  float2 CandidateTriangleBarycentrics();

  /// Use `RayQuery.CommittedTriangleBarycentrics()` to obtain `float2`.
  float2 CommittedTriangleBarycentrics();

  /// Use `RayQuery.RayFlags()` to obtain `uint`.
  uint RayFlags();

  /// Use `RayQuery.WorldRayOrigin()` to obtain `float3`.
  float3 WorldRayOrigin();

  /// Use `RayQuery.WorldRayDirection()` to obtain `float3`.
  float3 WorldRayDirection();

  /// Use `RayQuery.RayTMin()` to obtain `float`.
  float RayTMin();

  /// Use `RayQuery.CandidateTriangleRayT()` to obtain `float`.
  float CandidateTriangleRayT();

  /// Use `RayQuery.CommittedRayT()` to obtain `float`.
  float CommittedRayT();

  /// Use `RayQuery.CandidateInstanceIndex()` to obtain `uint`.
  uint CandidateInstanceIndex();

  /// Use `RayQuery.CandidateInstanceID()` to obtain `uint`.
  uint CandidateInstanceID();

  /// Use `RayQuery.CandidateGeometryIndex()` to obtain `uint`.
  uint CandidateGeometryIndex();

  /// Use `RayQuery.CandidatePrimitiveIndex()` to obtain `uint`.
  uint CandidatePrimitiveIndex();

  /// Use `RayQuery.CandidateObjectRayOrigin()` to obtain `float3`.
  float3 CandidateObjectRayOrigin();

  /// Use `RayQuery.CandidateObjectRayDirection()` to obtain `float3`.
  float3 CandidateObjectRayDirection();

  /// Use `RayQuery.CommittedInstanceIndex()` to obtain `uint`.
  uint CommittedInstanceIndex();

  /// Use `RayQuery.CommittedInstanceID()` to obtain `uint`.
  uint CommittedInstanceID();

  /// Use `RayQuery.CommittedGeometryIndex()` to obtain `uint`.
  uint CommittedGeometryIndex();

  /// Use `RayQuery.CommittedPrimitiveIndex()` to obtain `uint`.
  uint CommittedPrimitiveIndex();

  /// Use `RayQuery.CommittedObjectRayOrigin()` to obtain `float3`.
  float3 CommittedObjectRayOrigin();

  /// Use `RayQuery.CommittedObjectRayDirection()` to obtain `float3`.
  float3 CommittedObjectRayDirection();

  /// Use `RayQuery.CandidateInstanceContributionToHitGroupIndex()` to obtain `uint`.
  uint CandidateInstanceContributionToHitGroupIndex();

  /// Use `RayQuery.CommittedInstanceContributionToHitGroupIndex()` to obtain `uint`.
  uint CommittedInstanceContributionToHitGroupIndex();

  /// Use `RayQuery.CandidateClusterID()` to obtain `uint`.
  uint CandidateClusterID();

  /// Use `RayQuery.CommittedClusterID()` to obtain `uint`.
  uint CommittedClusterID();

  /// Use `RayQuery.CandidateTriangleObjectPositions()` to obtain `triangle_positions`.
  triangle_positions CandidateTriangleObjectPositions();

  /// Use `RayQuery.CommittedTriangleObjectPositions()` to obtain `triangle_positions`.
  triangle_positions CommittedTriangleObjectPositions();

}
