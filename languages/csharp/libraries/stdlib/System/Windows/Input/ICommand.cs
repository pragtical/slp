using System.Windows.Input;

/// <summary>Defines a command.</summary>
public interface ICommand {

  /// <summary>Occurs when changes take place that affect whether or not the command should execute.</summary>
  public event EventHandler CanExecuteChanged;

  /// <summary>Determines whether the command can execute in its current state.</summary>
  /// <param name="parameter">Data used by the command. If the command does not require data to be passed, this object can be set to `null`.</param>
  /// <returns>`true` if this command can be executed; otherwise, `false`.</returns>
  public bool CanExecute(object parameter);

  /// <summary>Defines the method to be called when the command is invoked.</summary>
  /// <param name="parameter">Data used by the command. If the command does not require data to be passed, this object can be set to `null`.</param>
  public void Execute(object parameter);
}
