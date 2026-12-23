/**
 * The **`Comment`** interface represents textual notations within markup; although it is generally not visually shown, such comments are available to be read in the source view.
 */
declare class Comment extends CharacterData {

  /**
   * Prototype shared by instances of `Comment`. Use it to inspect the instance API.
   */
  static prototype: Comment;

  /**
   * Construct an instance with `new Comment(data)`.
   *
   * The **`Comment`** interface represents textual notations within markup; although it is generally not visually shown, such comments are available to be read in the source view.
   */
  constructor(data?: string);
}
