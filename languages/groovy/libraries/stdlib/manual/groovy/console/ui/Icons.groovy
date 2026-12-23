import groovy.console.ui.Icons;

/** Use `groovy.console.ui.Icons` to access these members. */
class Icons {

  /** Returns an amber app-themed icon at the fixed menu size. */
  static Icons.DynamicSVGIcon amber(String name);

  /** Returns a blue app-themed icon at the fixed menu size. */
  static Icons.DynamicSVGIcon blue(String name);

  /** Returns the current icon height in pixels. */
  @Overrideint getIconHeight();

  /** Returns the current icon width in pixels. */
  @Overrideint getIconWidth();

  /** Paints the enabled or disabled delegate icon for the target component. */
  @Overridevoid paintIcon(Component c, Graphics g, int x, int y);

  /** Rebuilds this icon so it adopts current theme colours. */
  void refreshColors();

  /** Rebuilds this icon at a new square size. */
  void setSize(int newSize);

  /** Returns the current toolbar icon size in pixels. */
  static int getCurrentSize();

  /** Returns a green app-themed icon at the fixed menu size. */
  static Icons.DynamicSVGIcon green(String name);

  /** Returns a Java-brand blue app-themed icon at the fixed menu size. */
  static Icons.DynamicSVGIcon javaBlue(String name);

  /** Returns a neutral app-themed icon at the fixed menu size. */
  static Icons.DynamicSVGIcon load(String name);

  /** Returns a neutral menu-bar icon tinted for the current menu background. */
  static Icons.DynamicSVGIcon menu(String name);

  /** Returns an amber menu-bar icon tinted for the current menu background. */
  static Icons.DynamicSVGIcon menuAmber(String name);

  /** Returns a blue menu-bar icon tinted for the current menu background. */
  static Icons.DynamicSVGIcon menuBlue(String name);

  /** Returns a green menu-bar icon tinted for the current menu background. */
  static Icons.DynamicSVGIcon menuGreen(String name);

  /** Returns a Java-brand blue menu-bar icon tinted for the current menu background. */
  static Icons.DynamicSVGIcon menuJavaBlue(String name);

  /** Returns a red menu-bar icon tinted for the current menu background. */
  static Icons.DynamicSVGIcon menuRed(String name);

  /** Returns a muted blue menu-bar icon tinted for the current menu background. */
  static Icons.DynamicSVGIcon menuSubtleBlue(String name);

  /** Returns a teal menu-bar icon tinted for the current menu background. */
  static Icons.DynamicSVGIcon menuTeal(String name);

  /** Returns a violet menu-bar icon tinted for the current menu background. */
  static Icons.DynamicSVGIcon menuViolet(String name);

  /** Returns a red app-themed icon at the fixed menu size. */
  static Icons.DynamicSVGIcon red(String name);

  /** Re-run the colour filter so every icon adopts the new LaF foreground. */
  static void refreshAll();

  /** Resize toolbar icons only menu icons remain at MENU_SIZE. */
  static void setSize(int size);

  /** Returns a muted blue app-themed icon at the fixed menu size. */
  static Icons.DynamicSVGIcon subtleBlue(String name);

  /** Returns a teal app-themed icon at the fixed menu size. */
  static Icons.DynamicSVGIcon teal(String name);

  /** Returns a neutral resizable toolbar icon. */
  static Icons.DynamicSVGIcon toolbar(String name);

  /** Returns an amber resizable toolbar icon. */
  static Icons.DynamicSVGIcon toolbarAmber(String name);

  /** Returns a blue resizable toolbar icon. */
  static Icons.DynamicSVGIcon toolbarBlue(String name);

  /** Returns a green resizable toolbar icon. */
  static Icons.DynamicSVGIcon toolbarGreen(String name);

  /** Returns a Java-brand blue resizable toolbar icon. */
  static Icons.DynamicSVGIcon toolbarJavaBlue(String name);

  /** Returns a red resizable toolbar icon. */
  static Icons.DynamicSVGIcon toolbarRed(String name);

  /** Returns a muted blue resizable toolbar icon. */
  static Icons.DynamicSVGIcon toolbarSubtleBlue(String name);

  /** Returns a teal resizable toolbar icon. */
  static Icons.DynamicSVGIcon toolbarTeal(String name);

  /** Returns a violet resizable toolbar icon. */
  static Icons.DynamicSVGIcon toolbarViolet(String name);

  /** Returns a violet app-themed icon at the fixed menu size. */
  static Icons.DynamicSVGIcon violet(String name);

}
