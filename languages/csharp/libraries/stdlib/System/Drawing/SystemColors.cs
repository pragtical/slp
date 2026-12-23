using System.Drawing;

/// <summary>Each property of the `System.Drawing.SystemColors` class is a `System.Drawing.Color` structure that is the color of a Windows display element.</summary>
public class SystemColors {

  /// <summary>Gets a `System.Drawing.Color` structure that is the color of the active window's border.</summary>
  /// <returns>A `System.Drawing.Color` that is the color of the active window's border.</returns>
  public static Color ActiveBorder { get; }

  /// <summary>Gets a `System.Drawing.Color` structure that is the color of the background of the active window's title bar.</summary>
  /// <returns>A `System.Drawing.Color` that is the color of the active window's title bar.</returns>
  public static Color ActiveCaption { get; }

  /// <summary>Gets a `System.Drawing.Color` structure that is the color of the text in the active window's title bar.</summary>
  /// <returns>A `System.Drawing.Color` that is the color of the text in the active window's title bar.</returns>
  public static Color ActiveCaptionText { get; }

  /// <summary>Gets a `System.Drawing.Color` structure that is the color of the application workspace.</summary>
  /// <returns>A `System.Drawing.Color` that is the color of the application workspace.</returns>
  public static Color AppWorkspace { get; }

  /// <summary>Gets a `System.Drawing.Color` structure that is the face color of a 3-D element.</summary>
  /// <returns>A `System.Drawing.Color` that is the face color of a 3-D element.</returns>
  public static Color ButtonFace { get; }

  /// <summary>Gets a `System.Drawing.Color` structure that is the highlight color of a 3-D element.</summary>
  /// <returns>A `System.Drawing.Color` that is the highlight color of a 3-D element.</returns>
  public static Color ButtonHighlight { get; }

  /// <summary>Gets a `System.Drawing.Color` structure that is the shadow color of a 3-D element.</summary>
  /// <returns>A `System.Drawing.Color` that is the shadow color of a 3-D element.</returns>
  public static Color ButtonShadow { get; }

  /// <summary>Gets a `System.Drawing.Color` structure that is the face color of a 3-D element.</summary>
  /// <returns>A `System.Drawing.Color` that is the face color of a 3-D element.</returns>
  public static Color Control { get; }

  /// <summary>Gets a `System.Drawing.Color` structure that is the shadow color of a 3-D element.</summary>
  /// <returns>A `System.Drawing.Color` that is the shadow color of a 3-D element.</returns>
  public static Color ControlDark { get; }

  /// <summary>Gets a `System.Drawing.Color` structure that is the dark shadow color of a 3-D element.</summary>
  /// <returns>A `System.Drawing.Color` that is the dark shadow color of a 3-D element.</returns>
  public static Color ControlDarkDark { get; }

  /// <summary>Gets a `System.Drawing.Color` structure that is the light color of a 3-D element.</summary>
  /// <returns>A `System.Drawing.Color` that is the light color of a 3-D element.</returns>
  public static Color ControlLight { get; }

  /// <summary>Gets a `System.Drawing.Color` structure that is the highlight color of a 3-D element.</summary>
  /// <returns>A `System.Drawing.Color` that is the highlight color of a 3-D element.</returns>
  public static Color ControlLightLight { get; }

  /// <summary>Gets a `System.Drawing.Color` structure that is the color of text in a 3-D element.</summary>
  /// <returns>A `System.Drawing.Color` that is the color of text in a 3-D element.</returns>
  public static Color ControlText { get; }

  /// <summary>Gets a `System.Drawing.Color` structure that is the color of the desktop.</summary>
  /// <returns>A `System.Drawing.Color` that is the color of the desktop.</returns>
  public static Color Desktop { get; }

  /// <summary>Gets a `System.Drawing.Color` structure that is the lightest color in the color gradient of an active window's title bar.</summary>
  /// <returns>A `System.Drawing.Color` that is the lightest color in the color gradient of an active window's title bar.</returns>
  public static Color GradientActiveCaption { get; }

  /// <summary>Gets a `System.Drawing.Color` structure that is the lightest color in the color gradient of an inactive window's title bar.</summary>
  /// <returns>A `System.Drawing.Color` that is the lightest color in the color gradient of an inactive window's title bar.</returns>
  public static Color GradientInactiveCaption { get; }

  /// <summary>Gets a `System.Drawing.Color` structure that is the color of dimmed text.</summary>
  /// <returns>A `System.Drawing.Color` that is the color of dimmed text.</returns>
  public static Color GrayText { get; }

