using System.ComponentModel.Design;

/// <summary>Provides methods for showing Help topics and adding and removing Help keywords at design time.</summary>
public interface IHelpService {

  /// <summary>Adds a context attribute to the document.</summary>
  /// <param name="name">The name of the attribute to add.</param>
  /// <param name="value">The value of the attribute.</param>
  /// <param name="keywordType">The type of the keyword, from the enumeration `System.ComponentModel.Design.HelpKeywordType`.</param>
  public void AddContextAttribute(string name, string value, HelpKeywordType keywordType);

  /// <summary>Removes all existing context attributes from the document.</summary>
  public void ClearContextAttributes();

  /// <summary>Creates a local `System.ComponentModel.Design.IHelpService` to manage subcontexts.</summary>
  /// <param name="contextType">The priority type of the subcontext to add.</param>
  /// <returns>The newly created `System.ComponentModel.Design.IHelpService`.</returns>
  public IHelpService CreateLocalContext(HelpContextType contextType);

  /// <summary>Removes a previously added context attribute.</summary>
  /// <param name="name">The name of the attribute to remove.</param>
  /// <param name="value">The value of the attribute to remove.</param>
  public void RemoveContextAttribute(string name, string value);

  /// <summary>Removes a context created with `System.ComponentModel.Design.IHelpService.CreateLocalContext(System.ComponentModel.Design.HelpContextType)`.</summary>
  /// <param name="localContext">The local context `System.ComponentModel.Design.IHelpService` to remove.</param>
  public void RemoveLocalContext(IHelpService localContext);

  /// <summary>Shows the Help topic that corresponds to the specified keyword.</summary>
  /// <param name="helpKeyword">The keyword of the Help topic to display.</param>
  public void ShowHelpFromKeyword(string helpKeyword);

  /// <summary>Shows the Help topic that corresponds to the specified URL.</summary>
  /// <param name="helpUrl">The URL of the Help topic to display.</param>
  public void ShowHelpFromUrl(string helpUrl);
}
