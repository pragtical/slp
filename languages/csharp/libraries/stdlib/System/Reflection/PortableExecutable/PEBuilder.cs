using System.Reflection.PortableExecutable;

/// <summary>Use `PEBuilder` from `System.Reflection.PortableExecutable.PEBuilder`.</summary>
public class PEBuilder {

  /// <summary>Access the `PEHeaderBuilder` property `PEBuilder.Header`.</summary>
  public PEHeaderBuilder Header { get; }

  /// <summary>Access the `Func&lt;IEnumerable&lt;Blob&gt;,BlobContentId&gt;` property `PEBuilder.IdProvider`.</summary>
  public Func<IEnumerable<Blob>,BlobContentId> IdProvider { get; }

  /// <summary>Access the `bool` property `PEBuilder.IsDeterministic`.</summary>
  public bool IsDeterministic { get; }

  /// <summary>Call `Serialize(builder)` to obtain a `BlobContentId` value.</summary>
  public BlobContentId Serialize(BlobBuilder builder);
}
