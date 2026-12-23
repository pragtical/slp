"""
Encodings and related functions.
"""

def encode_base64(msg: Message) -> None:
  """
  Encode the message's payload in Base64.
  """
  ...

def encode_quopri(msg: Message) -> None:
  """
  Encode the message's payload in quoted-printable.
  """
  ...

def encode_7or8bit(msg: Message) -> None:
  """
  Set the Content-Transfer-Encoding header to 7bit or 8bit.
  """
  ...

def encode_noop(msg: Message) -> None:
  """
  This does nothing; it doesn't even set the
  """
  ...
