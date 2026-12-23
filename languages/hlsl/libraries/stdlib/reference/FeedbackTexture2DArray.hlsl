/// HLSL resource type `FeedbackTexture2DArray`. Access these operations on a bound resource.
class FeedbackTexture2DArray {

  /// Use `FeedbackTexture2DArray.WriteSamplerFeedback(in Texture2DArray t, in sampler s, in float3 x)` for its side effects.
  void WriteSamplerFeedback(in Texture2DArray t, in sampler s, in float3 x);

  /// Use `FeedbackTexture2DArray.WriteSamplerFeedback(in Texture2DArray t, in sampler s, in float3 x, in float clamp)` for its side effects.
  void WriteSamplerFeedback(in Texture2DArray t, in sampler s, in float3 x, in float clamp);

  /// Use `FeedbackTexture2DArray.WriteSamplerFeedbackBias(in Texture2DArray t, in sampler s, in float3 x, in float bias)` for its side effects.
  void WriteSamplerFeedbackBias(in Texture2DArray t, in sampler s, in float3 x, in float bias);

  /// Use `FeedbackTexture2DArray.WriteSamplerFeedbackBias(in Texture2DArray t, in sampler s, in float3 x, in float bias, in float clamp)` for its side effects.
  void WriteSamplerFeedbackBias(in Texture2DArray t, in sampler s, in float3 x, in float bias, in float clamp);

  /// Use `FeedbackTexture2DArray.WriteSamplerFeedbackGrad(in Texture2DArray t, in sampler s, in float3 x, in float2 ddx, in float2 ddy)` for its side effects.
  void WriteSamplerFeedbackGrad(in Texture2DArray t, in sampler s, in float3 x, in float2 ddx, in float2 ddy);

  /// Use `FeedbackTexture2DArray.WriteSamplerFeedbackGrad(in Texture2DArray t, in sampler s, in float3 x, in float2 ddx, in float2 ddy, in float clamp)` for its side effects.
  void WriteSamplerFeedbackGrad(in Texture2DArray t, in sampler s, in float3 x, in float2 ddx, in float2 ddy, in float clamp);

  /// Use `FeedbackTexture2DArray.WriteSamplerFeedbackLevel(in Texture2DArray t, in sampler s, in float3 x, in float lod)` for its side effects.
  void WriteSamplerFeedbackLevel(in Texture2DArray t, in sampler s, in float3 x, in float lod);

}
