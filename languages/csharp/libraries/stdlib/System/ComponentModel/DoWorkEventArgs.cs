using System.ComponentModel;

/// <summary>Provides data for the `System.ComponentModel.BackgroundWorker.DoWork` event handler.</summary>
public class DoWorkEventArgs : CancelEventArgs {

  /// <summary>Gets a value that represents the argument of an asynchronous operation.</summary>
  /// <returns>An `System.Object` representing the argument of an asynchronous operation.</returns>
  public object Argument { get; }

  /// <summary>Gets or sets a value that represents the result of an asynchronous operation.</summary>
  /// <returns>An `System.Object` representing the result of an asynchronous operation.</returns>
  public object Result { get; set; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.DoWorkEventArgs` class.</summary>
  /// <param name="argument">Specifies an argument for an asynchronous operation.</param>
  public DoWorkEventArgs(object argument);
}
