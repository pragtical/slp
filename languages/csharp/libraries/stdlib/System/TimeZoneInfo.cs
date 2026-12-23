using System;

/// <summary>Represents any time zone in the world.</summary>
public class TimeZoneInfo {

  /// <summary>Gets the time difference between the current time zone's standard time and Coordinated Universal Time (UTC).</summary>
  /// <returns>An object that indicates the time difference between the current time zone's standard time and Coordinated Universal Time (UTC).</returns>
  public TimeSpan BaseUtcOffset { get; }

  /// <summary>Gets the display name for the current time zone's daylight saving time.</summary>
  /// <returns>The display name for the time zone's daylight saving time.</returns>
  public string DaylightName { get; }

  /// <summary>Gets the general display name that represents the time zone.</summary>
  /// <returns>The time zone's general display name.</returns>
  public string DisplayName { get; }

  /// <summary>Returns `true` if this TimeZoneInfo object has an IANA ID.</summary>
  public bool HasIanaId { get; }

  /// <summary>Gets the time zone identifier.</summary>
  /// <returns>The time zone identifier.</returns>
  public string Id { get; }

  /// <summary>Gets a `System.TimeZoneInfo` object that represents the local time zone.</summary>
  /// <returns>An object that represents the local time zone.</returns>
  public static TimeZoneInfo Local { get; }

  /// <summary>Gets the display name for the time zone's standard time.</summary>
  /// <returns>The display name of the time zone's standard time.</returns>
  public string StandardName { get; }

  /// <summary>Gets a value indicating whether the time zone has any daylight saving time rules.</summary>
  /// <returns>`true` if the time zone supports daylight saving time; otherwise, `false`.</returns>
  public bool SupportsDaylightSavingTime { get; }

  /// <summary>Gets a `System.TimeZoneInfo` object that represents the Coordinated Universal Time (UTC) zone.</summary>
  /// <returns>An object that represents the Coordinated Universal Time (UTC) zone.</returns>
  public static TimeZoneInfo Utc { get; }

  /// <summary>Clears cached time zone data.</summary>
  public static void ClearCachedData();

  /// <summary>Converts a time to the time in a particular time zone.</summary>
  /// <param name="dateTime">The date and time to convert.</param>
  /// <param name="destinationTimeZone">The time zone to convert `dateTime` to.</param>
  /// <exception cref="T:System.ArgumentException">The value of the `dateTime` parameter represents an invalid time.</exception>
  /// <exception cref="T:System.ArgumentNullException">The value of the `destinationTimeZone` parameter is `null`.</exception>
  /// <returns>The date and time in the destination time zone.</returns>
  public static DateTime ConvertTime(DateTime dateTime, TimeZoneInfo destinationTimeZone);

  /// <summary>Converts a time from one time zone to another.</summary>
  /// <param name="dateTime">The date and time to convert.</param>
  /// <param name="sourceTimeZone">The time zone of `dateTime`.</param>
  /// <param name="destinationTimeZone">The time zone to convert `dateTime` to.</param>
  /// <exception cref="T:System.ArgumentException">The `System.DateTime.Kind` property of the `dateTime` parameter is `System.DateTimeKind.Local`, but the `sourceTimeZone` parameter does not equal `System.DateTimeKind.Local`. -or- The `System.DateTime.Kind` property of the `dateTime` parameter is `System.DateTimeKind.Utc`, but the `sourceTimeZone` parameter does not equal `System.TimeZoneInfo.Utc`. -or- The `dateTime` parameter is an invalid time (that is, it represents a time that does not exist because of a time zone's adjustment rules).</exception>
  /// <exception cref="T:System.ArgumentNullException">The `sourceTimeZone` parameter is `null`. -or- The `destinationTimeZone` parameter is `null`.</exception>
  /// <returns>The date and time in the destination time zone that corresponds to the `dateTime` parameter in the source time zone.</returns>
  public static DateTime ConvertTime(DateTime dateTime, TimeZoneInfo sourceTimeZone, TimeZoneInfo destinationTimeZone);

  /// <summary>Converts a time to the time in a particular time zone.</summary>
  /// <param name="dateTimeOffset">The date and time to convert.</param>
  /// <param name="destinationTimeZone">The time zone to convert `dateTimeOffset` to.</param>
  /// <exception cref="T:System.ArgumentNullException">The value of the `destinationTimeZone` parameter is `null`.</exception>
  /// <returns>The date and time in the destination time zone.</returns>
  public static DateTimeOffset ConvertTime(DateTimeOffset dateTimeOffset, TimeZoneInfo destinationTimeZone);

