using System.Xml;

/// <summary>A unique identifier optimized for Guids.</summary>
public class UniqueId {

  /// <summary>Gets the length of the string representation of the `System.Xml.UniqueId`.</summary>
  /// <returns>The length of the string representation of the `System.Xml.UniqueId`.</returns>
  public int CharArrayLength { get; }

  /// <summary>Indicates whether the `System.Xml.UniqueId` is a `System.Guid`.</summary>
  /// <returns>`true` if the `System.Xml.UniqueId` is a `System.Guid`; otherwise `false`.</returns>
  public bool IsGuid { get; }

  /// <summary>Creates a new instance of this class with a new, unique Guid.</summary>
  public UniqueId();

  /// <summary>Creates a new instance of this class using a byte array that represents a `System.Guid`.</summary>
  /// <param name="guid">A byte array that represents a `System.Guid`.</param>
  /// <exception cref="T:System.ArgumentNullException">`guid` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`guid` provides less than 16 valid bytes.</exception>
  public UniqueId(byte[] guid);

  /// <summary>Creates a new instance of this class starting from an offset within a `byte` array that represents a `System.Guid`.</summary>
  /// <param name="guid">A `byte` array that represents a `System.Guid`.</param>
  /// <param name="offset">Offset position within the `byte` array that represents a `System.Guid`.</param>
  /// <exception cref="T:System.ArgumentNullException">`guid` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` less than zero or greater than the length of the array.</exception>
  /// <exception cref="T:System.ArgumentException">`guid` and `offset` provide less than 16 valid bytes.</exception>
  public UniqueId(byte[] guid, int offset);

  /// <summary>Creates a new instance of this class starting from an offset within a `char` using a specified number of entries.</summary>
  /// <param name="chars">A `char` array that represents a `System.Guid`.</param>
  /// <param name="offset">Offset position within the `char` array that represents a `System.Guid`.</param>
  /// <param name="count">Number of array entries to use, starting from `offset`.</param>
  /// <exception cref="T:System.ArgumentNullException">`chars` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` less than zero or greater than the length of the array. -or- `count` less than zero or greater than the length of the array minus `offset`.</exception>
  /// <exception cref="T:System.FormatException">`count` equals zero.</exception>
  public UniqueId(char[] chars, int offset, int count);

  /// <summary>Creates a new instance of this class using a `System.Guid`.</summary>
  /// <param name="guid">A `System.Guid`.</param>
  /// <exception cref="T:System.ArgumentNullException">`guid` is `null`.</exception>
  public UniqueId(Guid guid);

  /// <summary>Creates a new instance of this class using a string.</summary>
  /// <param name="value">A string used to generate the `System.Xml.UniqueId`.</param>
  /// <exception cref="T:System.ArgumentNullException">`value` is `null`.</exception>
  /// <exception cref="T:System.FormatException">Length of `value` is zero.</exception>
  public UniqueId(string value);

  /// <summary>Tests whether an object equals this `System.Xml.UniqueId`.</summary>
  /// <param name="obj">The object to compare.</param>
  /// <returns>`true` if the object equals this `System.Xml.UniqueId`; otherwise `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Creates a hash-code representation of this `System.Xml.UniqueId`.</summary>
  /// <returns>An integer hash-code representation of this `System.Xml.UniqueId`.</returns>
  public int GetHashCode();

  /// <summary>Puts the `System.Xml.UniqueId` value into a `char` array.</summary>
  /// <param name="chars">The `char` array.</param>
  /// <param name="offset">The position in the `char` array to start inserting the `System.Xml.UniqueId` value.</param>
  /// <exception cref="T:System.ArgumentNullException">`chars` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` less than zero or greater than the length of the array.</exception>
  /// <returns>The number of entries in the `char` array filled by the `System.Xml.UniqueId` value.</returns>
  public int ToCharArray(char[] chars, int offset);

  /// <summary>Displays the `System.Xml.UniqueId` value in string format.</summary>
  /// <returns>A string representation of the `System.Xml.UniqueId` value.</returns>
  public string ToString();

  /// <summary>Tries to get the value of the `System.Xml.UniqueId` as a `System.Guid` and store it in the given byte array at the specified offset.</summary>
  /// <param name="buffer">`byte` array that will contain the `System.Guid`.</param>
  /// <param name="offset">Position in the `byte` array to start inserting the `System.Guid` value.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` less than zero or greater than the length of the array.</exception>
  /// <exception cref="T:System.ArgumentException">`buffer` and `offset` provide less than 16 valid bytes.</exception>
  /// <returns>`true` if the value stored in this instance of `System.Xml.UniqueId` is a `System.Guid`; otherwise `false`.</returns>
  public bool TryGetGuid(byte[] buffer, int offset);

  /// <summary>Tries to get the value of the `System.Xml.UniqueId` as a `System.Guid`.</summary>
  /// <param name="guid">When this method returns, contains the `System.Guid` if successful; otherwise `System.Guid.Empty`.</param>
  /// <returns>`true` if the UniqueId represents a `System.Guid`; otherwise `false`.</returns>
  public bool TryGetGuid(out Guid guid);
}
