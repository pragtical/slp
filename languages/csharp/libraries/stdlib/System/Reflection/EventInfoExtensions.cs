using System.Reflection;

/// <summary>Use `EventInfoExtensions` from `System.Reflection.EventInfoExtensions`.</summary>
public class EventInfoExtensions {

  /// <summary>Call `EventInfoExtensions.GetAddMethod(eventInfo)` to obtain a `MethodInfo` value.</summary>
  public static MethodInfo GetAddMethod(EventInfo eventInfo);

  /// <summary>Call `EventInfoExtensions.GetAddMethod(eventInfo, nonPublic)` to obtain a `MethodInfo` value.</summary>
  public static MethodInfo GetAddMethod(EventInfo eventInfo, bool nonPublic);

  /// <summary>Call `EventInfoExtensions.GetRaiseMethod(eventInfo)` to obtain a `MethodInfo` value.</summary>
  public static MethodInfo GetRaiseMethod(EventInfo eventInfo);

  /// <summary>Call `EventInfoExtensions.GetRaiseMethod(eventInfo, nonPublic)` to obtain a `MethodInfo` value.</summary>
  public static MethodInfo GetRaiseMethod(EventInfo eventInfo, bool nonPublic);

  /// <summary>Call `EventInfoExtensions.GetRemoveMethod(eventInfo)` to obtain a `MethodInfo` value.</summary>
  public static MethodInfo GetRemoveMethod(EventInfo eventInfo);

  /// <summary>Call `EventInfoExtensions.GetRemoveMethod(eventInfo, nonPublic)` to obtain a `MethodInfo` value.</summary>
  public static MethodInfo GetRemoveMethod(EventInfo eventInfo, bool nonPublic);
}
