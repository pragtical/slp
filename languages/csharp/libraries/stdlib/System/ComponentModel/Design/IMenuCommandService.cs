using System.ComponentModel.Design;

/// <summary>Provides methods to manage the global designer verbs and menu commands available in design mode, and to show some types of shortcut menus.</summary>
public interface IMenuCommandService {

  /// <summary>Gets a collection of the designer verbs that are currently available.</summary>
  /// <returns>A `System.ComponentModel.Design.DesignerVerbCollection` that contains the designer verbs that are currently available.</returns>
  public DesignerVerbCollection Verbs { get; }

  /// <summary>Adds the specified standard menu command to the menu.</summary>
  /// <param name="command">The `System.ComponentModel.Design.MenuCommand` to add.</param>
  /// <exception cref="T:System.InvalidOperationException">The `System.ComponentModel.Design.CommandID` of the specified `System.ComponentModel.Design.MenuCommand` is already present on a menu.</exception>
  public void AddCommand(MenuCommand command);

  /// <summary>Adds the specified designer verb to the set of global designer verbs.</summary>
  /// <param name="verb">The `System.ComponentModel.Design.DesignerVerb` to add.</param>
  public void AddVerb(DesignerVerb verb);

  /// <summary>Searches for the specified command ID and returns the menu command associated with it.</summary>
  /// <param name="commandID">The `System.ComponentModel.Design.CommandID` to search for.</param>
  /// <returns>The `System.ComponentModel.Design.MenuCommand` associated with the command ID, or `null` if no command is found.</returns>
  public MenuCommand FindCommand(CommandID commandID);

  /// <summary>Invokes a menu or designer verb command matching the specified command ID.</summary>
  /// <param name="commandID">The `System.ComponentModel.Design.CommandID` of the command to search for and execute.</param>
  /// <returns>`true` if the command was found and invoked successfully; otherwise, `false`.</returns>
  public bool GlobalInvoke(CommandID commandID);

  /// <summary>Removes the specified standard menu command from the menu.</summary>
  /// <param name="command">The `System.ComponentModel.Design.MenuCommand` to remove.</param>
  public void RemoveCommand(MenuCommand command);

  /// <summary>Removes the specified designer verb from the collection of global designer verbs.</summary>
  /// <param name="verb">The `System.ComponentModel.Design.DesignerVerb` to remove.</param>
  public void RemoveVerb(DesignerVerb verb);

  /// <summary>Shows the specified shortcut menu at the specified location.</summary>
  /// <param name="menuID">The `System.ComponentModel.Design.CommandID` for the shortcut menu to show.</param>
  /// <param name="x">The x-coordinate at which to display the menu, in screen coordinates.</param>
  /// <param name="y">The y-coordinate at which to display the menu, in screen coordinates.</param>
  public void ShowContextMenu(CommandID menuID, int x, int y);
}
