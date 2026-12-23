import groovy.console.ui.ObjectBrowser;

/** Use `groovy.console.ui.ObjectBrowser` to access these members. */
class ObjectBrowser {

  /** Displays the about dialog for the object browser. */
  void aboutAction(EventObject evt);

  /** Adds column sorting support to the supplied table. */
  void addSorter(Object table);

  /** Copies the tooltip text for the clicked table cell to the clipboard. */
  void copyAction(Object table, MouseEvent me, EventObject evt);

  /** Opens an object browser for the supplied object. */
  static void inspect(Object objectUnderInspection, String path);

  /** Adds another inspected object as a new card in the current window. */
  void inspectAlso(Object objectUnderInspection, String path);

  /** Opens the selected table value in this window or a new window. */
  void launch(Object table, Object valueCol, boolean newWindow, Object pathClosure);

  /** Delegates popup-menu browsing to launch. */
  void launchAction(Object table, Object valueCol, boolean newWindow, Object pathClosure, EventObject evt);

  /** Launches the browser against a sample string. */
  static void main(Object args);

  /** Creates a mouse listener that can browse or copy the selected table row. */
  Object mouseListener(int valueCol, Closure pathClosure);

  /** Builds and shows the object browser window. */
  void run();

  /** Shows the card for the current tracker position. */
  void show();

  /** Switches the visible inspection card to the supplied index. */
  void showAction(int idx, EventObject evt);

  /** Displays usage help for the object browser. */
  void usageAction(EventObject evt);

}
