import groovy.swing.SwingBuilder;

/** Use `groovy.swing.SwingBuilder` to access these members. */
class SwingBuilder {

  /** Executes a closure against this builder for compatibility with older APIs. */
  Object build(@DelegatesTo(value=SwingBuilder)Closure c);

  /** Applies clientProperties and clientProperty* attributes to the target component. */
  static Object clientPropertyAttributeDelegate(Object builder, Object node, Object attributes);

  /** Binds one or more keystrokes to an action on the resolved target component. */
  void createKeyStrokeAction(Map attributes, JComponent component);

  /** Schedules a closure to run on the Event Dispatch Thread using SwingUtilities.invokeLater. */
  SwingBuilder doLater(@DelegatesTo(value=SwingBuilder)Closure c);

  /** Runs a closure outside of the Event Dispatch Thread. */
  SwingBuilder doOutside(@DelegatesTo(value=SwingBuilder)Closure c);

  /** Runs a closure on the Event Dispatch Thread using SwingUtilities.invokeAndWait when needed. */
  SwingBuilder edt(@DelegatesTo(value=SwingBuilder)Closure c);

  /** Creates a new builder and runs the supplied closure on the EDT. */
  static SwingBuilder edtBuilder(@DelegatesTo(value=SwingBuilder)Closure c);

  /** Attempts multiple look and feel candidates until one installs successfully. */
  static LookAndFeel lookAndFeel(Object[] lafs);

  /** Resolves and installs a look and feel with an optional initialization closure. */
  static LookAndFeel lookAndFeel(Object laf, Closure initCode);

  /** Resolves and installs a look and feel with optional attributes and initialization logic. */
  static LookAndFeel lookAndFeel(Map attributes, Object laf, Closure initCode);

  /** Publishes created nodes into the builder variable namespace using the configured id attribute. */
  static Object objectIDAttributeDelegate(Object builder, Object node, Object attributes);

  /** Registers button-like widgets that can share Swing actions. */
  Object registerActionButtonWidgets();

  /** Registers core Swing layout managers and their attribute delegates. */
  Object registerBasicLayouts();

  /** Registers basic selection and value widgets. */
  Object registerBasicWidgets();

  /** Registers a bean factory, substituting Swing-specific factory implementations for special component types. */
  void registerBeanFactory(String nodeName, String groupName, Class klass);

  /** Registers binding-related factories and delegates. */
  Object registerBinding();

  /** Registers border factories. */
  Object registerBorders();

  /** Registers BoxLayout-based containers and spacing helpers. */
  Object registerBoxLayout();

  /** Registers container widgets that can host child components. */
  Object registerContainers();

  /** Registers standard Swing data model nodes. */
  Object registerDataModels();

  /** Registers cell editor factories. */
  Object registerEditors();

  /** Registers desktop and internal-frame widgets used for MDI applications. */
  Object registerMDIWidgets();

  /** Registers menu-related widgets. */
  Object registerMenuWidgets();

  /** Registers pass-through nodes that wrap existing beans or components. */
  Object registerPassThruNodes();

  /** Registers renderer factories for tables, lists, and headers. */
  Object registerRenderers();

  /** Registers support nodes, explicit methods, and attribute delegates that do not create visible widgets. */
  Object registerSupportNodes();

  /** Registers tables, columns, and table model helper nodes. */
  Object registerTableComponents();

  /** Registers table-layout nodes. */
  Object registerTableLayout();

  /** Registers text-oriented Swing widgets. */
  Object registerTextWidgets();

  /** Registers threading helper methods such as edt and doLater. */
  Object registerThreading();

  /** Registers top-level window factories. */
  Object registerWindows();

  /** Creates a menu-shortcut keystroke for the supplied key and additional modifiers. */
  KeyStroke shortcut(Object key, Object modifier);

  /** Creates a menu-shortcut keystroke from a string description. */
  KeyStroke shortcut(String key, Object modifier);

}