  /// <summary>Gets a `System.Drawing.Color` structure that is the color of the background of selected items.</summary>
  /// <returns>A `System.Drawing.Color` that is the color of the background of selected items.</returns>
  public static Color Highlight { get; }

  /// <summary>Gets a `System.Drawing.Color` structure that is the color of the text of selected items.</summary>
  /// <returns>A `System.Drawing.Color` that is the color of the text of selected items.</returns>
  public static Color HighlightText { get; }

  /// <summary>Gets a `System.Drawing.Color` structure that is the color used to designate a hot-tracked item.</summary>
  /// <returns>A `System.Drawing.Color` that is the color used to designate a hot-tracked item.</returns>
  public static Color HotTrack { get; }

  /// <summary>Gets a `System.Drawing.Color` structure that is the color of an inactive window's border.</summary>
  /// <returns>A `System.Drawing.Color` that is the color of an inactive window's border.</returns>
  public static Color InactiveBorder { get; }

  /// <summary>Gets a `System.Drawing.Color` structure that is the color of the background of an inactive window's title bar.</summary>
  /// <returns>A `System.Drawing.Color` that is the color of the background of an inactive window's title bar.</returns>
  public static Color InactiveCaption { get; }

  /// <summary>Gets a `System.Drawing.Color` structure that is the color of the text in an inactive window's title bar.</summary>
  /// <returns>A `System.Drawing.Color` that is the color of the text in an inactive window's title bar.</returns>
  public static Color InactiveCaptionText { get; }

  /// <summary>Gets a `System.Drawing.Color` structure that is the color of the background of a ToolTip.</summary>
  /// <returns>A `System.Drawing.Color` that is the color of the background of a ToolTip.</returns>
  public static Color Info { get; }

  /// <summary>Gets a `System.Drawing.Color` structure that is the color of the text of a ToolTip.</summary>
  /// <returns>A `System.Drawing.Color` that is the color of the text of a ToolTip.</returns>
  public static Color InfoText { get; }

  /// <summary>Gets a `System.Drawing.Color` structure that is the color of a menu's background.</summary>
  /// <returns>A `System.Drawing.Color` that is the color of a menu's background.</returns>
  public static Color Menu { get; }

  /// <summary>Gets a `System.Drawing.Color` structure that is the color of the background of a menu bar.</summary>
  /// <returns>A `System.Drawing.Color` that is the color of the background of a menu bar.</returns>
  public static Color MenuBar { get; }

  /// <summary>Gets a `System.Drawing.Color` structure that is the color used to highlight menu items when the menu appears as a flat menu.</summary>
  /// <returns>A `System.Drawing.Color` that is the color used to highlight menu items when the menu appears as a flat menu.</returns>
  public static Color MenuHighlight { get; }

  /// <summary>Gets a `System.Drawing.Color` structure that is the color of a menu's text.</summary>
  /// <returns>A `System.Drawing.Color` that is the color of a menu's text.</returns>
  public static Color MenuText { get; }

  /// <summary>Gets a `System.Drawing.Color` structure that is the color of the background of a scroll bar.</summary>
  /// <returns>A `System.Drawing.Color` that is the color of the background of a scroll bar.</returns>
  public static Color ScrollBar { get; }

  /// <summary>Gets a `System.Drawing.Color` structure that is the color of the background in the client area of a window.</summary>
  /// <returns>A `System.Drawing.Color` that is the color of the background in the client area of a window.</returns>
  public static Color Window { get; }

  /// <summary>Gets a `System.Drawing.Color` structure that is the color of a window frame.</summary>
  /// <returns>A `System.Drawing.Color` that is the color of a window frame.</returns>
  public static Color WindowFrame { get; }

  /// <summary>Gets a `System.Drawing.Color` structure that is the color of the text in the client area of a window.</summary>
  /// <returns>A `System.Drawing.Color` that is the color of the text in the client area of a window.</returns>
  public static Color WindowText { get; }

  /// <summary>Gets or sets a value that indicates whether the alternative color set is used.</summary>
  /// <returns>When `true`, system `System.Drawing.KnownColor` values will return the alternative color set (as returned by `System.Drawing.SystemColors` statics or `System.Drawing.Color.FromKnownColor(System.Drawing.KnownColor)`). This is currently "dark mode" variants of the system colors.</returns>
  public static bool UseAlternativeColorSet { get; set; }
}
