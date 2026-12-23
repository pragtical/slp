using System.Reflection.Metadata;

/// <summary>Use `BlobContentId` from `System.Reflection.Metadata.BlobContentId`.</summary>
public struct BlobContentId {

  /// <summary>Access the `Guid` property `BlobContentId.Guid`.</summary>
  public Guid Guid { get; }

  /// <summary>Access the `bool` property `BlobContentId.IsDefault`.</summary>
  public bool IsDefault { get; }

  /// <summary>Access the `uint` property `BlobContentId.Stamp`.</summary>
  public uint Stamp { get; }

  /// <summary>Call `new BlobContentId(id)`.</summary>
  public BlobContentId(byte[] id);

  /// <summary>Call `new BlobContentId(id)`.</summary>
  public BlobContentId(ImmutableArray<byte> id);

  /// <summary>Call `new BlobContentId(guid, stamp)`.</summary>
  public BlobContentId(Guid guid, uint stamp);

  /// <summary>Call `Equals(obj)` to obtain a `bool` value.</summary>
  public bool Equals(object obj);

  /// <summary>Indicates whether the current object is equal to another object of the same type.</summary>
  /// <param name="other">An object to compare with this object.</param>
  /// <returns>`true` if the current object is equal to the `other` parameter; otherwise, `false`.</returns>
  public bool Equals(BlobContentId other);

  /// <summary>Call `BlobContentId.FromHash(hashCode)` to obtain a `BlobContentId` value.</summary>
  public static BlobContentId FromHash(byte[] hashCode);

  /// <summary>Call `BlobContentId.FromHash(hashCode)` to obtain a `BlobContentId` value.</summary>
  public static BlobContentId FromHash(ImmutableArray<byte> hashCode);

  /// <summary>Call `GetHashCode()` to obtain a `int` value.</summary>
  public int GetHashCode();

  /// <summary>Call `BlobContentId.GetTimeBasedProvider()` to obtain a `Func&lt;IEnumerable&lt;Blob&gt;,BlobContentId&gt;` value.</summary>
  public static Func<IEnumerable<Blob>,BlobContentId> GetTimeBasedProvider();
}