  /// <summary>Converts a time to the time in another time zone based on the time zone's identifier.</summary>
  /// <param name="dateTime">The date and time to convert.</param>
  /// <param name="destinationTimeZoneId">The identifier of the destination time zone.</param>
  /// <exception cref="T:System.ArgumentNullException">`destinationTimeZoneId` is `null`.</exception>
  /// <exception cref="T:System.InvalidTimeZoneException">The time zone identifier was found, but the registry data is corrupted.</exception>
  /// <exception cref="T:System.Security.SecurityException">The process does not have the permissions required to read from the registry key that contains the time zone information.</exception>
  /// <exception cref="T:System.TimeZoneNotFoundException">The `destinationTimeZoneId` identifier was not found on the local system.</exception>
  /// <returns>The date and time in the destination time zone.</returns>
  public static DateTime ConvertTimeBySystemTimeZoneId(DateTime dateTime, string destinationTimeZoneId);

  /// <summary>Converts a time from one time zone to another based on time zone identifiers.</summary>
  /// <param name="dateTime">The date and time to convert.</param>
  /// <param name="sourceTimeZoneId">The identifier of the source time zone.</param>
  /// <param name="destinationTimeZoneId">The identifier of the destination time zone.</param>
  /// <exception cref="T:System.ArgumentException">The `System.DateTime.Kind` property of the `dateTime` parameter does not correspond to the source time zone. -or- `dateTime` is an invalid time in the source time zone.</exception>
  /// <exception cref="T:System.ArgumentNullException">`sourceTimeZoneId` is `null`. -or- `destinationTimeZoneId` is `null`.</exception>
  /// <exception cref="T:System.InvalidTimeZoneException">The time zone identifiers were found, but the registry data is corrupted.</exception>
  /// <exception cref="T:System.Security.SecurityException">The user does not have the permissions required to read from the registry keys that hold time zone data.</exception>
  /// <exception cref="T:System.TimeZoneNotFoundException">The `sourceTimeZoneId` identifier was not found on the local system. -or- The `destinationTimeZoneId` identifier was not found on the local system.</exception>
  /// <returns>The date and time in the destination time zone that corresponds to the `dateTime` parameter in the source time zone.</returns>
  public static DateTime ConvertTimeBySystemTimeZoneId(DateTime dateTime, string sourceTimeZoneId, string destinationTimeZoneId);

  /// <summary>Converts a time to the time in another time zone based on the time zone's identifier.</summary>
  /// <param name="dateTimeOffset">The date and time to convert.</param>
  /// <param name="destinationTimeZoneId">The identifier of the destination time zone.</param>
  /// <exception cref="T:System.ArgumentNullException">`destinationTimeZoneId` is `null`.</exception>
  /// <exception cref="T:System.InvalidTimeZoneException">The time zone identifier was found but the registry data is corrupted.</exception>
  /// <exception cref="T:System.Security.SecurityException">The process does not have the permissions required to read from the registry key that contains the time zone information.</exception>
  /// <exception cref="T:System.TimeZoneNotFoundException">The `destinationTimeZoneId` identifier was not found on the local system.</exception>
  /// <returns>The date and time in the destination time zone.</returns>
  public static DateTimeOffset ConvertTimeBySystemTimeZoneId(DateTimeOffset dateTimeOffset, string destinationTimeZoneId);

  /// <summary>Converts a Coordinated Universal Time (UTC) to the time in a specified time zone.</summary>
  /// <param name="dateTime">The Coordinated Universal Time (UTC).</param>
  /// <param name="destinationTimeZone">The time zone to convert `dateTime` to.</param>
  /// <exception cref="T:System.ArgumentException">The `System.DateTime.Kind` property of `dateTime` is `System.DateTimeKind.Local`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`destinationTimeZone` is `null`.</exception>
  /// <returns>The date and time in the destination time zone. Its `System.DateTime.Kind` property is `System.DateTimeKind.Utc` if `destinationTimeZone` is `System.TimeZoneInfo.Utc`; otherwise, its `System.DateTime.Kind` property is `System.DateTimeKind.Unspecified`.</returns>
  public static DateTime ConvertTimeFromUtc(DateTime dateTime, TimeZoneInfo destinationTimeZone);

  /// <summary>Converts the specified date and time to Coordinated Universal Time (UTC).</summary>
  /// <param name="dateTime">The date and time to convert.</param>
  /// <exception cref="T:System.ArgumentException">`TimeZoneInfo.Local.IsInvalidDateTime(``dateTime``)` returns `true`.</exception>
  /// <returns>The Coordinated Universal Time (UTC) that corresponds to the `dateTime` parameter. The `System.DateTime` value's `System.DateTime.Kind` property is always set to `System.DateTimeKind.Utc`.</returns>
  public static DateTime ConvertTimeToUtc(DateTime dateTime);

