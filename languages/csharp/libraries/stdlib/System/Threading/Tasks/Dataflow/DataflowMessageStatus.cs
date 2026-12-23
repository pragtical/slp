using System.Threading.Tasks.Dataflow;

/// <summary>Represents the status of a `System.Threading.Tasks.Dataflow.DataflowMessageHeader` when passed between dataflow blocks.</summary>
public enum DataflowMessageStatus {

  /// <summary>Indicates that the `System.Threading.Tasks.Dataflow.ITargetBlock` accepted the message. Once a target has accepted a message, it is wholly owned by the target.</summary>
  Accepted,

  /// <summary>Indicates that the `System.Threading.Tasks.Dataflow.ITargetBlock` declined the message. The `System.Threading.Tasks.Dataflow.ISourceBlock` still owns the message.</summary>
  Declined,

  /// <summary>Indicates that the `System.Threading.Tasks.Dataflow.ITargetBlock` postponed the message for potential consumption at a later time. The `System.Threading.Tasks.Dataflow.ISourceBlock` still owns the message.</summary>
  Postponed,

  /// <summary>Indicates that the `System.Threading.Tasks.Dataflow.ITargetBlock` tried to accept the message from the `System.Threading.Tasks.Dataflow.ISourceBlock`, but the message was no longer available.</summary>
  NotAvailable,

  /// <summary>Indicates that the `System.Threading.Tasks.Dataflow.ITargetBlock` declined the message. The `System.Threading.Tasks.Dataflow.ISourceBlock` still owns the message. Additionally, the `System.Threading.Tasks.Dataflow.ITargetBlock` will decline all future messages sent by the source.</summary>
  DecliningPermanently,
}
