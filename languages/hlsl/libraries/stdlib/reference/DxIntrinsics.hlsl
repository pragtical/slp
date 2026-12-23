/// Use `IsDebuggingEnabled()` to obtain `bool`.
bool IsDebuggingEnabled();

/// Use `MaybeReorderThread(in DxHitObject HitObject)` for its side effects.
void MaybeReorderThread(in DxHitObject HitObject);

/// Use `MaybeReorderThread(in uint CoherenceHint, in uint NumCoherenceHintBitsFromLSB)` for its side effects.
void MaybeReorderThread(in uint CoherenceHint, in uint NumCoherenceHintBitsFromLSB);

/// Use `MaybeReorderThread(in DxHitObject HitObject, in uint CoherenceHint, in uint NumCoherenceHintBitsFromLSB)` for its side effects.
void MaybeReorderThread(in DxHitObject HitObject, in uint CoherenceHint, in uint NumCoherenceHintBitsFromLSB);

/// Use `__builtin_LinAlg_FillMatrix(out LinAlgMatrix ret, in bool isInputSigned, in numeric value)` for its side effects.
void __builtin_LinAlg_FillMatrix(out LinAlgMatrix ret, in bool isInputSigned, in numeric value);

/// Use `__builtin_LinAlg_CopyConvertMatrix(out LinAlgMatrix ret, in LinAlgMatrix source, in bool transpose)` for its side effects.
void __builtin_LinAlg_CopyConvertMatrix(out LinAlgMatrix ret, in LinAlgMatrix source, in bool transpose);

/// Use `__builtin_LinAlg_MatrixLoadFromDescriptor(out LinAlgMatrix ret, in ByteAddressBuffer buf, in uint offset, in uint stride, in uint layout, in uint align)` for its side effects.
void __builtin_LinAlg_MatrixLoadFromDescriptor(out LinAlgMatrix ret, in ByteAddressBuffer buf, in uint offset, in uint stride, in uint layout, in uint align);

/// Use `__builtin_LinAlg_MatrixLoadFromDescriptor(out LinAlgMatrix ret, in RWByteAddressBuffer buf, in uint offset, in uint stride, in uint layout, in uint align)` for its side effects.
void __builtin_LinAlg_MatrixLoadFromDescriptor(out LinAlgMatrix ret, in RWByteAddressBuffer buf, in uint offset, in uint stride, in uint layout, in uint align);

/// Use `__builtin_LinAlg_MatrixLoadFromMemory(out LinAlgMatrix ret, groupshared LinAlg[] memory, in uint offset, in uint stride, in uint layout)` for its side effects.
void __builtin_LinAlg_MatrixLoadFromMemory(out LinAlgMatrix ret, groupshared LinAlg[] memory, in uint offset, in uint stride, in uint layout);

/// Use `__builtin_LinAlg_MatrixLength(in LinAlgMatrix matrix)` to obtain `uint`.
uint __builtin_LinAlg_MatrixLength(in LinAlgMatrix matrix);

/// Use `__builtin_LinAlg_MatrixGetCoordinate(in LinAlgMatrix matrix, in uint threadLocalIndex)` to obtain `uint2`.
uint2 __builtin_LinAlg_MatrixGetCoordinate(in LinAlgMatrix matrix, in uint threadLocalIndex);

/// Use `__builtin_LinAlg_MatrixGetElement(out LinAlg ret, in LinAlgMatrix matrix, in uint threadLocalIndex)` for its side effects.
void __builtin_LinAlg_MatrixGetElement(out LinAlg ret, in LinAlgMatrix matrix, in uint threadLocalIndex);

/// Use `__builtin_LinAlg_MatrixSetElement(ref LinAlgMatrix ret, in LinAlgMatrix matrix, in uint threadLocalIndex, in LinAlg value)` for its side effects.
void __builtin_LinAlg_MatrixSetElement(ref LinAlgMatrix ret, in LinAlgMatrix matrix, in uint threadLocalIndex, in LinAlg value);

/// Use `__builtin_LinAlg_MatrixStoreToDescriptor(in LinAlgMatrix matrix, in RWByteAddressBuffer buf, in uint offset, in uint stride, in uint layout, in uint align)` for its side effects.
void __builtin_LinAlg_MatrixStoreToDescriptor(in LinAlgMatrix matrix, in RWByteAddressBuffer buf, in uint offset, in uint stride, in uint layout, in uint align);