  /// <summary>Converts the time in a specified time zone to Coordinated Universal Time (UTC).</summary>
  /// <param name="dateTime">The date and time to convert.</param>
  /// <param name="sourceTimeZone">The time zone of `dateTime`.</param>
  /// <exception cref="T:System.ArgumentException">`dateTime`.`Kind` is `System.DateTimeKind.Utc` and `sourceTimeZone` does not equal `System.TimeZoneInfo.Utc`. -or- `dateTime`.`Kind` is `System.DateTimeKind.Local` and `sourceTimeZone` does not equal `System.TimeZoneInfo.Local`. -or- `sourceTimeZone``.IsInvalidDateTime(``dateTime``)` returns `true`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`sourceTimeZone` is `null`.</exception>
  /// <returns>The Coordinated Universal Time (UTC) that corresponds to the `dateTime` parameter. The `System.DateTime` object's `System.DateTime.Kind` property is always set to `System.DateTimeKind.Utc`.</returns>
  public static DateTime ConvertTimeToUtc(DateTime dateTime, TimeZoneInfo sourceTimeZone);

  /// <summary>Creates a custom time zone with a specified identifier, an offset from Coordinated Universal Time (UTC), a display name, and a standard time display name.</summary>
  /// <param name="id">The time zone's identifier.</param>
  /// <param name="baseUtcOffset">An object that represents the time difference between this time zone and Coordinated Universal Time (UTC).</param>
  /// <param name="displayName">The display name of the new time zone.</param>
  /// <param name="standardDisplayName">The name of the new time zone's standard time.</param>
  /// <exception cref="T:System.ArgumentNullException">The `id` parameter is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `id` parameter is an empty string (""). -or- The `baseUtcOffset` parameter does not represent a whole number of minutes.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `baseUtcOffset` parameter is greater than 14 hours or less than -14 hours.</exception>
  /// <returns>The new time zone.</returns>
  public static TimeZoneInfo CreateCustomTimeZone(string id, TimeSpan baseUtcOffset, string displayName, string standardDisplayName);

  /// <summary>Creates a custom time zone with a specified identifier, an offset from Coordinated Universal Time (UTC), a display name, a standard time name, a daylight saving time name, and daylight saving time rules.</summary>
  /// <param name="id">The time zone's identifier.</param>
  /// <param name="baseUtcOffset">An object that represents the time difference between this time zone and Coordinated Universal Time (UTC).</param>
  /// <param name="displayName">The display name of the new time zone.</param>
  /// <param name="standardDisplayName">The new time zone's standard time name.</param>
  /// <param name="daylightDisplayName">The daylight saving time name of the new time zone.</param>
  /// <param name="adjustmentRules">An array that augments the base UTC offset for a particular period.</param>
  /// <exception cref="T:System.ArgumentNullException">The `id` parameter is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `id` parameter is an empty string (""). -or- The `baseUtcOffset` parameter does not represent a whole number of minutes.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `baseUtcOffset` parameter is greater than 14 hours or less than -14 hours.</exception>
  /// <exception cref="T:System.InvalidTimeZoneException">The adjustment rules specified in the `adjustmentRules` parameter overlap. -or- The adjustment rules specified in the `adjustmentRules` parameter are not in chronological order. -or- One or more elements in `adjustmentRules` are `null`. -or- A date can have multiple adjustment rules applied to it. -or- The sum of the `baseUtcOffset` parameter and the `System.TimeZoneInfo.AdjustmentRule.DaylightDelta` value of one or more objects in the `adjustmentRules` array is greater than 14 hours or less than -14 hours.</exception>
  /// <returns>A `System.TimeZoneInfo` object that represents the new time zone.</returns>
  public static TimeZoneInfo CreateCustomTimeZone(string id, TimeSpan baseUtcOffset, string displayName, string standardDisplayName, string daylightDisplayName, AdjustmentRule[] adjustmentRules);

