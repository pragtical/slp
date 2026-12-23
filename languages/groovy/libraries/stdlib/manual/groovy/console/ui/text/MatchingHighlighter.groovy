import groovy.console.ui.text.MatchingHighlighter;

/** Use `groovy.console.ui.text.MatchingHighlighter` to access these members. */
class MatchingHighlighter {

  /** Called when the caret position is updated. */
  void caretUpdate(CaretEvent e);

  /** Schedules highlighting for the delimiter nearest the caret. */
  void highlight();

}
