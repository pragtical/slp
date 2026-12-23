/**
 * The **`ProcessingInstruction`** interface represents a processing instruction; that is, a Node which embeds an instruction targeting a specific application but that can be ignored by any other applications which don't recognize the instruction.
 */
declare class ProcessingInstruction extends CharacterData,LinkStyle {

  /**
   * The read-only **`target`** property of the ProcessingInstruction interface represent the application to which the ProcessingInstruction is targeted.
   */
  target: string;

  /**
   * Prototype shared by instances of `ProcessingInstruction`. Use it to inspect the instance API.
   */
  static prototype: ProcessingInstruction;

  /**
   * Construct an instance with `new ProcessingInstruction()`.
   *
   * The **`ProcessingInstruction`** interface represents a processing instruction; that is, a Node which embeds an instruction targeting a specific application but that can be ignored by any other applications which don't recognize the instruction.
   */
  constructor();
}