  /// <summary>Creates a custom time zone with a specified identifier, an offset from Coordinated Universal Time (UTC), a display name, a standard time name, a daylight saving time name, daylight saving time rules, and a value that indicates whether the returned object reflects daylight saving time information.</summary>
  /// <param name="id">The time zone's identifier.</param>
  /// <param name="baseUtcOffset">A `System.TimeSpan` object that represents the time difference between this time zone and Coordinated Universal Time (UTC).</param>
  /// <param name="displayName">The display name of the new time zone.</param>
  /// <param name="standardDisplayName">The standard time name of the new time zone.</param>
  /// <param name="daylightDisplayName">The daylight saving time name of the new time zone.</param>
  /// <param name="adjustmentRules">An array of `System.TimeZoneInfo.AdjustmentRule` objects that augment the base UTC offset for a particular period.</param>
  /// <param name="disableDaylightSavingTime">`true` to discard any daylight saving time-related information present in `adjustmentRules` with the new object; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentNullException">The `id` parameter is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `id` parameter is an empty string (""). -or- The `baseUtcOffset` parameter does not represent a whole number of minutes.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `baseUtcOffset` parameter is greater than 14 hours or less than -14 hours.</exception>
  /// <exception cref="T:System.InvalidTimeZoneException">The adjustment rules specified in the `adjustmentRules` parameter overlap. -or- The adjustment rules specified in the `adjustmentRules` parameter are not in chronological order. -or- One or more elements in `adjustmentRules` are `null`. -or- A date can have multiple adjustment rules applied to it. -or- The sum of the `baseUtcOffset` parameter and the `System.TimeZoneInfo.AdjustmentRule.DaylightDelta` value of one or more objects in the `adjustmentRules` array is greater than 14 hours or less than -14 hours.</exception>
  /// <returns>The new time zone. If the `disableDaylightSavingTime` parameter is `true`, the returned object has no daylight saving time data.</returns>
  public static TimeZoneInfo CreateCustomTimeZone(string id, TimeSpan baseUtcOffset, string displayName, string standardDisplayName, string daylightDisplayName, AdjustmentRule[] adjustmentRules, bool disableDaylightSavingTime);

  /// <summary>Determines whether the current `System.TimeZoneInfo` object and another object are equal.</summary>
  /// <param name="obj">A second object to compare with the current object.</param>
  /// <returns>`true` if `obj` is a `System.TimeZoneInfo` object that is equal to the current instance; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Determines whether the current `System.TimeZoneInfo` object and another `System.TimeZoneInfo` object are equal.</summary>
  /// <param name="other">A second object to compare with the current object.</param>
  /// <returns>`true` if the two `System.TimeZoneInfo` objects are equal; otherwise, `false`.</returns>
  public bool Equals(TimeZoneInfo other);

  /// <summary>Returns a `System.TimeZoneInfo` object based on its identifier.</summary>
  /// <param name="id">The time zone identifier, which corresponds to the `System.TimeZoneInfo.Id` property.</param>
  /// <exception cref="T:System.OutOfMemoryException">The system does not have enough memory to hold information about the time zone.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `id` parameter is `null`.</exception>
  /// <exception cref="T:System.TimeZoneNotFoundException">The time zone identifier specified by `id` was not found. This means that a time zone identifier whose name matches `id` does not exist, or that the identifier exists but does not contain any time zone data.</exception>
  /// <exception cref="T:System.Security.SecurityException">The process does not have the permissions required to read from the registry key that contains the time zone information.</exception>
  /// <exception cref="T:System.InvalidTimeZoneException">The time zone identifier was found, but the registry data is corrupted.</exception>
  /// <returns>An object whose identifier is the value of the `id` parameter.</returns>
  public static TimeZoneInfo FindSystemTimeZoneById(string id);

  /// <summary>Deserializes a string to re-create an original serialized `System.TimeZoneInfo` object.</summary>
  /// <param name="source">The string representation of the serialized `System.TimeZoneInfo` object.</param>
  /// <exception cref="T:System.ArgumentException">The `source` parameter is `System.String.Empty`.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `source` parameter is a null string.</exception>
  /// <exception cref="T:System.Runtime.Serialization.SerializationException">The source parameter cannot be deserialized back into a `System.TimeZoneInfo` object.</exception>
  /// <returns>The original serialized object.</returns>
  public static TimeZoneInfo FromSerializedString(string source);

  /// <summary>Retrieves an array of `System.TimeZoneInfo.AdjustmentRule` objects that apply to the current `System.TimeZoneInfo` object.</summary>
  /// <exception cref="T:System.OutOfMemoryException">The system does not have enough memory to make an in-memory copy of the adjustment rules.</exception>
  /// <returns>An array of objects for this time zone.</returns>
  public AdjustmentRule[] GetAdjustmentRules();

  /// <summary>Returns information about the possible dates and times that an ambiguous date and time can be mapped to.</summary>
  /// <param name="dateTime">A date and time.</param>
  /// <exception cref="T:System.ArgumentException">`dateTime` is not an ambiguous time.</exception>
  /// <returns>An array of objects that represents possible Coordinated Universal Time (UTC) offsets that a particular date and time can be mapped to.</returns>
  public TimeSpan[] GetAmbiguousTimeOffsets(DateTime dateTime);

