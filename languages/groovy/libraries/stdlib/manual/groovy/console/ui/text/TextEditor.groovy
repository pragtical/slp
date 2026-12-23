import groovy.console.ui.text.TextEditor;

/** Use `groovy.console.ui.text.TextEditor` to access these members. */
class TextEditor {

  /** Notifies this component that it now has a parent component. When this method is invoked, the chain of parent components is set up with KeyboardAction event listeners. This method is called by the toolkit internally and should not be called directly by programs. */
  void addNotify();

  /** Returns the number of pages in the set. To enable advanced printing features, it is recommended that Pageable implementations return the true number of pages rather than the UNKNOWN_NUMBER_OF_PAGES constant. */
  int getNumberOfPages();

  /** Returns the PageFormat of the page specified by pageIndex. */
  PageFormat getPageFormat(int pageIndex);

  /** Returns the Printable instance responsible for rendering the page specified by pageIndex. */
  Printable getPrintable(int param);

  /** Returns true if a viewport should always force the width of this Scrollable to match the width of the viewport. */
  boolean getScrollableTracksViewportWidth();

  /** Whether using the tab key indents the selected lines of code */
  boolean isMultiLineTabbed();

  /** Enables or disables indenting all selected lines when tabbing. */
  void isMultiLineTabbed(boolean multiLineTab);

  /** Call `TextEditor.isOvertypeMode()`. */
  static boolean isOvertypeMode();

  /** Call `TextEditor.isTabsAsSpaces()`. */
  boolean isTabsAsSpaces();

  /** Enables or disables replacing typed tab characters with spaces. */
  void isTabsAsSpaces(boolean tabsAsSpaces);

  /** Call `TextEditor.isUnwrapped()`. */
  boolean isUnwrapped();

  /** Prints the page at the specified index into the specified Graphics context in the specified format.  */
  int print(Graphics graphics, PageFormat pageFormat, int page);

  /** Call `TextEditor.removeNotify()`. */
  void removeNotify();

  /** Replaces the currently selected content with new content represented by the given string. If there is no selection this amounts to an insert of the given text. If there is no replacement text this amounts to a removal of the current selection. The replacement text will have the attributes currently defined for input at the point of insertion. If the document is not editable, beep and return. */
  void replaceSelection(String text);

  /** Moves and resizes this component. The new location of the top-left corner is specified by x and y, and the new size is specified by width and height. */
  void setBounds(int x, int y, int width, int height);

  /** Set the caret to use depending on overtype/insert mode */
  void setOvertypeMode(boolean isOvertypeMode);

  /** &copy; 2003-2022 The Apache Software FoundationLicensed under the Apache license. https://docs.groovy-lang.org/6.0.1/html/gapi/groovy/console/ui/text/TextEditor.html */
  void setUnwrapped(boolean unwrapped);

}
