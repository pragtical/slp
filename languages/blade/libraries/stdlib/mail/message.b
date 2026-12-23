import mail.message

/**
 * Message class can be used to construct an email message.
 *
 * The class has several methods that can be used to set various properties
 * of the email message.
 */
class Message {

  /**
   * Import `mail.message` and use `instance.Message()`.
   * @constructor
   */
  Message() {}

  /**
   * Set the sender of the email message.
   *
   * @param string from
   * @returns self
   */
  from(from) {}

  /**
   * Add one or more recipients to the email message.
   *
   * @param string|list[string] to
   * @returns self
   */
  to(to) {}

  /**
   * Add one or more Cc recipients to the email message.
   *
   * @param string|list[string] cc
   * @returns self
   */
  cc(cc) {}

  /**
   * Add one or more Bcc recipients to the email message.
   *
   * @param string|list[string] bcc
   * @returns self
   */
  bcc(bcc) {}

  /**
   * Add a reply-to address to the email message.
   *
   * @param string to
   * @returns self
   */
  reply_to(to) {}

  /**
   * Set the subject of the email message.
   *
   * @param string subject
   * @returns self
   */
  subject(subject) {}

  /**
   * Add one or more headers to the email message.
   *
   * @param string|list|dict header
   * @returns self
   */
  header(header) {}

  /**
   * Add one or more attachments to the email message.
   *
   * @param string path
   * @param string name (Optional)
   * @returns self
   */
  attachment(path, name) {}

  /**
   * Set the plain text body of the email message.
   *
   * @param string text
   * @returns self
   */
  text(text) {}

  /**
   * Set the html body of the email.
   *
   * @param string html
   * @returns self
   */
  html(html) {}

  /**
   * Import `mail.message` and use `instance.build(curl)`.
   */
  build(curl) {}

}

/**
 * Returns a new instance of [[mail.Message]].
 *
 * @returns Message
 * @default
 */
def message() {}
