import javax.security.auth.callback.ChoiceCallback;

/**
 * Underlying security services instantiate and pass a `ChoiceCallback` to the `handle` method of a `CallbackHandler` to display a list of choices and to retrieve the selected choice(s).
 */
public class ChoiceCallback extends Callback, Serializable {

  /**
   * Construct a `ChoiceCallback` with a prompt, a list of choices, a default choice, and a boolean specifying whether multiple selections from the list of choices are allowed.
   * @param prompt the prompt used to describe the list of choices.
   * @param choices the list of choices. The array is cloned to protect against subsequent modification.
   * @param defaultChoice the choice to be used as the default choice when the list of choices are displayed. This value is represented as an index into the `choices` array.
   * @param multipleSelectionsAllowed boolean specifying whether multiple selections can be made from the list of choices.
   */
  public ChoiceCallback(String prompt, String[] choices, int defaultChoice, boolean multipleSelectionsAllowed);

  /**
   * Get the prompt.
   * @return the prompt.
   */
  public String getPrompt();

  /**
   * Get the list of choices.
   * @return a copy of the list of choices.
   */
  public String[] getChoices();

  /**
   * Get the defaultChoice.
   * @return the defaultChoice, represented as an index into the `choices` list.
   */
  public int getDefaultChoice();

  /**
   * Get the boolean determining whether multiple selections from the `choices` list are allowed.
   * @return whether multiple selections are allowed.
   */
  public boolean allowMultipleSelections();

  /**
   * Set the selected choice.
   * @param selection the selection represented as an index into the `choices` list.
   */
  public void setSelectedIndex(int selection);

  /**
   * Set the selected choices.
   * @param selections the selections represented as indexes into the `choices` list. The array is cloned to protect against subsequent modification.
   * @throws UnsupportedOperationException if multiple selections are not allowed, as determined by `allowMultipleSelections`.
   */
  public void setSelectedIndexes(int[] selections);

  /**
   * Get the selected choices.
   * @return a copy of the selected choices, represented as indexes into the `choices` list.
   */
  public int[] getSelectedIndexes();
}
