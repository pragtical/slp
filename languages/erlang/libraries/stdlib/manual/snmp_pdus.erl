-doc """
Erlang/OTP snmp module. Call its exports as `snmp_pdus:Function(Args)`.
""".
-module(snmp_pdus).

  -doc """
  Decodes a list of bytes into an SNMP Message. Note, if there is a v3 message, the msgSecurityParameters are not decoded. They must be explicitly decoded by a call to a security model specific decoding function, e.g. dec_usm_security_parameters/1. Also note, if the scopedPDU is encrypted, the OCTET STRING encoded encryptedPDU will be present in the data field.
  Types: `Bytes :: [byte()], Message :: message()`.
  """.
  -spec dec_message(Bytes) -> Message.

  -doc """
  Decodes a list of bytes into an SNMP Message, but does not decode the data part of the Message. That means, data is still a list of bytes, normally an encoded PDU (v1 and V2) or an encoded and possibly encrypted scopedPDU (v3).
  Types: `Bytes :: [byte()], Message :: message()`.
  """.
  -spec dec_message_only(Bytes) -> Message.

  -doc """
  Decodes a list of bytes into an SNMP Pdu.
  Types: `Bytes :: [byte()], Pdu :: trappdu() | pdu()`.
  """.
  -spec dec_pdu(Bytes) -> Pdu.

  -doc """
  Decodes a list of bytes into an SNMP ScopedPdu.
  Types: `Bytes :: [byte()], ScopedPDU :: scoped_pdu()`.
  """.
  -spec dec_scoped_pdu(Bytes) -> ScopedPDU.

  -doc """
  Decodes a list of bytes into either a scoped pdu record, or - if the scoped pdu was encrypted - to a list of bytes.
  Types: `Bytes :: [byte()], ScopedPduData :: scoped_pdu() | EncryptedPDU, EncryptedPDU :: [byte()]`.
  """.
  -spec dec_scoped_pdu_data(Bytes) -> ScopedPduData.

  -doc """
  Decodes a list of bytes into an SNMP UsmSecurityParameters.
  Types: `Bytes :: [byte()], UsmSecParams :: usm_security_parameters()`.
  """.
  -spec dec_usm_security_parameters(Bytes) -> UsmSecParams.

  -doc """
  Encodes a message record to a list of bytes.
  Types: `Message :: message(), Bytes :: [byte()]`.
  """.
  -spec enc_message(Message) -> Bytes.

  -doc """
  Message is a record where the data field is assumed to be encoded (a list of bytes). If there is a v1 or v2 message, the data field is an encoded PDU, and if there is a v3 message, data is an encoded and possibly encrypted scopedPDU.
  Types: `Message :: message(), Bytes :: [byte()]`.
  """.
  -spec enc_message_only(Message) -> Bytes.

  -doc """
  Encodes an SNMP Pdu into a list of bytes.
  Types: `Pdu :: pdu(), Bytes :: [byte()]`.
  """.
  -spec enc_pdu(Pdu) -> Bytes.

  -doc """
  Encodes an SNMP ScopedPdu into a list of bytes, which can be encrypted, and after encryption, encoded with a call to enc_encrypted_scoped_pdu/1; or it can be used as the data field in a message record, which then can be encoded with enc_message_only/1.
  Types: `ScopedPdu :: scoped_pdu(), Bytes :: [byte()]`.
  """.
  -spec enc_scoped_pdu(ScopedPdu) -> Bytes.

  -doc """
  Encodes SNMP UsmSecurityParameters into a list of bytes.
  Types: `UsmSecParams :: usm_security_parameters(), Bytes :: [byte()]`.
  """.
  -spec enc_usm_security_parameters(UsmSecParams) -> Bytes.
