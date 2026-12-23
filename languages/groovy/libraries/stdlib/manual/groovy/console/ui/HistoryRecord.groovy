import groovy.console.ui.HistoryRecord;

/** Use `groovy.console.ui.HistoryRecord` to access these members. */
class HistoryRecord {

  /** Returns the text that should be executed for this history entry. */
  String getTextToRun(boolean useSelection);

  /** Returns the execution result or captured exception. */
  Object getValue();

}