  /// <summary>Returns information about the possible dates and times that an ambiguous date and time can be mapped to.</summary>
  /// <param name="dateTimeOffset">A date and time.</param>
  /// <exception cref="T:System.ArgumentException">`dateTimeOffset` is not an ambiguous time.</exception>
  /// <returns>An array of objects that represents possible Coordinated Universal Time (UTC) offsets that a particular date and time can be mapped to.</returns>
  public TimeSpan[] GetAmbiguousTimeOffsets(DateTimeOffset dateTimeOffset);

  /// <summary>Serves as a hash function for hashing algorithms and data structures such as hash tables.</summary>
  /// <returns>A 32-bit signed integer that serves as the hash code for this `System.TimeZoneInfo` object.</returns>
  public int GetHashCode();

  /// <summary>Returns a sorted collection of all the time zones about which information is available on the local system.</summary>
  /// <exception cref="T:System.OutOfMemoryException">There is insufficient memory to store all time zone information.</exception>
  /// <exception cref="T:System.Security.SecurityException">The user does not have permission to read from the registry keys that contain time zone information.</exception>
  /// <returns>A read-only collection of `System.TimeZoneInfo` objects.</returns>
  public static ReadOnlyCollection<TimeZoneInfo> GetSystemTimeZones();

  /// <summary>Returns a `System.Collections.ObjectModel.ReadOnlyCollection` containing all valid TimeZone's from the local machine. This method does not throw TimeZoneNotFoundException or InvalidTimeZoneException.</summary>
  /// <param name="skipSorting">If `true`, The collection returned may not necessarily be sorted.</param>
  public static ReadOnlyCollection<TimeZoneInfo> GetSystemTimeZones(bool skipSorting);

  /// <summary>Calculates the offset or difference between the time in this time zone and Coordinated Universal Time (UTC) for a particular date and time.</summary>
  /// <param name="dateTime">The date and time to determine the offset for.</param>
  /// <returns>An object that indicates the time difference between the two time zones.</returns>
  public TimeSpan GetUtcOffset(DateTime dateTime);

  /// <summary>Calculates the offset or difference between the time in this time zone and Coordinated Universal Time (UTC) for a particular date and time.</summary>
  /// <param name="dateTimeOffset">The date and time to determine the offset for.</param>
  /// <returns>An object that indicates the time difference between Coordinated Universal Time (UTC) and the current time zone.</returns>
  public TimeSpan GetUtcOffset(DateTimeOffset dateTimeOffset);

  /// <summary>Indicates whether the current object and another `System.TimeZoneInfo` object have the same adjustment rules.</summary>
  /// <param name="other">A second object to compare with the current `System.TimeZoneInfo` object.</param>
  /// <exception cref="T:System.ArgumentNullException">The `other` parameter is `null`.</exception>
  /// <returns>`true` if the two time zones have identical adjustment rules and an identical base offset; otherwise, `false`.</returns>
  public bool HasSameRules(TimeZoneInfo other);

  /// <summary>Determines whether a particular date and time in a particular time zone is ambiguous and can be mapped to two or more Coordinated Universal Time (UTC) times.</summary>
  /// <param name="dateTime">A date and time value.</param>
  /// <exception cref="T:System.ArgumentException">The `System.DateTime.Kind` property of the `dateTime` value is `System.DateTimeKind.Local` and `dateTime` is an invalid time.</exception>
  /// <returns>`true` if the `dateTime` parameter is ambiguous; otherwise, `false`.</returns>
  public bool IsAmbiguousTime(DateTime dateTime);

  /// <summary>Determines whether a particular date and time in a particular time zone is ambiguous and can be mapped to two or more Coordinated Universal Time (UTC) times.</summary>
  /// <param name="dateTimeOffset">A date and time.</param>
  /// <returns>`true` if the `dateTimeOffset` parameter is ambiguous in the current time zone; otherwise, `false`.</returns>
  public bool IsAmbiguousTime(DateTimeOffset dateTimeOffset);

  /// <summary>Indicates whether a specified date and time falls in the range of daylight saving time for the time zone of the current `System.TimeZoneInfo` object.</summary>
  /// <param name="dateTime">A date and time value.</param>
  /// <exception cref="T:System.ArgumentException">The `System.DateTime.Kind` property of the `dateTime` value is `System.DateTimeKind.Local` and `dateTime` is an invalid time.</exception>
  /// <returns>`true` if the `dateTime` parameter is a daylight saving time; otherwise, `false`.</returns>
  public bool IsDaylightSavingTime(DateTime dateTime);

  /// <summary>Indicates whether a specified date and time falls in the range of daylight saving time for the time zone of the current `System.TimeZoneInfo` object.</summary>
  /// <param name="dateTimeOffset">A date and time value.</param>
  /// <returns>`true` if the `dateTimeOffset` parameter is a daylight saving time; otherwise, `false`.</returns>
  public bool IsDaylightSavingTime(DateTimeOffset dateTimeOffset);

