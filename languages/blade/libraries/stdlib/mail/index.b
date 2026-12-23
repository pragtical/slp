import mail

/**
 * Attachment class is used to hold the information of attachments in the
 * message.
 *
 * @serializable
 * @printable
 */
class Attachment {

  /**
   * Import `mail` and use `mail.headers`.
   */
  var headers

  /**
   * Import `mail` and use `mail.content`.
   */
  var content

  /**
   * Import `mail` and use `instance.Attachment(headers, content)`.
   * @param dict headers
   * @param string content
   * @constructor
   */
  Attachment(headers, content) {}

}

/**
 * The Mail class represents a mail message as a blade object with the following
 * properties.
 *
 * @serializable
 * @printable
 */
class Mail {

  /**
   * Import `mail` and use `instance.Mail(headers, body, attachments)`.
   * @param dict headers: A dictionary containing the key/value pair contained in the mail message header.
   * @param dict body: A dictionary containing the different segments of a mail body such as its plain text and html counterpart.
   * @param list[Attachment] attachments: A list of attachments contained in the Mail message.
   * @constructor
   */
  Mail(headers, body, attachments) {}

}

/**
 * Parses email messages and return an instance of Mail representing it.
 *
 * @param string message
 * @returns Mail
 */
def parse(message) {}
