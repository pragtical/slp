/// HLSL resource type `FeedbackTexture2D`. Access these operations on a bound resource.
class FeedbackTexture2D {

  /// Use `FeedbackTexture2D.WriteSamplerFeedback(in Texture2D t, in sampler s, in float2 x)` for its side effects.
  void WriteSamplerFeedback(in Texture2D t, in sampler s, in float2 x);

  /// Use `FeedbackTexture2D.WriteSamplerFeedback(in Texture2D t, in sampler s, in float2 x, in float clamp)` for its side effects.
  void WriteSamplerFeedback(in Texture2D t, in sampler s, in float2 x, in float clamp);

  /// Use `FeedbackTexture2D.WriteSamplerFeedbackBias(in Texture2D t, in sampler s, in float2 x, in float bias)` for its side effects.
  void WriteSamplerFeedbackBias(in Texture2D t, in sampler s, in float2 x, in float bias);

  /// Use `FeedbackTexture2D.WriteSamplerFeedbackBias(in Texture2D t, in sampler s, in float2 x, in float bias, in float clamp)` for its side effects.
  void WriteSamplerFeedbackBias(in Texture2D t, in sampler s, in float2 x, in float bias, in float clamp);

  /// Use `FeedbackTexture2D.WriteSamplerFeedbackGrad(in Texture2D t, in sampler s, in float2 x, in float2 ddx, in float2 ddy)` for its side effects.
  void WriteSamplerFeedbackGrad(in Texture2D t, in sampler s, in float2 x, in float2 ddx, in float2 ddy);

  /// Use `FeedbackTexture2D.WriteSamplerFeedbackGrad(in Texture2D t, in sampler s, in float2 x, in float2 ddx, in float2 ddy, in float clamp)` for its side effects.
  void WriteSamplerFeedbackGrad(in Texture2D t, in sampler s, in float2 x, in float2 ddx, in float2 ddy, in float clamp);

  /// Use `FeedbackTexture2D.WriteSamplerFeedbackLevel(in Texture2D t, in sampler s, in float2 x, in float lod)` for its side effects.
  void WriteSamplerFeedbackLevel(in Texture2D t, in sampler s, in float2 x, in float lod);

}
