return {
  ["operators"] = { ".", "::" },
  ["namespace_operators"] = { "::" },
  ["version"] = 1,
  ["language"] = "HLSL",
  ["files"] = { "%.hlsli$", "%.hlsl$" },
  ["words"] = {
    ["keyword"] = "AppendStructuredBuffer CompileShader ComputeShader ConsumeStructuredBuffer DepthStencilState DepthStencilView abort abs acos all any asdouble asfloat asin asint asm asm_fragment asuint atan atan2 break case ceil clamp class clip column_major compile compile_fragment const continue cos cosh countbits cross ddx ddx_coarse ddx_fine ddy ddy_coarse ddy_fine default degrees determinant discard distance do dot dst else errorf exp exp2 export extern f16tof32 f32tof16 faceforward firstbithigh firstbitlow floor fma fmod for frac frexp fwidth groupshared if in inline inout interface isfinite isinf isnan ldexp length lerp linear lit log log10 log2 mad max min modf msad4 mul namespace nointerpolation noise noperspective normalize out packoffset pass pixelfragment pow precise printf radians rcp reflect refract register return reversebits round row_major rsqrt sample saturate shared sign sin sincos sinh smoothstep snorm sqrt stateblock stateblock_state static step struct switch tan tanh transpose trunc typedef uniform unorm unsigned void volatile while",
    ["literal"] = "NULL false true",
    ["type"] = "BlendState Buffer ByteAddressBuffer DomainShader GeometryShader HullShader InputPatch LineStream OutputPatch PixelShader PointStream RWBuffer RWByteAddressBuffer RWStructuredBuffer RWTexture1D RWTexture1DArray RWTexture2D RWTexture2DArray RWTexture3D RasterizerState RenderTargetView SamplerComparisonState SamplerState StructuredBuffer Texture1D Texture1DArray Texture2D Texture2DArray Texture2DMS Texture2DMSArray Texture3D TextureCube TextureCubeArray TriangleStream VertexShader bool cbuffer centroid double dword float fxgroup half int line lineadj matrix min10float min12int min16float min16int min16uint point sampler string tbuffer technique technique10 technique11 texture triangle triangleadj uint vector vertexfragment",
  },
}
