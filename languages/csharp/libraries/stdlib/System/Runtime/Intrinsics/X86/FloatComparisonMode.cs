using System.Runtime.Intrinsics.X86;

/// <summary>Use `FloatComparisonMode` from `System.Runtime.Intrinsics.X86.FloatComparisonMode`.</summary>
public enum FloatComparisonMode {

  /// <summary>_CMP_EQ_OQ.</summary>
  OrderedEqualNonSignaling,

  /// <summary>_CMP_LT_OS.</summary>
  OrderedLessThanSignaling,

  /// <summary>_CMP_LE_OS.</summary>
  OrderedLessThanOrEqualSignaling,

  /// <summary>_CMP_UNORD_Q.</summary>
  UnorderedNonSignaling,

  /// <summary>_CMP_NEQ_UQ.</summary>
  UnorderedNotEqualNonSignaling,

  /// <summary>_CMP_NLT_US.</summary>
  UnorderedNotLessThanSignaling,

  /// <summary>_CMP_NLE_US.</summary>
  UnorderedNotLessThanOrEqualSignaling,

  /// <summary>_CMP_ORD_Q.</summary>
  OrderedNonSignaling,

  /// <summary>_CMP_EQ_UQ.</summary>
  UnorderedEqualNonSignaling,

  /// <summary>_CMP_NGE_US.</summary>
  UnorderedNotGreaterThanOrEqualSignaling,

  /// <summary>_CMP_NGT_US.</summary>
  UnorderedNotGreaterThanSignaling,

  /// <summary>_CMP_FALSE_OQ.</summary>
  OrderedFalseNonSignaling,

  /// <summary>_CMP_NEQ_OQ.</summary>
  OrderedNotEqualNonSignaling,

  /// <summary>_CMP_GE_OS.</summary>
  OrderedGreaterThanOrEqualSignaling,

  /// <summary>_CMP_GT_OS.</summary>
  OrderedGreaterThanSignaling,

  /// <summary>_CMP_TRUE_UQ.</summary>
  UnorderedTrueNonSignaling,

  /// <summary>_CMP_EQ_OS.</summary>
  OrderedEqualSignaling,

  /// <summary>_CMP_LT_OQ.</summary>
  OrderedLessThanNonSignaling,

  /// <summary>_CMP_LE_OQ.</summary>
  OrderedLessThanOrEqualNonSignaling,

  /// <summary>_CMP_UNORD_S.</summary>
  UnorderedSignaling,

  /// <summary>_CMP_NEQ_US.</summary>
  UnorderedNotEqualSignaling,

  /// <summary>_CMP_NLT_UQ.</summary>
  UnorderedNotLessThanNonSignaling,

  /// <summary>_CMP_NLE_UQ.</summary>
  UnorderedNotLessThanOrEqualNonSignaling,

  /// <summary>_CMP_ORD_S.</summary>
  OrderedSignaling,

  /// <summary>_CMP_EQ_US.</summary>
  UnorderedEqualSignaling,

  /// <summary>_CMP_NGE_UQ.</summary>
  UnorderedNotGreaterThanOrEqualNonSignaling,

  /// <summary>_CMP_NGT_UQ.</summary>
  UnorderedNotGreaterThanNonSignaling,

  /// <summary>_CMP_FALSE_OS.</summary>
  OrderedFalseSignaling,

  /// <summary>_CMP_NEQ_OS.</summary>
  OrderedNotEqualSignaling,

  /// <summary>_CMP_GE_OQ.</summary>
  OrderedGreaterThanOrEqualNonSignaling,

  /// <summary>_CMP_GT_OQ.</summary>
  OrderedGreaterThanNonSignaling,

  /// <summary>_CMP_TRUE_US.</summary>
  UnorderedTrueSignaling,
}
