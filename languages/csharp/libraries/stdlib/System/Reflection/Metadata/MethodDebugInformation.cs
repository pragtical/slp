using System.Reflection.Metadata;

/// <summary>Provides debug information associated with a method definition. This information is stored in debug metadata.</summary>
public struct MethodDebugInformation {

  /// <summary>Gets the handle of the single document containing all sequence points of the method.</summary>
  /// <returns>The handle of the single document containing all sequence points of the method, or a handle whose `System.Reflection.Metadata.DocumentHandle.IsNil` property is `true` if the method doesn't have sequence points or spans multiple documents.</returns>
  public DocumentHandle Document { get; }

  /// <summary>Returns a local signature handle.</summary>
  /// <returns>A local signature handle, or a handle whose `System.Reflection.Metadata.StandaloneSignatureHandle.IsNil` property is `true` if the method doesn't define any local variables.</returns>
  public StandaloneSignatureHandle LocalSignature { get; }

  /// <summary>Returns a blob encoding sequence points.</summary>
  /// <returns>A blob encoding sequence points, or a handle whose `System.Reflection.Metadata.BlobHandle.IsNil` property is `true` if the method doesn't have sequence points.</returns>
  public BlobHandle SequencePointsBlob { get; }

  /// <summary>Returns a collection of sequence points decoded from `System.Reflection.Metadata.MethodDebugInformation.SequencePointsBlob`.</summary>
  /// <returns>A collection of sequence points.</returns>
  public SequencePointCollection GetSequencePoints();

  /// <summary>Returns the kickoff method of the state machine.</summary>
  /// <returns>The kickoff method of the state machine, if the method is a `MoveNext` method of a state machine. Otherwise, it returns a handle whose `System.Reflection.Metadata.MethodDefinitionHandle.IsNil` property is `true`.</returns>
  public MethodDefinitionHandle GetStateMachineKickoffMethod();
}
