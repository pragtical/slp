import groovy.console.ui.text.FindReplaceUtility;

/** Use `groovy.console.ui.text.FindReplaceUtility` to access these members. */
class FindReplaceUtility {

  /** Registers a listener for dialog text events. */
  static void addTextListener(TextListener tl);

  /** Disposes of the shared find/replace dialog. */
  static void dispose();

  /** Call `FindReplaceUtility.getLastAction()`. */
  static String getLastAction();

  /** Call `FindReplaceUtility.getReplacementCount()`. */
  static int getReplacementCount();

  /** Call `FindReplaceUtility.getSearchText()`. */
  static String getSearchText();

  /** Starts tracking the supplied text component for find/replace actions. */
  static void registerTextComponent(JTextComponent textComponent);

  /** Removes a listener for dialog text events. */
  static void removeTextListener(TextListener tl);

  /** Shows the find dialog for the active text component. */
  static void showDialog();

  /** Shows either the find or replace dialog for the active text component. */
  static void showDialog(boolean isReplace);

  /** Stops tracking the supplied text component for find/replace actions. */
  static void unregisterTextComponent(JTextComponent textComponent);

}
