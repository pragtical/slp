import javax.security.auth.callback.ConfirmationCallback;

/**
 * Underlying security services instantiate and pass a `ConfirmationCallback` to the `handle` method of a `CallbackHandler` to ask for YES/NO, OK/CANCEL, YES/NO/CANCEL or other similar confirmations.
 */
public class ConfirmationCallback extends Callback, Serializable {

  /**
   * Unspecified option type.
   */
  public static final int UNSPECIFIED_OPTION;

  /**
   * YES/NO confirmation option.
   */
  public static final int YES_NO_OPTION;

  /**
   * YES/NO/CANCEL confirmation option.
   */
  public static final int YES_NO_CANCEL_OPTION;

  /**
   * OK/CANCEL confirmation option.
   */
  public static final int OK_CANCEL_OPTION;

  /**
   * YES option.
   */
  public static final int YES;

  /**
   * NO option.
   */
  public static final int NO;

  /**
   * CANCEL option.
   */
  public static final int CANCEL;

  /**
   * OK option.
   */
  public static final int OK;

  /**
   * INFORMATION message type.
   */
  public static final int INFORMATION;

  /**
   * WARNING message type.
   */
  public static final int WARNING;

  /**
   * ERROR message type.
   */
  public static final int ERROR;

  /**
   * Construct a `ConfirmationCallback` with a message type, an option type and a default option.
   * @param messageType the message type (`INFORMATION`, `WARNING` or `ERROR`).
   * @param optionType the option type (`YES_NO_OPTION`, `YES_NO_CANCEL_OPTION` or `OK_CANCEL_OPTION`).
   * @param defaultOption the default option from the provided optionType (`YES`, `NO`, `CANCEL` or `OK`).
   */
  public ConfirmationCallback(int messageType, int optionType, int defaultOption);

  /**
   * Construct a `ConfirmationCallback` with a message type, a list of options and a default option.
   * @param messageType the message type (`INFORMATION`, `WARNING` or `ERROR`).
   * @param options the list of confirmation options. The array is cloned to protect against subsequent modification.
   * @param defaultOption the default option, represented as an index into the `options` array.
   */
  public ConfirmationCallback(int messageType, String[] options, int defaultOption);

  /**
   * Construct a `ConfirmationCallback` with a prompt, message type, an option type and a default option.
   * @param prompt the prompt used to describe the list of options.
   * @param messageType the message type (`INFORMATION`, `WARNING` or `ERROR`).
   * @param optionType the option type (`YES_NO_OPTION`, `YES_NO_CANCEL_OPTION` or `OK_CANCEL_OPTION`).
   * @param defaultOption the default option from the provided optionType (`YES`, `NO`, `CANCEL` or `OK`).
   */
  public ConfirmationCallback(String prompt, int messageType, int optionType, int defaultOption);

  /**
   * Construct a `ConfirmationCallback` with a prompt, message type, a list of options and a default option.
   * @param prompt the prompt used to describe the list of options.
   * @param messageType the message type (`INFORMATION`, `WARNING` or `ERROR`).
   * @param options the list of confirmation options. The array is cloned to protect against subsequent modification.
   * @param defaultOption the default option, represented as an index into the `options` array.
   */
  public ConfirmationCallback(String prompt, int messageType, String[] options, int defaultOption);

  /**
   * Get the prompt.
   * @return the prompt, or null if this `ConfirmationCallback` was instantiated without a `prompt`.
   */
  public String getPrompt();

  /**
   * Get the message type.
   * @return the message type (`INFORMATION`, `WARNING` or `ERROR`).
   */
  public int getMessageType();

  /**
   * Get the option type.
   * @return the option type (`YES_NO_OPTION`, `YES_NO_CANCEL_OPTION` or `OK_CANCEL_OPTION`), or `UNSPECIFIED_OPTION` if this `ConfirmationCallback` was instantiated with `options` instead of an `optionType`.
   */
  public int getOptionType();

  /**
   * Get the confirmation options.
   * @return a copy of the list of confirmation options, or null if this `ConfirmationCallback` was instantiated with an `optionType` instead of `options`.
   */
  public String[] getOptions();

  /**
   * Get the default option.
   */
  public int getDefaultOption();

  /**
   * Set the selected confirmation option.
   */
  public void setSelectedIndex(int selection);

  /**
   * Get the selected confirmation option.
   */
  public int getSelectedIndex();
}