  /// <summary>Indicates whether a particular date and time is invalid.</summary>
  /// <param name="dateTime">A date and time value.</param>
  /// <returns>`true` if `dateTime` is invalid; otherwise, `false`.</returns>
  public bool IsInvalidTime(DateTime dateTime);

  /// <summary>Converts the current `System.TimeZoneInfo` object to a serialized string.</summary>
  /// <returns>A string that represents the current `System.TimeZoneInfo` object.</returns>
  public string ToSerializedString();

  /// <summary>Returns the current `System.TimeZoneInfo` object's display name.</summary>
  /// <returns>The value of the `System.TimeZoneInfo.DisplayName` property of the current `System.TimeZoneInfo` object.</returns>
  public string ToString();

  /// <summary>Tries to convert an IANA time zone ID to a Windows ID.</summary>
  /// <param name="ianaId">The IANA time zone ID.</param>
  /// <param name="windowsId">When this method returns, contains the Windows ID that corresponds to the specified IANA ID.</param>
  /// <returns>`true` if the ID conversion succeeded, `false` otherwise.</returns>
  public static bool TryConvertIanaIdToWindowsId(string ianaId, out string windowsId);

  /// <summary>Tries to convert a Windows time zone ID to an IANA ID.</summary>
  /// <param name="windowsId">The Windows time zone ID.</param>
  /// <param name="region">The ISO 3166 code for the country/region.</param>
  /// <param name="ianaId">When this method returns, contains the IANA ID that corresponds to the specified Windows ID.</param>
  /// <returns>`true` if the ID conversion succeeded, `false` otherwise.</returns>
  public static bool TryConvertWindowsIdToIanaId(string windowsId, string region, out string ianaId);

  /// <summary>Tries to convert a Windows time zone ID to an IANA ID.</summary>
  /// <param name="windowsId">The Windows time zone ID.</param>
  /// <param name="ianaId">When this method returns, contains the IANA ID that corresponds to the specified Windows ID.</param>
  /// <returns>`true` if the ID conversion succeeded, `false` otherwise.</returns>
  public static bool TryConvertWindowsIdToIanaId(string windowsId, out string ianaId);

  /// <summary>Retrieves a `System.TimeZoneInfo` object by time zone name.</summary>
  /// <param name="id">The time zone name.</param>
  /// <param name="timeZoneInfo">When this method returns, contains the retrieved `System.TimeZoneInfo` or `null` if no valid time zone was found.</param>
  /// <returns>`true` if the `System.TimeZoneInfo` object was successfully retrieved; otherwise, `false`.</returns>
  public static bool TryFindSystemTimeZoneById(string id, out TimeZoneInfo timeZoneInfo);

  /// <summary>Provides information about a time zone adjustment, such as the transition to and from daylight saving time.</summary>
  public class AdjustmentRule {

    /// <summary>Gets the time difference with the base UTC offset for the time zone during the adjustment-rule period.</summary>
    /// <returns>A `System.TimeSpan` instance representing the time difference.</returns>
    public TimeSpan BaseUtcOffsetDelta { get; }

    /// <summary>Gets the date when the adjustment rule ceases to be in effect.</summary>
    /// <returns>A `System.DateTime` value that indicates the end date of the adjustment rule.</returns>
    public DateTime DateEnd { get; }

    /// <summary>Gets the date when the adjustment rule takes effect.</summary>
    /// <returns>A `System.DateTime` value that indicates when the adjustment rule takes effect.</returns>
    public DateTime DateStart { get; }

    /// <summary>Gets the amount of time that is required to form the time zone's daylight saving time. This amount of time is added to the time zone's offset from Coordinated Universal Time (UTC).</summary>
    /// <returns>A `System.TimeSpan` object that indicates the amount of time to add to the standard time changes as a result of the adjustment rule.</returns>
    public TimeSpan DaylightDelta { get; }

    /// <summary>Gets information about the annual transition from daylight saving time back to standard time.</summary>
    /// <returns>A `System.TimeZoneInfo.TransitionTime` object that defines the annual transition from daylight saving time back to the time zone's standard time.</returns>
    public TransitionTime DaylightTransitionEnd { get; }

    /// <summary>Gets information about the annual transition from standard time to daylight saving time.</summary>
    /// <returns>A `System.TimeZoneInfo.TransitionTime` object that defines the annual transition from a time zone's standard time to daylight saving time.</returns>
    public TransitionTime DaylightTransitionStart { get; }