/// Use `__builtin_LinAlg_MatrixStoreToMemory(in LinAlgMatrix matrix, groupshared LinAlg[] memory, in uint offset, in uint stride, in uint layout)` for its side effects.
void __builtin_LinAlg_MatrixStoreToMemory(in LinAlgMatrix matrix, groupshared LinAlg[] memory, in uint offset, in uint stride, in uint layout);

/// Use `__builtin_LinAlg_MatrixQueryAccumulatorLayout()` to obtain `uint`.
uint __builtin_LinAlg_MatrixQueryAccumulatorLayout();

/// Use `__builtin_LinAlg_MatrixMatrixMultiply(out LinAlgMatrix matrixC, in LinAlgMatrix matrixA, in LinAlgMatrix matrixB)` for its side effects.
void __builtin_LinAlg_MatrixMatrixMultiply(out LinAlgMatrix matrixC, in LinAlgMatrix matrixA, in LinAlgMatrix matrixB);

/// Use `__builtin_LinAlg_MatrixMatrixMultiplyAccumulate(ref LinAlgMatrix matrixR, in LinAlgMatrix matrixA, in LinAlgMatrix matrixB, in LinAlgMatrix matrixC)` for its side effects.
void __builtin_LinAlg_MatrixMatrixMultiplyAccumulate(ref LinAlgMatrix matrixR, in LinAlgMatrix matrixA, in LinAlgMatrix matrixB, in LinAlgMatrix matrixC);

/// Use `__builtin_LinAlg_MatrixAccumulate(ref LinAlgMatrix matrixC, in LinAlgMatrix matrixLHS, in LinAlgMatrix matrixRHS)` for its side effects.
void __builtin_LinAlg_MatrixAccumulate(ref LinAlgMatrix matrixC, in LinAlgMatrix matrixLHS, in LinAlgMatrix matrixRHS);

/// Use `__builtin_LinAlg_MatrixVectorMultiply(out LinAlg<c> ret, in LinAlgMatrix mat, in bool isOutputSigned, in LinAlg<c2> input, in uint inputInterp)` for its side effects.
void __builtin_LinAlg_MatrixVectorMultiply(out LinAlg<c> ret, in LinAlgMatrix mat, in bool isOutputSigned, in LinAlg<c2> input, in uint inputInterp);

/// Use `__builtin_LinAlg_MatrixVectorMultiplyAdd(out LinAlg<c> ret, in LinAlgMatrix mat, in bool isOutputSigned, in LinAlg<c2> input, in uint inputInterp, in LinAlg<c> bias)` for its side effects.
void __builtin_LinAlg_MatrixVectorMultiplyAdd(out LinAlg<c> ret, in LinAlgMatrix mat, in bool isOutputSigned, in LinAlg<c2> input, in uint inputInterp, in LinAlg<c> bias);

/// Use `__builtin_LinAlg_MatrixAccumulateToDescriptor(in LinAlgMatrix matrix, in RWByteAddressBuffer buf, in uint offset, in uint stride, in uint layout, in uint align)` for its side effects.
void __builtin_LinAlg_MatrixAccumulateToDescriptor(in LinAlgMatrix matrix, in RWByteAddressBuffer buf, in uint offset, in uint stride, in uint layout, in uint align);

/// Use `__builtin_LinAlg_MatrixAccumulateToMemory(in LinAlgMatrix matrix, groupshared LinAlg[] memory, in uint offset, in uint stride, in uint layout)` for its side effects.
void __builtin_LinAlg_MatrixAccumulateToMemory(in LinAlgMatrix matrix, groupshared LinAlg[] memory, in uint offset, in uint stride, in uint layout);

/// Use `__builtin_LinAlg_MatrixOuterProduct(out LinAlgMatrix ret, in bool isInputSigned, in LinAlg<c> vecA, in LinAlg<c2> vecB)` for its side effects.
void __builtin_LinAlg_MatrixOuterProduct(out LinAlgMatrix ret, in bool isInputSigned, in LinAlg<c> vecA, in LinAlg<c2> vecB);

/// Use `__builtin_LinAlg_Convert(out LinAlg<c> ret, in LinAlg<c2> vec, in uint input_interp, in uint output_interp)` for its side effects.
void __builtin_LinAlg_Convert(out LinAlg<c> ret, in LinAlg<c2> vec, in uint input_interp, in uint output_interp);

/// Use `__builtin_LinAlg_VectorAccumulateToDescriptor(in RWByteAddressBuffer buf, in uint offset, in uint align, in LinAlg vec)` for its side effects.
void __builtin_LinAlg_VectorAccumulateToDescriptor(in RWByteAddressBuffer buf, in uint offset, in uint align, in LinAlg vec);
