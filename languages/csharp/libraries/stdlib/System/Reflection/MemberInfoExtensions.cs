using System.Reflection;

/// <summary>Use `MemberInfoExtensions` from `System.Reflection.MemberInfoExtensions`.</summary>
public class MemberInfoExtensions {

  /// <summary>Gets a metadata token for the given member, if available.</summary>
  /// <param name="member">The member from which to retrieve the token, as reftype.</param>
  /// <exception cref="T:System.InvalidOperationException">There is no metadata token available.</exception>
  /// <returns>An integer representing the metadata token. The returned token is never nil. If unavailable, an exception is thrown.</returns>
  public static int GetMetadataToken(MemberInfo member);

  /// <summary>Returns a value that indicates whether a metadata token is available for the specified member.</summary>
  /// <param name="member">The member to analyze, as reftype.</param>
  /// <returns>`true` if there is a metadata token available for the given member; otherwise, `false`.</returns>
  public static bool HasMetadataToken(MemberInfo member);
}
