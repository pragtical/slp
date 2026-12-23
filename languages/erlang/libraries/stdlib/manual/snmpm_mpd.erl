-doc """
Erlang/OTP snmp module. Call its exports as `snmpm_mpd:Function(Args)`.
""".
-module(snmpm_mpd).

  -doc """
  Generates a possibly encrypted packet to be sent to the network.
  Types: `Vsn :: snmp_pdus:version(), NoteStore :: pid(), Pdu :: snmp_pdus:pdu(), MsgData :: msg_data_cmy() | msg_data_v3(), Log :: logger(), Packet :: binary(), Reason :: term()`.
  """.
  -spec generate_msg(Vsn, NoteStore, Pdu, MsgData, Log) -> {ok, Packet} | {discarded, Reason}.

  -doc """
  Generates a possibly encrypted response packet to be sent to the network.
  Types: `Vsn :: snmp_pdus:version(), Pdu :: snmp_pdus:pdu(), MsgData :: msg_data_cmy() | msg_data_cmyt() | msg_data_v3(), Log :: logger(), Packet :: binary(), Reason :: term()`.
  """.
  -spec generate_response_msg(Vsn, Pdu, MsgData, Log) -> {ok, Packet} | {discarded, Reason} | {error, Reason}.

  -doc """
  This function can be called from the net-if process at start-up. The options list defines which versions to use.
  Types: `Vsns :: [snmp:version()], MPDState :: mpd_state()`.
  """.
  -spec init(Vsns) -> MPDState.

  -doc """
  Processes an incoming message. Performs authentication and decryption as necessary. The return values should be passed the manager server.
  Types: `Msg :: binary(), Domain :: snmpUDPDomain | snmp:tdomain(), Addr :: {Ip, Port}, Ip :: inet:ip_address(), Port :: inet:port_number(), State :: mpd_state(), NoteStore :: pid(), Log :: logger(), Vsn :: 'version-1' | 'version-2', PduV2 :: snmp_pdus:pdu() | snmp_pdus:trappdu(), PduV3 :: snmp_pdus:pdu(), PduMS :: pos_integer(), MsgDataV2 :: msg_data_cmyt(), MsgDataV3 :: ok | {error, ReqId, ACM} | undefined | msg_data_acm(), ReqId :: snmpm:request_id(), ACM :: term(), Reason :: term()`.
  """.
  -spec process_msg(Msg, Domain, Addr, State, NoteStore, Log) -> {ok, Vsn, PduV2, PduMS, MsgDataV2} | {ok, 'version-3', PduV3, PduMS, MsgDataV3} | {discarded, Reason}.