    /// <summary>Creates a new adjustment rule for a particular time zone.</summary>
    /// <param name="dateStart">The effective date of the adjustment rule. If the value of the `dateStart` parameter is `DateTime.MinValue.Date`, this is the first adjustment rule in effect for a time zone.</param>
    /// <param name="dateEnd">The last date that the adjustment rule is in force. If the value of the `dateEnd` parameter is `DateTime.MaxValue.Date`, the adjustment rule has no end date.</param>
    /// <param name="daylightDelta">The time change that results from the adjustment. This value is added to the time zone's `System.TimeZoneInfo.BaseUtcOffset` property to obtain the correct daylight offset from Coordinated Universal Time (UTC). This value can range from -14 to 14.</param>
    /// <param name="daylightTransitionStart">An object that defines the start of daylight saving time.</param>
    /// <param name="daylightTransitionEnd">An object that defines the end of daylight saving time.</param>
    /// <exception cref="T:System.ArgumentException">The `System.DateTime.Kind` property of the `dateStart` or `dateEnd` parameter does not equal `System.DateTimeKind.Unspecified`. -or- The `daylightTransitionStart` parameter is equal to the `daylightTransitionEnd` parameter. -or- The `dateStart` or `dateEnd` parameter includes a time of day value.</exception>
    /// <exception cref="T:System.ArgumentOutOfRangeException">`dateEnd` is earlier than `dateStart`. -or- `daylightDelta` is less than -14 or greater than 14. -or- The `System.TimeSpan.Milliseconds` property of the `daylightDelta` parameter is not equal to 0. -or- The `System.TimeSpan.Ticks` property of the `daylightDelta` parameter does not equal a whole number of seconds.</exception>
    /// <returns>An object that represents the new adjustment rule.</returns>
    public static AdjustmentRule CreateAdjustmentRule(DateTime dateStart, DateTime dateEnd, TimeSpan daylightDelta, TransitionTime daylightTransitionStart, TransitionTime daylightTransitionEnd);

    /// <summary>Creates a new adjustment rule for a particular time zone.</summary>
    /// <param name="dateStart">The effective date of the adjustment rule. If the value is `DateTime.MinValue.Date`, this is the first adjustment rule in effect for a time zone.</param>
    /// <param name="dateEnd">The last date that the adjustment rule is in force. If the value is `DateTime.MaxValue.Date`, the adjustment rule has no end date.</param>
    /// <param name="daylightDelta">The time change that results from the adjustment. This value is added to the time zone's `System.TimeZoneInfo.BaseUtcOffset` and `System.TimeZoneInfo.AdjustmentRule.BaseUtcOffsetDelta` properties to obtain the correct daylight offset from Coordinated Universal Time (UTC). This value can range from -14 to 14.</param>
    /// <param name="daylightTransitionStart">The start of daylight saving time.</param>
    /// <param name="daylightTransitionEnd">The end of daylight saving time.</param>
    /// <param name="baseUtcOffsetDelta">The time difference with the base UTC offset for the time zone during the adjustment-rule period.</param>
    /// <returns>The new adjustment rule.</returns>
    public static AdjustmentRule CreateAdjustmentRule(DateTime dateStart, DateTime dateEnd, TimeSpan daylightDelta, TransitionTime daylightTransitionStart, TransitionTime daylightTransitionEnd, TimeSpan baseUtcOffsetDelta);

    /// <summary>Indicates whether the current instance is equal to another instance.</summary>
    /// <param name="obj">An instance to compare with this instance.</param>
    /// <returns>`true` if the current instance is equal to the other instance; otherwise, `false`.</returns>
    public bool Equals(object obj);

    /// <summary>Determines whether the current `System.TimeZoneInfo.AdjustmentRule` object is equal to a second `System.TimeZoneInfo.AdjustmentRule` object.</summary>
    /// <param name="other">The object to compare with the current object.</param>
    /// <returns>`true` if both `System.TimeZoneInfo.AdjustmentRule` objects have equal values; otherwise, `false`.</returns>
    public bool Equals(AdjustmentRule other);

    /// <summary>Serves as a hash function for hashing algorithms and data structures such as hash tables.</summary>
    /// <returns>A 32-bit signed integer that serves as the hash code for the current `System.TimeZoneInfo.AdjustmentRule` object.</returns>
    public int GetHashCode();
  }

  /// <summary>Provides information about a specific time change, such as the change from daylight saving time to standard time or vice versa, in a particular time zone.</summary>
  public struct TransitionTime {

    /// <summary>Gets the day on which the time change occurs.</summary>
    /// <returns>The day on which the time change occurs.</returns>
    public int Day { get; }

    /// <summary>Gets the day of the week on which the time change occurs.</summary>
    /// <returns>The day of the week on which the time change occurs.</returns>
    public DayOfWeek DayOfWeek { get; }

