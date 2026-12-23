using System.ComponentModel.Design;

/// <summary>Represents a Windows menu or toolbar command item.</summary>
public class MenuCommand {

  /// <summary>Gets or sets a value indicating whether this menu item is checked.</summary>
  /// <returns>`true` if the item is checked; otherwise, `false`.</returns>
  public bool Checked { get; set; }

  /// <summary>Gets the `System.ComponentModel.Design.CommandID` associated with this menu command.</summary>
  /// <returns>The `System.ComponentModel.Design.CommandID` associated with the menu command.</returns>
  public CommandID CommandID { get; }

  /// <summary>Gets a value indicating whether this menu item is available.</summary>
  /// <returns>`true` if the item is enabled; otherwise, `false`.</returns>
  public bool Enabled { get; set; }

  /// <summary>Gets the OLE command status code for this menu item.</summary>
  /// <returns>An integer containing a mixture of status flags that reflect the state of this menu item.</returns>
  public int OleStatus { get; }

  /// <summary>Gets the public properties associated with the `System.ComponentModel.Design.MenuCommand`.</summary>
  /// <returns>An `System.Collections.IDictionary` containing the public properties of the `System.ComponentModel.Design.MenuCommand`.</returns>
  public IDictionary Properties { get; }

  /// <summary>Gets or sets a value indicating whether this menu item is supported.</summary>
  /// <returns>`true` if the item is supported, which is the default; otherwise, `false`.</returns>
  public bool Supported { get; set; }

  /// <summary>Gets or sets a value indicating whether this menu item is visible.</summary>
  /// <returns>`true` if the item is visible; otherwise, `false`.</returns>
  public bool Visible { get; set; }

  /// <summary>Occurs when the menu command changes.</summary>
  public event EventHandler CommandChanged;

  /// <summary>Initializes a new instance of the `System.ComponentModel.Design.MenuCommand` class.</summary>
  /// <param name="handler">The event to raise when the user selects the menu item or toolbar button.</param>
  /// <param name="command">The unique command ID that links this menu command to the environment's menu.</param>
  public MenuCommand(EventHandler handler, CommandID command);

  /// <summary>Invokes the command.</summary>
  public void Invoke();

  /// <summary>Invokes the command with the given parameter.</summary>
  /// <param name="arg">An optional argument for use by the command.</param>
  public void Invoke(object arg);

  /// <summary>Returns a string representation of this menu command.</summary>
  /// <returns>A string containing the value of the `System.ComponentModel.Design.MenuCommand.CommandID` property appended with the names of any flags that are set, separated by pipe bars (|). These flag properties include `System.ComponentModel.Design.MenuCommand.Checked`, `System.ComponentModel.Design.MenuCommand.Enabled`, `System.ComponentModel.Design.MenuCommand.Supported`, and `System.ComponentModel.Design.MenuCommand.Visible`.</returns>
  public string ToString();
}
