using System.ComponentModel.Design;

/// <summary>Defines identifiers that indicate the type of a selection.</summary>
public enum SelectionTypes {

  /// <summary>Represents a regular selection. The selection service responds to the CTRL and SHIFT keys to support adding or removing components to or from the selection.</summary>
  Auto,

  /// <summary>Represents a regular selection. The selection service responds to the CTRL and SHIFT keys to support adding or removing components to or from the selection.</summary>
  Normal,

  /// <summary>Represents a selection that occurs when the content of a selection is replaced. The selection service replaces the current selection with the replacement.</summary>
  Replace,

  /// <summary>Represents a selection that occurs when the user presses on the mouse button while the mouse pointer is over a component. If the component under the pointer is already selected, it is promoted to become the primary selected component rather than being canceled.</summary>
  MouseDown,

  /// <summary>Represents a selection that occurs when the user releases the mouse button immediately after a component has been selected. If the newly selected component is already selected, it is promoted to be the primary selected component rather than being canceled.</summary>
  MouseUp,

  /// <summary>Represents a selection that occurs when a user clicks a component. If the newly selected component is already selected, it is promoted to be the primary selected component rather than being canceled.</summary>
  Click,

  /// <summary>Represents a primary selection that occurs when a user clicks on a component. If a component in the selection list is already selected, the component is promoted to be the primary selection.</summary>
  Primary,

  /// <summary>Identifies the valid selection types as `System.ComponentModel.Design.SelectionTypes.Normal`, `System.ComponentModel.Design.SelectionTypes.Replace`, `System.ComponentModel.Design.SelectionTypes.MouseDown`, `System.ComponentModel.Design.SelectionTypes.MouseUp`, or `System.ComponentModel.Design.SelectionTypes.Click`.</summary>
  Valid,

  /// <summary>Represents a toggle selection that switches between the current selection and the provided selection. If a component is already selected and is passed into `erload:System.ComponentModel.Design.ISelectionService.SetSelectedComponents` with a selection type of `System.ComponentModel.Design.SelectionTypes.Toggle`, the component selection will be canceled.</summary>
  Toggle,

  /// <summary>Represents an add selection that adds the selected components to the current selection, maintaining the current set of selected components.</summary>
  Add,

  /// <summary>Represents a remove selection that removes the selected components from the current selection, maintaining the current set of selected components.</summary>
  Remove,
}