    /// <summary>Gets a value indicating whether the time change occurs at a fixed date and time (such as November 1) or a floating date and time (such as the last Sunday of October).</summary>
    /// <returns>`true` if the time change rule is fixed-date; `false` if the time change rule is floating-date.</returns>
    public bool IsFixedDateRule { get; }

    /// <summary>Gets the month in which the time change occurs.</summary>
    /// <returns>The month in which the time change occurs.</returns>
    public int Month { get; }

    /// <summary>Gets the hour, minute, and second at which the time change occurs.</summary>
    /// <returns>The time of day at which the time change occurs.</returns>
    public DateTime TimeOfDay { get; }

    /// <summary>Gets the week of the month in which a time change occurs.</summary>
    /// <returns>The week of the month in which the time change occurs.</returns>
    public int Week { get; }

    /// <summary>Defines a time change that uses a fixed-date rule (that is, a time change that occurs on a specific day of a specific month).</summary>
    /// <param name="timeOfDay">The time at which the time change occurs. This parameter corresponds to the `System.TimeZoneInfo.TransitionTime.TimeOfDay` property.</param>
    /// <param name="month">The month in which the time change occurs. This parameter corresponds to the `System.TimeZoneInfo.TransitionTime.Month` property.</param>
    /// <param name="day">The day of the month on which the time change occurs. This parameter corresponds to the `System.TimeZoneInfo.TransitionTime.Day` property.</param>
    /// <exception cref="T:System.ArgumentException">The `timeOfDay` parameter has a non-default date component. -or- The `timeOfDay` parameter's `System.DateTime.Kind` property is not `System.DateTimeKind.Unspecified`. -or- The `timeOfDay` parameter does not represent a whole number of milliseconds.</exception>
    /// <exception cref="T:System.ArgumentOutOfRangeException">The `month` parameter is less than 1 or greater than 12. -or- The `day` parameter is less than 1 or greater than 31.</exception>
    /// <returns>Data about the time change.</returns>
    public static TransitionTime CreateFixedDateRule(DateTime timeOfDay, int month, int day);

    /// <summary>Defines a time change that uses a floating-date rule (that is, a time change that occurs on a specific day of a specific week of a specific month).</summary>
    /// <param name="timeOfDay">The time at which the time change occurs. This parameter corresponds to the `System.TimeZoneInfo.TransitionTime.TimeOfDay` property.</param>
    /// <param name="month">The month in which the time change occurs. This parameter corresponds to the `System.TimeZoneInfo.TransitionTime.Month` property.</param>
    /// <param name="week">The week of the month in which the time change occurs. Its value can range from 1 to 5, with 5 representing the last week of the month. This parameter corresponds to the `System.TimeZoneInfo.TransitionTime.Week` property.</param>
    /// <param name="dayOfWeek">The day of the week on which the time change occurs. This parameter corresponds to the `System.TimeZoneInfo.TransitionTime.DayOfWeek` property.</param>
    /// <exception cref="T:System.ArgumentException">The `timeOfDay` parameter has a non-default date component. -or- The `timeOfDay` parameter does not represent a whole number of milliseconds. -or- The `timeOfDay` parameter's `System.DateTime.Kind` property is not `System.DateTimeKind.Unspecified`.</exception>
    /// <exception cref="T:System.ArgumentOutOfRangeException">`month` is less than 1 or greater than 12. -or- `week` is less than 1 or greater than 5. -or- The `dayOfWeek` parameter is not a member of the `System.DayOfWeek` enumeration.</exception>
    /// <returns>Data about the time change.</returns>
    public static TransitionTime CreateFloatingDateRule(DateTime timeOfDay, int month, int week, DayOfWeek dayOfWeek);

    /// <summary>Determines whether an object has identical values to the current `System.TimeZoneInfo.TransitionTime` object.</summary>
    /// <param name="obj">An object to compare with the current `System.TimeZoneInfo.TransitionTime` object.</param>
    /// <returns>`true` if the two objects are equal; otherwise, `false`.</returns>
    public bool Equals(object obj);

    /// <summary>Determines whether the current `System.TimeZoneInfo.TransitionTime` object has identical values to a second `System.TimeZoneInfo.TransitionTime` object.</summary>
    /// <param name="other">An object to compare to the current instance.</param>
    /// <returns>`true` if the two objects have identical property values; otherwise, `false`.</returns>
    public bool Equals(TransitionTime other);

    /// <summary>Serves as a hash function for hashing algorithms and data structures such as hash tables.</summary>
    /// <returns>A 32-bit signed integer that serves as the hash code for this `System.TimeZoneInfo.TransitionTime` object.</returns>
    public int GetHashCode();
  }
}
