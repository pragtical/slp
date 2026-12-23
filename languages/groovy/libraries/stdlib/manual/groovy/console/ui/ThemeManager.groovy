import groovy.console.ui.ThemeManager;

/** Use `groovy.console.ui.ThemeManager` to access these members. */
class ThemeManager {

  /** Registers a listener notified after the console theme changes. */
  static void addThemeChangeListener(Runnable listener);

  /** Applies and persists the supplied theme mode. */
  static void applyTheme(ThemeManager.ThemeMode mode);

  /** Cycles through light, dark, and system theme modes. */
  static ThemeManager.ThemeMode cycleMode();

  /** Returns the configured theme mode, defaulting to ThemeMode.SYSTEM. */
  static ThemeManager.ThemeMode getCurrentMode();

  /** Returns the configured custom dark-theme file path, if any. */
  static String getCustomDarkPath();

  /** Returns the configured custom light-theme file path, if any. */
  static String getCustomLightPath();

  /** Returns the active theme's editor background colour. */
  static Color getInputBackground();

  /** Foreground color for menu-item icons OS-tinted on the mac screen menu bar, app-tinted otherwise. */
  static Color getMenuIconForeground();

  /** Returns the active theme's output background colour. */
  static Color getOutputBackground();

  /** Returns the attributes for a single theme style key as a plain map (foreground/background Colors plus bold/italic/underline Booleans). Consumed by SmartDocumentFilter so ANTLR-token-driven highlighting picks up the same theme values as the regex-based GroovyFilter styles. Returns an empty map if the theme doesn't define the key. */
  static Map getStyleAttrs(String key);

  /** Builds the Swing style map for the active theme and font family. */
  static Map getStyles(String fontFamily);

  /** Returns a user-facing label for the current theme mode. */
  static String getThemeLabel();

  /** Returns whether the active console theme currently resolves to dark. */
  static boolean isDark();

  /** True iff menu-item icons will paint against a dark background. */
  static boolean isMenuDark();

  /** On macOS with apple.laf.useScreenMenuBar=true the menu bar is drawn by the OS rather than FlatLaf, so menu-item icons need to track the OS appearance instead of the app theme to stay legible. */
  static boolean isMenuDrawnByOS();

  /** Returns whether the operating system appearance currently resolves to dark. */
  static boolean isSystemDarkMode();

  /** True iff the theme currently in use is loaded from a user-supplied file. */
  static boolean isUsingCustomTheme();

  /** Notifies all registered listeners that the theme has changed. */
  static void notifyThemeChanged();

  /** Parses a .theme file (java.util.Properties format with our value sub-syntax) into a structured theme: { inputBackground, outputBackground, styles: name?attrs }. Each attrs map may contain foreground/background Colors and bold/italic/underline flags. Unknown keys are silently ignored so theme files stay forward-compatible. */
  static Map parseTheme(Reader reader);

  /** Re-probe OS appearance, update the cache, and report whether it changed. */
  static boolean refreshSystemDarkMode();

  /** Clear the parsed-theme cache so next lookup re-reads from disk/classpath. */
  static void reloadThemes();

  /** Removes a previously registered theme-change listener. */
  static void removeThemeChangeListener(Runnable listener);

  /** Persists the custom dark-theme file path or clears it when blank. */
  static void setCustomDarkPath(String path);

  /** Persists the custom light-theme file path or clears it when blank. */
  static void setCustomLightPath(String path);

}
