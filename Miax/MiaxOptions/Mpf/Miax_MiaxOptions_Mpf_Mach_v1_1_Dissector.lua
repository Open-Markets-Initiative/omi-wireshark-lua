-----------------------------------------------------------------------
-- Miax MiaxOptions Mpf Mach v1.1 Lua Wireshark Dissector
--
-- Protocol:
--   Organization: Miami International Holdings
--   Version: 1.1
--   Publication: Wednesday, February 20, 2019
--   Model: Miax.MiaxOptions.Mpf.Mach.v1.1
--   Specification: MIAX_Product_Feed_v1.1_re.pdf
--
-- Script:
--   Compiler: 2.0
--   License: GPL-2.0-or-later
--   Authors: Omi Developers
--
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify.
--
-- This dissector code is contributed to The Open Markets Initiative under
-- the license noted above.
--   https://openmarketsinitiative.com
--
-- Copyright (c) 2026 Scaled Sources LLC.
--   https://www.scaledsources.com
--
-----------------------------------------------------------------------

-- Miax MiaxOptions Mpf Mach 1.1 Protocol
local omi_miax_miaxoptions_mpf_mach_v1_1 = Proto("Omi.Miax.MiaxOptions.Mpf.Mach.v1.1", "Miax MiaxOptions Mpf Mach 1.1")

-- Protocol table
local miax_miaxoptions_mpf_mach_v1_1 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Miax MiaxOptions Mpf Mach 1.1 Fields
omi_miax_miaxoptions_mpf_mach_v1_1.fields.application_message = ProtoField.new("Application Message", "miax.miaxoptions.mpf.mach.v1.1.applicationmessage", ftypes.STRING)
omi_miax_miaxoptions_mpf_mach_v1_1.fields.application_protocol = ProtoField.new("Application Protocol", "miax.miaxoptions.mpf.mach.v1.1.applicationprotocol", ftypes.STRING, nil, nil, nil, "Eg: MEI1.0 (right padded with spaces)")
omi_miax_miaxoptions_mpf_mach_v1_1.fields.computer_id = ProtoField.new("Computer Id", "miax.miaxoptions.mpf.mach.v1.1.computerid", ftypes.STRING, nil, nil, nil, "ID issued by MIAX during initial setup")
omi_miax_miaxoptions_mpf_mach_v1_1.fields.end_sequence_number = ProtoField.new("End Sequence Number", "miax.miaxoptions.mpf.mach.v1.1.endsequencenumber", ftypes.UINT64, nil, nil, nil, "Sequence number of the last packet to be retransmitted")
omi_miax_miaxoptions_mpf_mach_v1_1.fields.goodbye_reason = ProtoField.new("Goodbye Reason", "miax.miaxoptions.mpf.mach.v1.1.goodbyereason", ftypes.STRING, nil, nil, nil, "Reason")
omi_miax_miaxoptions_mpf_mach_v1_1.fields.highest_sequence_number = ProtoField.new("Highest Sequence Number", "miax.miaxoptions.mpf.mach.v1.1.highestsequencenumber", ftypes.UINT64, nil, nil, nil, "The highest sequence number that the server currently has for the client")
omi_miax_miaxoptions_mpf_mach_v1_1.fields.login_status = ProtoField.new("Login Status", "miax.miaxoptions.mpf.mach.v1.1.loginstatus", ftypes.STRING)
omi_miax_miaxoptions_mpf_mach_v1_1.fields.logout_reason = ProtoField.new("Logout Reason", "miax.miaxoptions.mpf.mach.v1.1.logoutreason", ftypes.STRING, nil, nil, nil, "Reason")
omi_miax_miaxoptions_mpf_mach_v1_1.fields.logout_text = ProtoField.new("Logout Text", "miax.miaxoptions.mpf.mach.v1.1.logouttext", ftypes.STRING, nil, nil, nil, "Free form human readable text to provide more details beyond the reasons mentioned above")
omi_miax_miaxoptions_mpf_mach_v1_1.fields.message_type = ProtoField.new("Message Type", "miax.miaxoptions.mpf.mach.v1.1.messagetype", ftypes.STRING, nil, nil, nil, "Code identifying this message type")
omi_miax_miaxoptions_mpf_mach_v1_1.fields.nanoseconds = ProtoField.new("Nanoseconds", "miax.miaxoptions.mpf.mach.v1.1.nanoseconds", ftypes.UINT32, nil, nil, nil, "Time at which this product is added/updated on MIAX system today.")
omi_miax_miaxoptions_mpf_mach_v1_1.fields.packet_length = ProtoField.new("Packet Length", "miax.miaxoptions.mpf.mach.v1.1.packetlength", ftypes.UINT16, nil, nil, nil, "Length of the packet, including the header and application data")
omi_miax_miaxoptions_mpf_mach_v1_1.fields.packet_type = ProtoField.new("Packet Type", "miax.miaxoptions.mpf.mach.v1.1.packettype", ftypes.UINT8, nil, nil, nil, "Mach protocol packet type")
omi_miax_miaxoptions_mpf_mach_v1_1.fields.refresh_message = ProtoField.new("Refresh Message", "miax.miaxoptions.mpf.mach.v1.1.refreshmessage", ftypes.STRING, nil, nil, nil, "A Refresh Request from the firm or a Refresh Response from the exchange")
omi_miax_miaxoptions_mpf_mach_v1_1.fields.refresh_message_type = ProtoField.new("Refresh Message Type", "miax.miaxoptions.mpf.mach.v1.1.refreshmessagetype", ftypes.STRING, nil, nil, nil, "Identifies the data set the firm is requesting a refresh of.")
omi_miax_miaxoptions_mpf_mach_v1_1.fields.requested_sequence_number = ProtoField.new("Requested Sequence Number", "miax.miaxoptions.mpf.mach.v1.1.requestedsequencenumber", ftypes.UINT64, nil, nil, nil, "Specifies client requested sequence number: next sequence number the client wants to receive upon connection, or 0 to start receiving only new messages without any replay of old messages")
omi_miax_miaxoptions_mpf_mach_v1_1.fields.requested_session = ProtoField.new("Requested Session", "miax.miaxoptions.mpf.mach.v1.1.requestedsession", ftypes.UINT8, nil, nil, nil, "Specifies the session the client would like to log into, or zero to log into the currently active session")
omi_miax_miaxoptions_mpf_mach_v1_1.fields.reserved_16 = ProtoField.new("Reserved 16", "miax.miaxoptions.mpf.mach.v1.1.reserved16", ftypes.BYTES, nil, nil, nil, "Reserved for future use")
omi_miax_miaxoptions_mpf_mach_v1_1.fields.reserved_8 = ProtoField.new("Reserved 8", "miax.miaxoptions.mpf.mach.v1.1.reserved8", ftypes.BYTES, nil, nil, nil, "Reserved for future use")
omi_miax_miaxoptions_mpf_mach_v1_1.fields.seconds_utc = ProtoField.new("Seconds", "miax.miaxoptions.mpf.mach.v1.1.seconds.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Seconds part of the time that applies to all messages that gets disseminated until this message gets sent again.")
omi_miax_miaxoptions_mpf_mach_v1_1.fields.seconds = ProtoField.new("Seconds", "miax.miaxoptions.mpf.mach.v1.1.seconds", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Seconds part of the time that applies to all messages that gets disseminated until this message gets sent again.")
omi_miax_miaxoptions_mpf_mach_v1_1.fields.sequence_number = ProtoField.new("Sequence Number", "miax.miaxoptions.mpf.mach.v1.1.sequencenumber", ftypes.UINT64, nil, nil, nil, "Original sequence number from the live feed.")
omi_miax_miaxoptions_mpf_mach_v1_1.fields.sequenced_data_packet = ProtoField.new("Sequenced Data Packet", "miax.miaxoptions.mpf.mach.v1.1.sequenceddatapacket", ftypes.STRING, nil, nil, nil, "The Server application can choose to use Sequenced data packets to send all messages that must be recoverable by the client in case of a connection loss")
omi_miax_miaxoptions_mpf_mach_v1_1.fields.sequenced_message_type = ProtoField.new("Sequenced Message Type", "miax.miaxoptions.mpf.mach.v1.1.sequencedmessagetype", ftypes.STRING, nil, nil, nil, "Message type of the application message the sequenced data packet carries")
omi_miax_miaxoptions_mpf_mach_v1_1.fields.sesm_packet_length = ProtoField.new("Sesm Packet Length", "miax.miaxoptions.mpf.mach.v1.1.sesmpacketlength", ftypes.UINT16, nil, nil, nil, "The length of rest of the packet")
omi_miax_miaxoptions_mpf_mach_v1_1.fields.sesm_packet_type = ProtoField.new("Sesm Packet Type", "miax.miaxoptions.mpf.mach.v1.1.sesmpackettype", ftypes.STRING, nil, nil, nil, "SesM protocol packet type")
omi_miax_miaxoptions_mpf_mach_v1_1.fields.sesm_session_id = ProtoField.new("Sesm Session Id", "miax.miaxoptions.mpf.mach.v1.1.sesmsessionid", ftypes.UINT8, nil, nil, nil, "The session ID of the session that is now logged into")
omi_miax_miaxoptions_mpf_mach_v1_1.fields.sesm_version = ProtoField.new("Sesm Version", "miax.miaxoptions.mpf.mach.v1.1.sesmversion", ftypes.STRING, nil, nil, nil, "1.1 (right padded with spaces)")
omi_miax_miaxoptions_mpf_mach_v1_1.fields.session_number = ProtoField.new("Session Number", "miax.miaxoptions.mpf.mach.v1.1.sessionnumber", ftypes.UINT8, nil, nil, nil, "The Session this packet was generated from")
omi_miax_miaxoptions_mpf_mach_v1_1.fields.settlement_date = ProtoField.new("Settlement Date", "miax.miaxoptions.mpf.mach.v1.1.settlementdate", ftypes.STRING, nil, nil, nil, "Settlement date of the Option associated with the Synthetic Future in YYYYMMDD format")
omi_miax_miaxoptions_mpf_mach_v1_1.fields.start_sequence_number = ProtoField.new("Start Sequence Number", "miax.miaxoptions.mpf.mach.v1.1.startsequencenumber", ftypes.UINT64, nil, nil, nil, "Sequence number of the first packet to be retransmitted")
omi_miax_miaxoptions_mpf_mach_v1_1.fields.symbol = ProtoField.new("Symbol", "miax.miaxoptions.mpf.mach.v1.1.symbol", ftypes.STRING, nil, nil, nil, "Index or Settlement Symbol")
omi_miax_miaxoptions_mpf_mach_v1_1.fields.symbol_status = ProtoField.new("Symbol Status", "miax.miaxoptions.mpf.mach.v1.1.symbolstatus", ftypes.STRING, nil, nil, nil, "Indicates if this Synthetic Future symbol is going to get price updates on MIAX in the current session")
omi_miax_miaxoptions_mpf_mach_v1_1.fields.synthetic_future_symbol = ProtoField.new("Synthetic Future Symbol", "miax.miaxoptions.mpf.mach.v1.1.syntheticfuturesymbol", ftypes.STRING, nil, nil, nil, "Synthetic Future Symbol: The first 3 characters are the base symbol, followed by a single character expiration month code and a single digit expiration year code.")
omi_miax_miaxoptions_mpf_mach_v1_1.fields.test_text = ProtoField.new("Test Text", "miax.miaxoptions.mpf.mach.v1.1.testtext", ftypes.STRING, nil, nil, nil, "Free form human readable text")
omi_miax_miaxoptions_mpf_mach_v1_1.fields.unsequenced_data_packet = ProtoField.new("Unsequenced Data Packet", "miax.miaxoptions.mpf.mach.v1.1.unsequenceddatapacket", ftypes.STRING, nil, nil, nil, "Each unsequenced data packet carries one unsequenced message from the higher-level protocol")
omi_miax_miaxoptions_mpf_mach_v1_1.fields.unsequenced_message_type = ProtoField.new("Unsequenced Message Type", "miax.miaxoptions.mpf.mach.v1.1.unsequencedmessagetype", ftypes.STRING, nil, nil, nil, "Request or response type of the refresh message the unsequenced data packet carries")
omi_miax_miaxoptions_mpf_mach_v1_1.fields.username = ProtoField.new("Username", "miax.miaxoptions.mpf.mach.v1.1.username", ftypes.STRING, nil, nil, nil, "Username issued by MIAX during initial setup")
omi_miax_miaxoptions_mpf_mach_v1_1.fields.value = ProtoField.new("Value", "miax.miaxoptions.mpf.mach.v1.1.value", ftypes.DOUBLE, nil, nil, nil, "Index or Settlement Value")

-- Miax MiaxOptions Mpf Mach 1.1 Framing
omi_miax_miaxoptions_mpf_mach_v1_1.fields.mach_message = ProtoField.new("Mach Message", "miax.miaxoptions.mpf.mach.v1.1.machmessage", ftypes.STRING)
omi_miax_miaxoptions_mpf_mach_v1_1.fields.mach_packet_header = ProtoField.new("Mach Packet Header", "miax.miaxoptions.mpf.mach.v1.1.machpacketheader", ftypes.STRING, nil, nil, nil, "Mach packet header (12 bytes)")
omi_miax_miaxoptions_mpf_mach_v1_1.fields.sesm_packet_header = ProtoField.new("Sesm Packet Header", "miax.miaxoptions.mpf.mach.v1.1.sesmpacketheader", ftypes.STRING)
omi_miax_miaxoptions_mpf_mach_v1_1.fields.sesm_tcp_packet = ProtoField.new("Sesm Tcp Packet", "miax.miaxoptions.mpf.mach.v1.1.sesmtcppacket", ftypes.STRING)
omi_miax_miaxoptions_mpf_mach_v1_1.fields.tcp_packet = ProtoField.new("Tcp Packet", "miax.miaxoptions.mpf.mach.v1.1.tcppacket", ftypes.STRING, nil, nil, nil, "SesM Packet")
omi_miax_miaxoptions_mpf_mach_v1_1.fields.udp_packet = ProtoField.new("Udp Packet", "miax.miaxoptions.mpf.mach.v1.1.udppacket", ftypes.STRING)

-- Miax MiaxOptions Mpf 1.1 Session Messages
omi_miax_miaxoptions_mpf_mach_v1_1.fields.client_heartbeat = ProtoField.new("Client Heartbeat", "miax.miaxoptions.mpf.mach.v1.1.clientheartbeat", ftypes.BYTES, nil, nil, nil, "The client should send a Client Heartbeat packet anytime more than 1 second passes where no data has been sent to the server")
omi_miax_miaxoptions_mpf_mach_v1_1.fields.end_of_session = ProtoField.new("End Of Session", "miax.miaxoptions.mpf.mach.v1.1.endofsession", ftypes.BYTES, nil, nil, nil, "Mach end of session")
omi_miax_miaxoptions_mpf_mach_v1_1.fields.goodbye_packet = ProtoField.new("Goodbye Packet", "miax.miaxoptions.mpf.mach.v1.1.goodbyepacket", ftypes.STRING, nil, nil, nil, "The server may send a GoodBye packet to inform the client a reason for termination of the connection just before it terminates the connection")
omi_miax_miaxoptions_mpf_mach_v1_1.fields.heartbeat = ProtoField.new("Heartbeat", "miax.miaxoptions.mpf.mach.v1.1.heartbeat", ftypes.BYTES, nil, nil, nil, "Mach heartbeat packet")
omi_miax_miaxoptions_mpf_mach_v1_1.fields.login_request = ProtoField.new("Login Request", "miax.miaxoptions.mpf.mach.v1.1.loginrequest", ftypes.STRING, nil, nil, nil, "The SesM client uses this packet to allow the server to authenticate the client and to convey to the server the last sequenced packet that the client received")
omi_miax_miaxoptions_mpf_mach_v1_1.fields.login_response = ProtoField.new("Login Response", "miax.miaxoptions.mpf.mach.v1.1.loginresponse", ftypes.STRING, nil, nil, nil, "The SesM server sends a Login response packet in response to a Login request packet from the client")
omi_miax_miaxoptions_mpf_mach_v1_1.fields.logout_request = ProtoField.new("Logout Request", "miax.miaxoptions.mpf.mach.v1.1.logoutrequest", ftypes.STRING, nil, nil, nil, "The client may send a Logout request packet to request the connection be terminated")
omi_miax_miaxoptions_mpf_mach_v1_1.fields.retransmission_request = ProtoField.new("Retransmission Request", "miax.miaxoptions.mpf.mach.v1.1.retransmissionrequest", ftypes.STRING, nil, nil, nil, "The SesM client uses this packet to request the server to retransmit a range of packets")
omi_miax_miaxoptions_mpf_mach_v1_1.fields.server_heartbeat = ProtoField.new("Server Heartbeat", "miax.miaxoptions.mpf.mach.v1.1.serverheartbeat", ftypes.BYTES, nil, nil, nil, "The server should send a Server Heartbeat packet anytime more than 1 second passes where no data has been sent to the client")
omi_miax_miaxoptions_mpf_mach_v1_1.fields.sesm_end_of_session = ProtoField.new("Sesm End Of Session", "miax.miaxoptions.mpf.mach.v1.1.sesmendofsession", ftypes.BYTES, nil, nil, nil, "The server will send an End of Session packet to denote that the current session is finished")
omi_miax_miaxoptions_mpf_mach_v1_1.fields.start_of_session = ProtoField.new("Start Of Session", "miax.miaxoptions.mpf.mach.v1.1.startofsession", ftypes.BYTES, nil, nil, nil, "Mach Start of session")
omi_miax_miaxoptions_mpf_mach_v1_1.fields.synchronization_complete = ProtoField.new("Synchronization Complete", "miax.miaxoptions.mpf.mach.v1.1.synchronizationcomplete", ftypes.BYTES, nil, nil, nil, "The server sends a Synchronization complete packet when it is done replaying all the old packets and is ready to start sending new packets")
omi_miax_miaxoptions_mpf_mach_v1_1.fields.test_packet = ProtoField.new("Test Packet", "miax.miaxoptions.mpf.mach.v1.1.testpacket", ftypes.STRING, nil, nil, nil, "A Test packet can be sent by either side of a SesM connection at anytime; Test packets are intended to provide human readable text that may aid in debugging problems")

-- Miax MiaxOptions Mpf 1.1 Application Messages
omi_miax_miaxoptions_mpf_mach_v1_1.fields.end_of_refresh_notification_message = ProtoField.new("End Of Refresh Notification Message", "miax.miaxoptions.mpf.mach.v1.1.endofrefreshnotificationmessage", ftypes.STRING, nil, nil, nil, "Sent by MIAX Options over the MPF Retransmission Interface (SesM Unsequenced Data Packet) when the refresh response is complete.")
omi_miax_miaxoptions_mpf_mach_v1_1.fields.index_value_message = ProtoField.new("Index Value Message", "miax.miaxoptions.mpf.mach.v1.1.indexvaluemessage", ftypes.STRING, nil, nil, nil, "This is the message format that will be used to disseminate current index value. The index value may be the index cash value or the index settlement value, as identified by the Index Symbol.")
omi_miax_miaxoptions_mpf_mach_v1_1.fields.refresh_request_message = ProtoField.new("Refresh Request Message", "miax.miaxoptions.mpf.mach.v1.1.refreshrequestmessage", ftypes.STRING, nil, nil, nil, "Sent by the firm over the MPF Retransmission Interface (SesM Unsequenced Data Packet) to request a Last Value Refresh of a particular data set identified by Refresh Message Type.")
omi_miax_miaxoptions_mpf_mach_v1_1.fields.refresh_response_message = ProtoField.new("Refresh Response Message", "miax.miaxoptions.mpf.mach.v1.1.refreshresponsemessage", ftypes.STRING, nil, nil, nil, "Sent by MIAX Options over the MPF Retransmission Interface (SesM Unsequenced Data Packet) carrying one Application Message that satisfies a previous Refresh Request.")
omi_miax_miaxoptions_mpf_mach_v1_1.fields.symbol_definition_message = ProtoField.new("Symbol Definition Message", "miax.miaxoptions.mpf.mach.v1.1.symboldefinitionmessage", ftypes.STRING, nil, nil, nil, "This is the message format that will be used to disseminate all Synthetic Future symbol definitions for the current session.")
omi_miax_miaxoptions_mpf_mach_v1_1.fields.synthetic_future_value_message = ProtoField.new("Synthetic Future Value Message", "miax.miaxoptions.mpf.mach.v1.1.syntheticfuturevaluemessage", ftypes.STRING, nil, nil, nil, "This is the message format that will be used to disseminate current Synthetic Future values. The specific Synthetic Future value is identified by the Synthetic Future Symbol.")
omi_miax_miaxoptions_mpf_mach_v1_1.fields.system_time_message = ProtoField.new("System Time Message", "miax.miaxoptions.mpf.mach.v1.1.systemtimemessage", ftypes.STRING, nil, nil, nil, "This is the message format that will be used to disseminate the “seconds” part of the timestamp that is applicable to all messages that are sent in the current second.")

-- Miax MiaxOptions Mpf Mach 1.1 Generated Fields
omi_miax_miaxoptions_mpf_mach_v1_1.fields.timestamp = ProtoField.new("Timestamp", "miax.miaxoptions.mpf.mach.v1.1.timestamp", ftypes.UINT64)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_miax_miaxoptions_mpf_mach_v1_1.experts.undecoded = ProtoExpert.new("miax.miaxoptions.mpf.mach.v1.1.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_miax_miaxoptions_mpf_mach_v1_1.experts.trailing_bytes = ProtoExpert.new("miax.miaxoptions.mpf.mach.v1.1.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_miax_miaxoptions_mpf_mach_v1_1.experts.packet_length_too_small = ProtoExpert.new("miax.miaxoptions.mpf.mach.v1.1.packetlengthtoosmall", "Packet Length too small to reach the end of its Mach Packet Header", expert.group.MALFORMED, expert.severity.ERROR)
omi_miax_miaxoptions_mpf_mach_v1_1.experts.sesm_packet_length_too_small = ProtoExpert.new("miax.miaxoptions.mpf.mach.v1.1.sesmpacketlengthtoosmall", "Sesm Packet Length too small to reach the end of its Sesm Packet Header", expert.group.MALFORMED, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Miax MiaxOptions Mpf Mach 1.1 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "Raw", 0 },
  { 2, "DateTime Local", 2 },
  { 3, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
miax_miaxoptions_mpf_mach_v1_1.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Miax MiaxOptions Mpf Mach 1.1 Element Dissection Options
show.structs = true
show.application_messages = true
show.session_messages = true
show.headers = true
show.padding = false

-- Register Miax MiaxOptions Mpf Mach 1.1 Show Options
omi_miax_miaxoptions_mpf_mach_v1_1.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_miax_miaxoptions_mpf_mach_v1_1.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_miax_miaxoptions_mpf_mach_v1_1.prefs.show_session_messages = Pref.bool("Show Session Messages", show.session_messages, "Parse and add Session Messages to protocol tree")
omi_miax_miaxoptions_mpf_mach_v1_1.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_miax_miaxoptions_mpf_mach_v1_1.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")

omi_miax_miaxoptions_mpf_mach_v1_1.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_miax_miaxoptions_mpf_mach_v1_1.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_miax_miaxoptions_mpf_mach_v1_1.prefs.show_application_messages then
    show.application_messages = omi_miax_miaxoptions_mpf_mach_v1_1.prefs.show_application_messages
  end
  if show.headers ~= omi_miax_miaxoptions_mpf_mach_v1_1.prefs.show_headers then
    show.headers = omi_miax_miaxoptions_mpf_mach_v1_1.prefs.show_headers
  end
  if show.padding ~= omi_miax_miaxoptions_mpf_mach_v1_1.prefs.show_padding then
    show.padding = omi_miax_miaxoptions_mpf_mach_v1_1.prefs.show_padding
  end
  if show.session_messages ~= omi_miax_miaxoptions_mpf_mach_v1_1.prefs.show_session_messages then
    show.session_messages = omi_miax_miaxoptions_mpf_mach_v1_1.prefs.show_session_messages
  end
  if show.structs ~= omi_miax_miaxoptions_mpf_mach_v1_1.prefs.show_structs then
    show.structs = omi_miax_miaxoptions_mpf_mach_v1_1.prefs.show_structs
  end
  if miax_miaxoptions_mpf_mach_v1_1.timestamp_format ~= omi_miax_miaxoptions_mpf_mach_v1_1.prefs.timestamp_format then
    miax_miaxoptions_mpf_mach_v1_1.timestamp_format = omi_miax_miaxoptions_mpf_mach_v1_1.prefs.timestamp_format
  end
end


-----------------------------------------------------------------------
-- Declare Tree Item Methods
-----------------------------------------------------------------------

-- Fetched once, so a call skips looking its method up on the item
local tree = {
  add = TreeItem.add,
  add_le = TreeItem.add_le,
  set_len = TreeItem.set_len,
  append_text = TreeItem.append_text,
  set_generated = TreeItem.set_generated,
}


-----------------------------------------------------------------------
-- Protocol Conversation State
-----------------------------------------------------------------------

-- State, keyed by src/dst tuple
miax_miaxoptions_mpf_mach_v1_1.conversation = {}
miax_miaxoptions_mpf_mach_v1_1.conversation.flows = {}

-- Conversation key for the current packet (src/dst tuple)
miax_miaxoptions_mpf_mach_v1_1.conversation.key = function(packet)
  return string.format("%s|%s|%s|%s", tostring(packet.src), packet.src_port, tostring(packet.dst), packet.dst_port)
end

-- Get/create our protocol's data record for the current packet's flow
miax_miaxoptions_mpf_mach_v1_1.conversation.data = function(packet)
  local key = miax_miaxoptions_mpf_mach_v1_1.conversation.key(packet)
  local data = miax_miaxoptions_mpf_mach_v1_1.conversation.flows[key]
  if data == nil then
    data = { seconds = { last = nil, frames = {} } }
    miax_miaxoptions_mpf_mach_v1_1.conversation.flows[key] = data
  end
  return data
end

-- Handle to the current packet's conversation data
miax_miaxoptions_mpf_mach_v1_1.conversation.current = nil


-----------------------------------------------------------------------
-- Protocol Functions
-----------------------------------------------------------------------

-- trim trailing spaces
trim_right_spaces = function(str)
  local finish = str:len()

  while finish > 0 and str:byte(finish) == 0x20 do
    finish = finish - 1
  end

  return str:sub(1, finish)
end


-- Mark a sized group whose fields read past its end; raise any other failure as it was
local function undecoded(failure, parent, expert, text)
  if not string.find(tostring(failure), "Range is out of bounds", 1, true) then
    error(failure, 0)
  end

  parent:add_proto_expert_info(expert, text)
end
-----------------------------------------------------------------------
-- Miax MiaxOptions Mpf Mach 1.1 Fields
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Application Protocol: Eg: MEI1.0 (right padded with spaces)

miax_miaxoptions_mpf_mach_v1_1.application_protocol = {}

-- Size: Application Protocol
miax_miaxoptions_mpf_mach_v1_1.application_protocol.size = 8

-- Display: Application Protocol
miax_miaxoptions_mpf_mach_v1_1.application_protocol.display = function(value)
  return "Application Protocol: "..value
end

-- Dissect: Application Protocol
miax_miaxoptions_mpf_mach_v1_1.application_protocol.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_mpf_mach_v1_1.application_protocol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_miaxoptions_mpf_mach_v1_1.application_protocol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_mpf_mach_v1_1.fields.application_protocol, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Computer Id: ID issued by MIAX during initial setup

miax_miaxoptions_mpf_mach_v1_1.computer_id = {}

-- Size: Computer Id
miax_miaxoptions_mpf_mach_v1_1.computer_id.size = 8

-- Display: Computer Id
miax_miaxoptions_mpf_mach_v1_1.computer_id.display = function(value)
  return "Computer Id: "..value
end

-- Dissect: Computer Id
miax_miaxoptions_mpf_mach_v1_1.computer_id.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_mpf_mach_v1_1.computer_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_miaxoptions_mpf_mach_v1_1.computer_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_mpf_mach_v1_1.fields.computer_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- End Sequence Number: Sequence number of the last packet to be retransmitted

miax_miaxoptions_mpf_mach_v1_1.end_sequence_number = {}

-- Size: End Sequence Number
miax_miaxoptions_mpf_mach_v1_1.end_sequence_number.size = 8

-- Parse: End Sequence Number
miax_miaxoptions_mpf_mach_v1_1.end_sequence_number.parse = TvbRange.le_uint64

-- Display: End Sequence Number
miax_miaxoptions_mpf_mach_v1_1.end_sequence_number.display = function(value)
  return "End Sequence Number: "..value
end

-- Dissect: End Sequence Number
miax_miaxoptions_mpf_mach_v1_1.end_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_mpf_mach_v1_1.end_sequence_number.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_mpf_mach_v1_1.end_sequence_number.parse(range)
  local display = miax_miaxoptions_mpf_mach_v1_1.end_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_mpf_mach_v1_1.fields.end_sequence_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Goodbye Reason: Reason

miax_miaxoptions_mpf_mach_v1_1.goodbye_reason = {}

-- Size: Goodbye Reason
miax_miaxoptions_mpf_mach_v1_1.goodbye_reason.size = 1

-- Parse: Goodbye Reason
miax_miaxoptions_mpf_mach_v1_1.goodbye_reason.parse = TvbRange.string

-- Display: Goodbye Reason
miax_miaxoptions_mpf_mach_v1_1.goodbye_reason.labels = {
  ["B"] = "Goodbye Reason: Bad Sesm Packet (B)",
  ["L"] = "Goodbye Reason: Timed Out Waiting For Login Packet (L)",
  ["A"] = "Goodbye Reason: Application Terminating Connection (A)",
}

miax_miaxoptions_mpf_mach_v1_1.goodbye_reason.display = function(value)
  return miax_miaxoptions_mpf_mach_v1_1.goodbye_reason.labels[value] or "Goodbye Reason: Unknown("..value..")"
end

-- Dissect: Goodbye Reason
miax_miaxoptions_mpf_mach_v1_1.goodbye_reason.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_mpf_mach_v1_1.goodbye_reason.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_mpf_mach_v1_1.goodbye_reason.parse(range)
  local display = miax_miaxoptions_mpf_mach_v1_1.goodbye_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_mpf_mach_v1_1.fields.goodbye_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Highest Sequence Number: The highest sequence number that the server currently has for the client

miax_miaxoptions_mpf_mach_v1_1.highest_sequence_number = {}

-- Size: Highest Sequence Number
miax_miaxoptions_mpf_mach_v1_1.highest_sequence_number.size = 8

-- Parse: Highest Sequence Number
miax_miaxoptions_mpf_mach_v1_1.highest_sequence_number.parse = TvbRange.le_uint64

-- Display: Highest Sequence Number
miax_miaxoptions_mpf_mach_v1_1.highest_sequence_number.display = function(value)
  return "Highest Sequence Number: "..value
end

-- Dissect: Highest Sequence Number
miax_miaxoptions_mpf_mach_v1_1.highest_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_mpf_mach_v1_1.highest_sequence_number.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_mpf_mach_v1_1.highest_sequence_number.parse(range)
  local display = miax_miaxoptions_mpf_mach_v1_1.highest_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_mpf_mach_v1_1.fields.highest_sequence_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Login Status

miax_miaxoptions_mpf_mach_v1_1.login_status = {}

-- Size: Login Status
miax_miaxoptions_mpf_mach_v1_1.login_status.size = 1

-- Parse: Login Status
miax_miaxoptions_mpf_mach_v1_1.login_status.parse = TvbRange.string

-- Display: Login Status
miax_miaxoptions_mpf_mach_v1_1.login_status.display = function(value)
  if value == " " then
    return "Login Status: Login Successful (<whitespace>)"
  end
  if value == "X" then
    return "Login Status: Rejected (X)"
  end
  if value == "S" then
    return "Login Status: Requested Session Is Not Available (S)"
  end
  if value == "N" then
    return "Login Status: Invalid Start Sequence Number Requested (N)"
  end
  if value == "I" then
    return "Login Status: Incompatible Session Protocol Version (I)"
  end
  if value == "A" then
    return "Login Status: Incompatible Application Protocol Version (A)"
  end
  if value == "L" then
    return "Login Status: Request Rejected Because Client Already Logged In (L)"
  end

  return "Login Status: Unknown("..value..")"
end

-- Dissect: Login Status
miax_miaxoptions_mpf_mach_v1_1.login_status.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_mpf_mach_v1_1.login_status.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_mpf_mach_v1_1.login_status.parse(range)
  local display = miax_miaxoptions_mpf_mach_v1_1.login_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_mpf_mach_v1_1.fields.login_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Logout Reason: Reason

miax_miaxoptions_mpf_mach_v1_1.logout_reason = {}

-- Size: Logout Reason
miax_miaxoptions_mpf_mach_v1_1.logout_reason.size = 1

-- Parse: Logout Reason
miax_miaxoptions_mpf_mach_v1_1.logout_reason.parse = TvbRange.string

-- Display: Logout Reason
miax_miaxoptions_mpf_mach_v1_1.logout_reason.display = function(value)
  if value == " " then
    return "Logout Reason: Graceful Logout (<whitespace>)"
  end
  if value == "B" then
    return "Logout Reason: Bad Sesm Packet (B)"
  end
  if value == "L" then
    return "Logout Reason: Timed Out Waiting For Login Packet (L)"
  end
  if value == "A" then
    return "Logout Reason: Application Terminating Connection (A)"
  end

  return "Logout Reason: Unknown("..value..")"
end

-- Dissect: Logout Reason
miax_miaxoptions_mpf_mach_v1_1.logout_reason.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_mpf_mach_v1_1.logout_reason.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_mpf_mach_v1_1.logout_reason.parse(range)
  local display = miax_miaxoptions_mpf_mach_v1_1.logout_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_mpf_mach_v1_1.fields.logout_reason, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Logout Text: Free form human readable text to provide more details beyond the reasons mentioned
-- above

miax_miaxoptions_mpf_mach_v1_1.logout_text = {}

-- Display: Logout Text
miax_miaxoptions_mpf_mach_v1_1.logout_text.display = function(value)
  return "Logout Text: "..value
end

-- Dissect runtime sized field: Logout Text
miax_miaxoptions_mpf_mach_v1_1.logout_text.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string()
  local display = miax_miaxoptions_mpf_mach_v1_1.logout_text.display(value, packet, parent, size)

  tree.add(parent, omi_miax_miaxoptions_mpf_mach_v1_1.fields.logout_text, range, value, display)

  return offset + size, value
end

-----------------------------------------------------------------------
-- Message Type: Code identifying this message type

miax_miaxoptions_mpf_mach_v1_1.message_type = {}

-- Size: Message Type
miax_miaxoptions_mpf_mach_v1_1.message_type.size = 1

-- Parse: Message Type
miax_miaxoptions_mpf_mach_v1_1.message_type.parse = TvbRange.string

-- Display: Message Type
miax_miaxoptions_mpf_mach_v1_1.message_type.labels = {
  ["1"] = "Message Type: System Time Message (1)",
  ["s"] = "Message Type: Symbol Definition Message (s)",
  ["I"] = "Message Type: Index Value Message (I)",
  ["Z"] = "Message Type: Synthetic Future Value Message (Z)",
}

miax_miaxoptions_mpf_mach_v1_1.message_type.display = function(value)
  return miax_miaxoptions_mpf_mach_v1_1.message_type.labels[value] or "Message Type: Unknown("..value..")"
end

-- Dissect: Message Type
miax_miaxoptions_mpf_mach_v1_1.message_type.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_mpf_mach_v1_1.message_type.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_mpf_mach_v1_1.message_type.parse(range)
  local display = miax_miaxoptions_mpf_mach_v1_1.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_mpf_mach_v1_1.fields.message_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Nanoseconds: Time at which this product is added/updated on MIAX system today.

miax_miaxoptions_mpf_mach_v1_1.nanoseconds = {}

-- Size: Nanoseconds
miax_miaxoptions_mpf_mach_v1_1.nanoseconds.size = 4

-- Parse: Nanoseconds
miax_miaxoptions_mpf_mach_v1_1.nanoseconds.parse = TvbRange.le_uint

-- Display: Nanoseconds
miax_miaxoptions_mpf_mach_v1_1.nanoseconds.display = function(value)
  return "Nanoseconds: "..value
end

-- Dissect: Nanoseconds
miax_miaxoptions_mpf_mach_v1_1.nanoseconds.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_mpf_mach_v1_1.nanoseconds.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_mpf_mach_v1_1.nanoseconds.parse(range)
  local display = miax_miaxoptions_mpf_mach_v1_1.nanoseconds.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_mpf_mach_v1_1.fields.nanoseconds, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Packet Length: Length of the packet, including the header and application data

miax_miaxoptions_mpf_mach_v1_1.packet_length = {}

-- Size: Packet Length
miax_miaxoptions_mpf_mach_v1_1.packet_length.size = 2

-- Parse: Packet Length
miax_miaxoptions_mpf_mach_v1_1.packet_length.parse = TvbRange.le_uint

-- Display: Packet Length
miax_miaxoptions_mpf_mach_v1_1.packet_length.display = function(value)
  return "Packet Length: "..value
end

-- Dissect: Packet Length
miax_miaxoptions_mpf_mach_v1_1.packet_length.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_mpf_mach_v1_1.packet_length.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_mpf_mach_v1_1.packet_length.parse(range)
  local display = miax_miaxoptions_mpf_mach_v1_1.packet_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_mpf_mach_v1_1.fields.packet_length, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Packet Type: Mach protocol packet type

miax_miaxoptions_mpf_mach_v1_1.packet_type = {}

-- Size: Packet Type
miax_miaxoptions_mpf_mach_v1_1.packet_type.size = 1

-- Parse: Packet Type
miax_miaxoptions_mpf_mach_v1_1.packet_type.parse = TvbRange.uint

-- Display: Packet Type
miax_miaxoptions_mpf_mach_v1_1.packet_type.labels = {
  [0] = "Packet Type: Heartbeat (0)",
  [1] = "Packet Type: Start Of Session (1)",
  [2] = "Packet Type: End Of Session (2)",
  [3] = "Packet Type: Application Message (3)",
}

miax_miaxoptions_mpf_mach_v1_1.packet_type.display = function(value)
  return miax_miaxoptions_mpf_mach_v1_1.packet_type.labels[value] or "Packet Type: Unknown("..value..")"
end

-- Dissect: Packet Type
miax_miaxoptions_mpf_mach_v1_1.packet_type.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_mpf_mach_v1_1.packet_type.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_mpf_mach_v1_1.packet_type.parse(range)
  local display = miax_miaxoptions_mpf_mach_v1_1.packet_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_mpf_mach_v1_1.fields.packet_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Refresh Message Type: Identifies the data set the firm is requesting a refresh of.

miax_miaxoptions_mpf_mach_v1_1.refresh_message_type = {}

-- Size: Refresh Message Type
miax_miaxoptions_mpf_mach_v1_1.refresh_message_type.size = 1

-- Parse: Refresh Message Type
miax_miaxoptions_mpf_mach_v1_1.refresh_message_type.parse = TvbRange.string

-- Display: Refresh Message Type
miax_miaxoptions_mpf_mach_v1_1.refresh_message_type.labels = {
  ["s"] = "Refresh Message Type: Symbol Definition Refresh (s)",
  ["I"] = "Refresh Message Type: Index Update Refresh (I)",
  ["Z"] = "Refresh Message Type: Synthetic Future Values (Z)",
}

miax_miaxoptions_mpf_mach_v1_1.refresh_message_type.display = function(value)
  return miax_miaxoptions_mpf_mach_v1_1.refresh_message_type.labels[value] or "Refresh Message Type: Unknown("..value..")"
end

-- Dissect: Refresh Message Type
miax_miaxoptions_mpf_mach_v1_1.refresh_message_type.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_mpf_mach_v1_1.refresh_message_type.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_mpf_mach_v1_1.refresh_message_type.parse(range)
  local display = miax_miaxoptions_mpf_mach_v1_1.refresh_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_mpf_mach_v1_1.fields.refresh_message_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Requested Sequence Number: Specifies client requested sequence number: next sequence number the
-- client wants to receive upon connection, or 0 to start receiving only new messages without any
-- replay of old messages

miax_miaxoptions_mpf_mach_v1_1.requested_sequence_number = {}

-- Size: Requested Sequence Number
miax_miaxoptions_mpf_mach_v1_1.requested_sequence_number.size = 8

-- Parse: Requested Sequence Number
miax_miaxoptions_mpf_mach_v1_1.requested_sequence_number.parse = TvbRange.le_uint64

-- Display: Requested Sequence Number
miax_miaxoptions_mpf_mach_v1_1.requested_sequence_number.display = function(value)
  return "Requested Sequence Number: "..value
end

-- Dissect: Requested Sequence Number
miax_miaxoptions_mpf_mach_v1_1.requested_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_mpf_mach_v1_1.requested_sequence_number.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_mpf_mach_v1_1.requested_sequence_number.parse(range)
  local display = miax_miaxoptions_mpf_mach_v1_1.requested_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_mpf_mach_v1_1.fields.requested_sequence_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Requested Session: Specifies the session the client would like to log into, or zero to log into
-- the currently active session

miax_miaxoptions_mpf_mach_v1_1.requested_session = {}

-- Size: Requested Session
miax_miaxoptions_mpf_mach_v1_1.requested_session.size = 1

-- Parse: Requested Session
miax_miaxoptions_mpf_mach_v1_1.requested_session.parse = TvbRange.uint

-- Display: Requested Session
miax_miaxoptions_mpf_mach_v1_1.requested_session.display = function(value)
  return "Requested Session: "..value
end

-- Dissect: Requested Session
miax_miaxoptions_mpf_mach_v1_1.requested_session.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_mpf_mach_v1_1.requested_session.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_mpf_mach_v1_1.requested_session.parse(range)
  local display = miax_miaxoptions_mpf_mach_v1_1.requested_session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_mpf_mach_v1_1.fields.requested_session, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 16: Reserved for future use

miax_miaxoptions_mpf_mach_v1_1.reserved_16 = {}

-- Size: Reserved 16
miax_miaxoptions_mpf_mach_v1_1.reserved_16.size = 16

-- Parse: Reserved 16
miax_miaxoptions_mpf_mach_v1_1.reserved_16.parse = TvbRange.bytes

-- Display: Reserved 16
miax_miaxoptions_mpf_mach_v1_1.reserved_16.display = function(value)
  return "Reserved 16: "..value
end

-- Dissect: Reserved 16
miax_miaxoptions_mpf_mach_v1_1.reserved_16.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_mpf_mach_v1_1.reserved_16.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_mpf_mach_v1_1.reserved_16.parse(range):tohex(false, " ")
  local display = miax_miaxoptions_mpf_mach_v1_1.reserved_16.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_mpf_mach_v1_1.fields.reserved_16, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Reserved 8: Reserved for future use

miax_miaxoptions_mpf_mach_v1_1.reserved_8 = {}

-- Size: Reserved 8
miax_miaxoptions_mpf_mach_v1_1.reserved_8.size = 8

-- Parse: Reserved 8
miax_miaxoptions_mpf_mach_v1_1.reserved_8.parse = TvbRange.bytes

-- Display: Reserved 8
miax_miaxoptions_mpf_mach_v1_1.reserved_8.display = function(value)
  return "Reserved 8: "..value
end

-- Dissect: Reserved 8
miax_miaxoptions_mpf_mach_v1_1.reserved_8.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_mpf_mach_v1_1.reserved_8.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_mpf_mach_v1_1.reserved_8.parse(range):tohex(false, " ")
  local display = miax_miaxoptions_mpf_mach_v1_1.reserved_8.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_mpf_mach_v1_1.fields.reserved_8, range, range:raw(), display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Seconds: Seconds part of the time that applies to all messages that gets disseminated until this
-- message gets sent again.

miax_miaxoptions_mpf_mach_v1_1.seconds = {}

-- Size: Seconds
miax_miaxoptions_mpf_mach_v1_1.seconds.size = 4

-- Parse: Seconds
miax_miaxoptions_mpf_mach_v1_1.seconds.parse = TvbRange.le_uint

-- Store: Seconds
miax_miaxoptions_mpf_mach_v1_1.seconds.current = nil

-- Generated: Seconds
miax_miaxoptions_mpf_mach_v1_1.seconds.generated = function(value, range, packet, parent)
  -- The preference picks the field declared in its time base
  local field = omi_miax_miaxoptions_mpf_mach_v1_1.fields.seconds
  if miax_miaxoptions_mpf_mach_v1_1.timestamp_format == 3 then field = omi_miax_miaxoptions_mpf_mach_v1_1.fields.seconds_utc end
  local seconds = tree.add(parent, field, range, NSTime.new(value, 0))
  tree.set_generated(seconds)
end

-- Dissect: Seconds
miax_miaxoptions_mpf_mach_v1_1.seconds.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_mpf_mach_v1_1.seconds.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_mpf_mach_v1_1.seconds.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_miax_miaxoptions_mpf_mach_v1_1.fields.seconds
  if miax_miaxoptions_mpf_mach_v1_1.timestamp_format == 3 then field = omi_miax_miaxoptions_mpf_mach_v1_1.fields.seconds_utc end

  local seconds = value
  local nanos = 0
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sequence Number: Original sequence number from the live feed.

miax_miaxoptions_mpf_mach_v1_1.sequence_number = {}

-- Size: Sequence Number
miax_miaxoptions_mpf_mach_v1_1.sequence_number.size = 8

-- Parse: Sequence Number
miax_miaxoptions_mpf_mach_v1_1.sequence_number.parse = TvbRange.le_uint64

-- Display: Sequence Number
miax_miaxoptions_mpf_mach_v1_1.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
miax_miaxoptions_mpf_mach_v1_1.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_mpf_mach_v1_1.sequence_number.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_mpf_mach_v1_1.sequence_number.parse(range)
  local display = miax_miaxoptions_mpf_mach_v1_1.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_mpf_mach_v1_1.fields.sequence_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sequenced Message Type: Message type of the application message the sequenced data packet carries

miax_miaxoptions_mpf_mach_v1_1.sequenced_message_type = {}

-- Size: Sequenced Message Type
miax_miaxoptions_mpf_mach_v1_1.sequenced_message_type.size = 1

-- Parse: Sequenced Message Type
miax_miaxoptions_mpf_mach_v1_1.sequenced_message_type.parse = TvbRange.string

-- Display: Sequenced Message Type
miax_miaxoptions_mpf_mach_v1_1.sequenced_message_type.display = function(value)
  return "Sequenced Message Type: "..value
end

-- Dissect: Sequenced Message Type
miax_miaxoptions_mpf_mach_v1_1.sequenced_message_type.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_mpf_mach_v1_1.sequenced_message_type.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_mpf_mach_v1_1.sequenced_message_type.parse(range)
  local display = miax_miaxoptions_mpf_mach_v1_1.sequenced_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_mpf_mach_v1_1.fields.sequenced_message_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sesm Packet Length: The length of rest of the packet

miax_miaxoptions_mpf_mach_v1_1.sesm_packet_length = {}

-- Size: Sesm Packet Length
miax_miaxoptions_mpf_mach_v1_1.sesm_packet_length.size = 2

-- Parse: Sesm Packet Length
miax_miaxoptions_mpf_mach_v1_1.sesm_packet_length.parse = TvbRange.le_uint

-- Display: Sesm Packet Length
miax_miaxoptions_mpf_mach_v1_1.sesm_packet_length.display = function(value)
  return "Sesm Packet Length: "..value
end

-- Dissect: Sesm Packet Length
miax_miaxoptions_mpf_mach_v1_1.sesm_packet_length.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_mpf_mach_v1_1.sesm_packet_length.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_mpf_mach_v1_1.sesm_packet_length.parse(range)
  local display = miax_miaxoptions_mpf_mach_v1_1.sesm_packet_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_mpf_mach_v1_1.fields.sesm_packet_length, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sesm Packet Type: SesM protocol packet type

miax_miaxoptions_mpf_mach_v1_1.sesm_packet_type = {}

-- Size: Sesm Packet Type
miax_miaxoptions_mpf_mach_v1_1.sesm_packet_type.size = 1

-- Parse: Sesm Packet Type
miax_miaxoptions_mpf_mach_v1_1.sesm_packet_type.parse = TvbRange.string

-- Display: Sesm Packet Type
miax_miaxoptions_mpf_mach_v1_1.sesm_packet_type.labels = {
  ["S"] = "Sesm Packet Type: Sequenced Data Packet (S)",
  ["U"] = "Sesm Packet Type: Unsequenced Data Packet (U)",
  ["L"] = "Sesm Packet Type: Login Request (L)",
  ["R"] = "Sesm Packet Type: Login Response (R)",
  ["C"] = "Sesm Packet Type: Synchronization Complete (C)",
  ["A"] = "Sesm Packet Type: Retransmission Request (A)",
  ["X"] = "Sesm Packet Type: Logout Request (X)",
  ["G"] = "Sesm Packet Type: Goodbye Packet (G)",
  ["E"] = "Sesm Packet Type: End Of Session (E)",
  ["0"] = "Sesm Packet Type: Server Heartbeat (0)",
  ["1"] = "Sesm Packet Type: Client Heartbeat (1)",
  ["T"] = "Sesm Packet Type: Test Packet (T)",
}

miax_miaxoptions_mpf_mach_v1_1.sesm_packet_type.display = function(value)
  return miax_miaxoptions_mpf_mach_v1_1.sesm_packet_type.labels[value] or "Sesm Packet Type: Unknown("..value..")"
end

-- Dissect: Sesm Packet Type
miax_miaxoptions_mpf_mach_v1_1.sesm_packet_type.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_mpf_mach_v1_1.sesm_packet_type.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_mpf_mach_v1_1.sesm_packet_type.parse(range)
  local display = miax_miaxoptions_mpf_mach_v1_1.sesm_packet_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_mpf_mach_v1_1.fields.sesm_packet_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sesm Session Id: The session ID of the session that is now logged into

miax_miaxoptions_mpf_mach_v1_1.sesm_session_id = {}

-- Size: Sesm Session Id
miax_miaxoptions_mpf_mach_v1_1.sesm_session_id.size = 1

-- Parse: Sesm Session Id
miax_miaxoptions_mpf_mach_v1_1.sesm_session_id.parse = TvbRange.uint

-- Display: Sesm Session Id
miax_miaxoptions_mpf_mach_v1_1.sesm_session_id.display = function(value)
  return "Sesm Session Id: "..value
end

-- Dissect: Sesm Session Id
miax_miaxoptions_mpf_mach_v1_1.sesm_session_id.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_mpf_mach_v1_1.sesm_session_id.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_mpf_mach_v1_1.sesm_session_id.parse(range)
  local display = miax_miaxoptions_mpf_mach_v1_1.sesm_session_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_mpf_mach_v1_1.fields.sesm_session_id, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Sesm Version: 1.1 (right padded with spaces)

miax_miaxoptions_mpf_mach_v1_1.sesm_version = {}

-- Size: Sesm Version
miax_miaxoptions_mpf_mach_v1_1.sesm_version.size = 5

-- Display: Sesm Version
miax_miaxoptions_mpf_mach_v1_1.sesm_version.display = function(value)
  return "Sesm Version: "..value
end

-- Dissect: Sesm Version
miax_miaxoptions_mpf_mach_v1_1.sesm_version.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_mpf_mach_v1_1.sesm_version.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_miaxoptions_mpf_mach_v1_1.sesm_version.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_mpf_mach_v1_1.fields.sesm_version, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Session Number: The Session this packet was generated from

miax_miaxoptions_mpf_mach_v1_1.session_number = {}

-- Size: Session Number
miax_miaxoptions_mpf_mach_v1_1.session_number.size = 1

-- Parse: Session Number
miax_miaxoptions_mpf_mach_v1_1.session_number.parse = TvbRange.uint

-- Display: Session Number
miax_miaxoptions_mpf_mach_v1_1.session_number.display = function(value)
  return "Session Number: "..value
end

-- Dissect: Session Number
miax_miaxoptions_mpf_mach_v1_1.session_number.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_mpf_mach_v1_1.session_number.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_mpf_mach_v1_1.session_number.parse(range)
  local display = miax_miaxoptions_mpf_mach_v1_1.session_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_mpf_mach_v1_1.fields.session_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Settlement Date: Settlement date of the Option associated with the Synthetic Future in YYYYMMDD
-- format

miax_miaxoptions_mpf_mach_v1_1.settlement_date = {}

-- Size: Settlement Date
miax_miaxoptions_mpf_mach_v1_1.settlement_date.size = 8

-- Display: Settlement Date
miax_miaxoptions_mpf_mach_v1_1.settlement_date.display = function(value)
  if #value < 8 then
    return "Settlement Date: "..value
  end

  return "Settlement Date: "..value:sub(1, 4).."-"..value:sub(5, 6).."-"..value:sub(7, 8)
end

-- Dissect: Settlement Date
miax_miaxoptions_mpf_mach_v1_1.settlement_date.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_mpf_mach_v1_1.settlement_date.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_miaxoptions_mpf_mach_v1_1.settlement_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_mpf_mach_v1_1.fields.settlement_date, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Start Sequence Number: Sequence number of the first packet to be retransmitted

miax_miaxoptions_mpf_mach_v1_1.start_sequence_number = {}

-- Size: Start Sequence Number
miax_miaxoptions_mpf_mach_v1_1.start_sequence_number.size = 8

-- Parse: Start Sequence Number
miax_miaxoptions_mpf_mach_v1_1.start_sequence_number.parse = TvbRange.le_uint64

-- Display: Start Sequence Number
miax_miaxoptions_mpf_mach_v1_1.start_sequence_number.display = function(value)
  return "Start Sequence Number: "..value
end

-- Dissect: Start Sequence Number
miax_miaxoptions_mpf_mach_v1_1.start_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_mpf_mach_v1_1.start_sequence_number.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_mpf_mach_v1_1.start_sequence_number.parse(range)
  local display = miax_miaxoptions_mpf_mach_v1_1.start_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_mpf_mach_v1_1.fields.start_sequence_number, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Symbol: Index or Settlement Symbol

miax_miaxoptions_mpf_mach_v1_1.symbol = {}

-- Size: Symbol
miax_miaxoptions_mpf_mach_v1_1.symbol.size = 5

-- Display: Symbol
miax_miaxoptions_mpf_mach_v1_1.symbol.display = function(value)
  return "Symbol: "..value
end

-- Dissect: Symbol
miax_miaxoptions_mpf_mach_v1_1.symbol.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_mpf_mach_v1_1.symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_miaxoptions_mpf_mach_v1_1.symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_mpf_mach_v1_1.fields.symbol, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Symbol Status: Indicates if this Synthetic Future symbol is going to get price updates on MIAX in
-- the current session

miax_miaxoptions_mpf_mach_v1_1.symbol_status = {}

-- Size: Symbol Status
miax_miaxoptions_mpf_mach_v1_1.symbol_status.size = 1

-- Parse: Symbol Status
miax_miaxoptions_mpf_mach_v1_1.symbol_status.parse = TvbRange.string

-- Display: Symbol Status
miax_miaxoptions_mpf_mach_v1_1.symbol_status.labels = {
  ["A"] = "Symbol Status: Active Future (A)",
  ["I"] = "Symbol Status: Inactive Future (I)",
}

miax_miaxoptions_mpf_mach_v1_1.symbol_status.display = function(value)
  return miax_miaxoptions_mpf_mach_v1_1.symbol_status.labels[value] or "Symbol Status: Unknown("..value..")"
end

-- Dissect: Symbol Status
miax_miaxoptions_mpf_mach_v1_1.symbol_status.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_mpf_mach_v1_1.symbol_status.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_mpf_mach_v1_1.symbol_status.parse(range)
  local display = miax_miaxoptions_mpf_mach_v1_1.symbol_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_mpf_mach_v1_1.fields.symbol_status, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Synthetic Future Symbol: Synthetic Future Symbol: The first 3 characters are the base symbol,
-- followed by a single character expiration month code and a single digit expiration year code.

miax_miaxoptions_mpf_mach_v1_1.synthetic_future_symbol = {}

-- Size: Synthetic Future Symbol
miax_miaxoptions_mpf_mach_v1_1.synthetic_future_symbol.size = 8

-- Display: Synthetic Future Symbol
miax_miaxoptions_mpf_mach_v1_1.synthetic_future_symbol.display = function(value)
  return "Synthetic Future Symbol: "..value
end

-- Dissect: Synthetic Future Symbol
miax_miaxoptions_mpf_mach_v1_1.synthetic_future_symbol.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_mpf_mach_v1_1.synthetic_future_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_miaxoptions_mpf_mach_v1_1.synthetic_future_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_mpf_mach_v1_1.fields.synthetic_future_symbol, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Test Text: Free form human readable text

miax_miaxoptions_mpf_mach_v1_1.test_text = {}

-- Display: Test Text
miax_miaxoptions_mpf_mach_v1_1.test_text.display = function(value)
  return "Test Text: "..value
end

-- Dissect runtime sized field: Test Text
miax_miaxoptions_mpf_mach_v1_1.test_text.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string()
  local display = miax_miaxoptions_mpf_mach_v1_1.test_text.display(value, packet, parent, size)

  tree.add(parent, omi_miax_miaxoptions_mpf_mach_v1_1.fields.test_text, range, value, display)

  return offset + size, value
end

-----------------------------------------------------------------------
-- Unsequenced Message Type: Request or response type of the refresh message the unsequenced data
-- packet carries

miax_miaxoptions_mpf_mach_v1_1.unsequenced_message_type = {}

-- Size: Unsequenced Message Type
miax_miaxoptions_mpf_mach_v1_1.unsequenced_message_type.size = 1

-- Parse: Unsequenced Message Type
miax_miaxoptions_mpf_mach_v1_1.unsequenced_message_type.parse = TvbRange.string

-- Display: Unsequenced Message Type
miax_miaxoptions_mpf_mach_v1_1.unsequenced_message_type.labels = {
  ["E"] = "Unsequenced Message Type: End Of Refresh Notification Message (E)",
  ["R"] = "Unsequenced Message Type: Refresh (R)",
}

miax_miaxoptions_mpf_mach_v1_1.unsequenced_message_type.display = function(value)
  return miax_miaxoptions_mpf_mach_v1_1.unsequenced_message_type.labels[value] or "Unsequenced Message Type: Unknown("..value..")"
end

-- Dissect: Unsequenced Message Type
miax_miaxoptions_mpf_mach_v1_1.unsequenced_message_type.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_mpf_mach_v1_1.unsequenced_message_type.size
  local range = buffer(offset, length)
  local value = miax_miaxoptions_mpf_mach_v1_1.unsequenced_message_type.parse(range)
  local display = miax_miaxoptions_mpf_mach_v1_1.unsequenced_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_mpf_mach_v1_1.fields.unsequenced_message_type, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Username: Username issued by MIAX during initial setup

miax_miaxoptions_mpf_mach_v1_1.username = {}

-- Size: Username
miax_miaxoptions_mpf_mach_v1_1.username.size = 5

-- Display: Username
miax_miaxoptions_mpf_mach_v1_1.username.display = function(value)
  return "Username: "..value
end

-- Dissect: Username
miax_miaxoptions_mpf_mach_v1_1.username.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_mpf_mach_v1_1.username.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = miax_miaxoptions_mpf_mach_v1_1.username.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_mpf_mach_v1_1.fields.username, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Value: Index or Settlement Value

miax_miaxoptions_mpf_mach_v1_1.value = {}

-- Size: Value
miax_miaxoptions_mpf_mach_v1_1.value.size = 4

-- Parse: Value
miax_miaxoptions_mpf_mach_v1_1.value.parse = TvbRange.le_uint

-- Display: Value
miax_miaxoptions_mpf_mach_v1_1.value.display = function(value)
  return "Value: "..value
end

-- Translate: Value
miax_miaxoptions_mpf_mach_v1_1.value.translate = function(raw)
  return raw/100
end

-- Dissect: Value
miax_miaxoptions_mpf_mach_v1_1.value.dissect = function(buffer, offset, packet, parent)
  local length = miax_miaxoptions_mpf_mach_v1_1.value.size
  local range = buffer(offset, length)
  local raw = miax_miaxoptions_mpf_mach_v1_1.value.parse(range)
  local value = miax_miaxoptions_mpf_mach_v1_1.value.translate(raw)
  local display = miax_miaxoptions_mpf_mach_v1_1.value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_miax_miaxoptions_mpf_mach_v1_1.fields.value, range, value, display)

  return offset + length, value
end

-----------------------------------------------------------------------
-- Timestamp

miax_miaxoptions_mpf_mach_v1_1.timestamp = {}

-- Translate: Timestamp
miax_miaxoptions_mpf_mach_v1_1.timestamp.translate = function(nanoseconds, stored_seconds)
  return UInt64.new(stored_seconds) * 1000000000 + nanoseconds
end

-- Display: Timestamp
miax_miaxoptions_mpf_mach_v1_1.timestamp.display = function(nanoseconds, stored_seconds)
  -- An offset the Field epoch leaves unbounded carries whole seconds of its own
  local seconds = stored_seconds + math.floor(nanoseconds / 1000000000)
  local fraction = nanoseconds % 1000000000

  local format = miax_miaxoptions_mpf_mach_v1_1.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
  return "Timestamp: "..os.date(format, seconds)..string.format("%09d", fraction)
end

-- Composite: Timestamp
miax_miaxoptions_mpf_mach_v1_1.timestamp.composite = function(buffer, offset, stored_seconds, packet, parent)
  local length = miax_miaxoptions_mpf_mach_v1_1.nanoseconds.size
  local range = buffer(offset, length)
  local nanoseconds = range:le_uint()
  local value = miax_miaxoptions_mpf_mach_v1_1.timestamp.translate(nanoseconds, stored_seconds)
  local display = miax_miaxoptions_mpf_mach_v1_1.timestamp.display(nanoseconds, stored_seconds, packet)
  parent = tree.add(parent, omi_miax_miaxoptions_mpf_mach_v1_1.fields.timestamp, range, value, display)

  miax_miaxoptions_mpf_mach_v1_1.seconds.generated(stored_seconds, range, packet, parent)

  display = miax_miaxoptions_mpf_mach_v1_1.nanoseconds.display(nanoseconds)
  tree.add(parent, omi_miax_miaxoptions_mpf_mach_v1_1.fields.nanoseconds, range, nanoseconds, display)

  return offset + length, value
end

-- Dissect: Timestamp
miax_miaxoptions_mpf_mach_v1_1.timestamp.dissect = function(buffer, offset, packet, parent)
  if miax_miaxoptions_mpf_mach_v1_1.timestamp_format ~= 0 then
    local stored_seconds = miax_miaxoptions_mpf_mach_v1_1.seconds.current

    if stored_seconds ~= nil then
      return miax_miaxoptions_mpf_mach_v1_1.timestamp.composite(buffer, offset, stored_seconds, packet, parent)
    end
  end

  return miax_miaxoptions_mpf_mach_v1_1.nanoseconds.dissect(buffer, offset, packet, parent)
end


-----------------------------------------------------------------------
-- Dissect Miax MiaxOptions Mpf Mach 1.1
-----------------------------------------------------------------------

-----------------------------------------------------------------------
-- Test Packet: A Test packet can be sent by either side of a SesM connection at anytime; Test
-- packets are intended to provide human readable text that may aid in debugging problems

miax_miaxoptions_mpf_mach_v1_1.test_packet = {}

-- Calculate size of: Test Packet
miax_miaxoptions_mpf_mach_v1_1.test_packet.size = function(buffer, offset)
  local index = 0

  -- Parse runtime size of: Test Text
  local sesm_packet_length = buffer(offset + index - 3, 2):le_uint()
  index = index + sesm_packet_length - 1

  return index
end

-- Display: Test Packet
miax_miaxoptions_mpf_mach_v1_1.test_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Test Packet
miax_miaxoptions_mpf_mach_v1_1.test_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Dependency element: Sesm Packet Length
  local sesm_packet_length = buffer(offset - 3, 2):le_uint()

  -- Runtime Size Of: Test Text
  local size_of_test_text = sesm_packet_length - 1

  -- Test Text: 0 Byte Ascii String
  index, test_text = miax_miaxoptions_mpf_mach_v1_1.test_text.dissect(buffer, index, packet, parent, size_of_test_text)

  return index
end

-- Dissect: Test Packet
miax_miaxoptions_mpf_mach_v1_1.test_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_mpf_mach_v1_1.fields.test_packet, buffer(offset, 0))
    local index = miax_miaxoptions_mpf_mach_v1_1.test_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_mpf_mach_v1_1.test_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_mpf_mach_v1_1.test_packet.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Client Heartbeat: The client should send a Client Heartbeat packet anytime more than 1 second
-- passes where no data has been sent to the server

miax_miaxoptions_mpf_mach_v1_1.client_heartbeat = {}

-- Display: Client Heartbeat
miax_miaxoptions_mpf_mach_v1_1.client_heartbeat.display = function(packet, parent, length)
  return "Client Heartbeat"
end


-- Dissect: Client Heartbeat
miax_miaxoptions_mpf_mach_v1_1.client_heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = miax_miaxoptions_mpf_mach_v1_1.client_heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- Server Heartbeat: The server should send a Server Heartbeat packet anytime more than 1 second
-- passes where no data has been sent to the client

miax_miaxoptions_mpf_mach_v1_1.server_heartbeat = {}

-- Display: Server Heartbeat
miax_miaxoptions_mpf_mach_v1_1.server_heartbeat.display = function(packet, parent, length)
  return "Server Heartbeat"
end


-- Dissect: Server Heartbeat
miax_miaxoptions_mpf_mach_v1_1.server_heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = miax_miaxoptions_mpf_mach_v1_1.server_heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- Sesm End Of Session: The server will send an End of Session packet to denote that the current
-- session is finished

miax_miaxoptions_mpf_mach_v1_1.sesm_end_of_session = {}

-- Display: Sesm End Of Session
miax_miaxoptions_mpf_mach_v1_1.sesm_end_of_session.display = function(packet, parent, length)
  return "Sesm End Of Session"
end


-- Dissect: Sesm End Of Session
miax_miaxoptions_mpf_mach_v1_1.sesm_end_of_session.dissect = function(buffer, offset, packet, parent)
  local display = miax_miaxoptions_mpf_mach_v1_1.sesm_end_of_session.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- Goodbye Packet: The server may send a GoodBye packet to inform the client a reason for
-- termination of the connection just before it terminates the connection

miax_miaxoptions_mpf_mach_v1_1.goodbye_packet = {}

-- Calculate size of: Goodbye Packet
miax_miaxoptions_mpf_mach_v1_1.goodbye_packet.size = function(buffer, offset)
  local index = 0

  index = index + miax_miaxoptions_mpf_mach_v1_1.goodbye_reason.size

  -- Parse runtime size of: Logout Text
  local sesm_packet_length = buffer(offset + index - 4, 2):le_uint()
  index = index + sesm_packet_length - 2

  return index
end

-- Display: Goodbye Packet
miax_miaxoptions_mpf_mach_v1_1.goodbye_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Goodbye Packet
miax_miaxoptions_mpf_mach_v1_1.goodbye_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Goodbye Reason: 1 Byte Ascii String Enum with 3 values
  index, goodbye_reason = miax_miaxoptions_mpf_mach_v1_1.goodbye_reason.dissect(buffer, index, packet, parent)

  -- Dependency element: Sesm Packet Length
  local sesm_packet_length = buffer(offset - 3, 2):le_uint()

  -- Runtime Size Of: Logout Text
  local size_of_logout_text = sesm_packet_length - 2

  -- Logout Text: 0 Byte Ascii String
  index, logout_text = miax_miaxoptions_mpf_mach_v1_1.logout_text.dissect(buffer, index, packet, parent, size_of_logout_text)

  return index
end

-- Dissect: Goodbye Packet
miax_miaxoptions_mpf_mach_v1_1.goodbye_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_mpf_mach_v1_1.fields.goodbye_packet, buffer(offset, 0))
    local index = miax_miaxoptions_mpf_mach_v1_1.goodbye_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_mpf_mach_v1_1.goodbye_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_mpf_mach_v1_1.goodbye_packet.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Logout Request: The client may send a Logout request packet to request the connection be
-- terminated

miax_miaxoptions_mpf_mach_v1_1.logout_request = {}

-- Calculate size of: Logout Request
miax_miaxoptions_mpf_mach_v1_1.logout_request.size = function(buffer, offset)
  local index = 0

  index = index + miax_miaxoptions_mpf_mach_v1_1.logout_reason.size

  -- Parse runtime size of: Logout Text
  local sesm_packet_length = buffer(offset + index - 4, 2):le_uint()
  index = index + sesm_packet_length - 2

  return index
end

-- Display: Logout Request
miax_miaxoptions_mpf_mach_v1_1.logout_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Logout Request
miax_miaxoptions_mpf_mach_v1_1.logout_request.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Logout Reason: 1 Byte Ascii String Enum with 4 values
  index, logout_reason = miax_miaxoptions_mpf_mach_v1_1.logout_reason.dissect(buffer, index, packet, parent)

  -- Dependency element: Sesm Packet Length
  local sesm_packet_length = buffer(offset - 3, 2):le_uint()

  -- Runtime Size Of: Logout Text
  local size_of_logout_text = sesm_packet_length - 2

  -- Logout Text: 0 Byte Ascii String
  index, logout_text = miax_miaxoptions_mpf_mach_v1_1.logout_text.dissect(buffer, index, packet, parent, size_of_logout_text)

  return index
end

-- Dissect: Logout Request
miax_miaxoptions_mpf_mach_v1_1.logout_request.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_mpf_mach_v1_1.fields.logout_request, buffer(offset, 0))
    local index = miax_miaxoptions_mpf_mach_v1_1.logout_request.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_mpf_mach_v1_1.logout_request.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_mpf_mach_v1_1.logout_request.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Retransmission Request: The SesM client uses this packet to request the server to retransmit a
-- range of packets

miax_miaxoptions_mpf_mach_v1_1.retransmission_request = {}

-- Size: Retransmission Request
miax_miaxoptions_mpf_mach_v1_1.retransmission_request.size =
  miax_miaxoptions_mpf_mach_v1_1.start_sequence_number.size + 
  miax_miaxoptions_mpf_mach_v1_1.end_sequence_number.size

-- Display: Retransmission Request
miax_miaxoptions_mpf_mach_v1_1.retransmission_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Retransmission Request
miax_miaxoptions_mpf_mach_v1_1.retransmission_request.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Start Sequence Number: 8 Byte Unsigned Fixed Width Integer
  index, start_sequence_number = miax_miaxoptions_mpf_mach_v1_1.start_sequence_number.dissect(buffer, index, packet, parent)

  -- End Sequence Number: 8 Byte Unsigned Fixed Width Integer
  index, end_sequence_number = miax_miaxoptions_mpf_mach_v1_1.end_sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Retransmission Request
miax_miaxoptions_mpf_mach_v1_1.retransmission_request.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_mpf_mach_v1_1.fields.retransmission_request, buffer(offset, 0))
    local index = miax_miaxoptions_mpf_mach_v1_1.retransmission_request.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_mpf_mach_v1_1.retransmission_request.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_mpf_mach_v1_1.retransmission_request.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Synchronization Complete: The server sends a Synchronization complete packet when it is done
-- replaying all the old packets and is ready to start sending new packets

miax_miaxoptions_mpf_mach_v1_1.synchronization_complete = {}

-- Display: Synchronization Complete
miax_miaxoptions_mpf_mach_v1_1.synchronization_complete.display = function(packet, parent, length)
  return "Synchronization Complete"
end


-- Dissect: Synchronization Complete
miax_miaxoptions_mpf_mach_v1_1.synchronization_complete.dissect = function(buffer, offset, packet, parent)
  local display = miax_miaxoptions_mpf_mach_v1_1.synchronization_complete.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- Login Response: The SesM server sends a Login response packet in response to a Login request
-- packet from the client

miax_miaxoptions_mpf_mach_v1_1.login_response = {}

-- Size: Login Response
miax_miaxoptions_mpf_mach_v1_1.login_response.size =
  miax_miaxoptions_mpf_mach_v1_1.login_status.size + 
  miax_miaxoptions_mpf_mach_v1_1.sesm_session_id.size + 
  miax_miaxoptions_mpf_mach_v1_1.highest_sequence_number.size

-- Display: Login Response
miax_miaxoptions_mpf_mach_v1_1.login_response.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Response
miax_miaxoptions_mpf_mach_v1_1.login_response.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Login Status: 1 Byte Ascii String Enum with 7 values
  index, login_status = miax_miaxoptions_mpf_mach_v1_1.login_status.dissect(buffer, index, packet, parent)

  -- Sesm Session Id: 1 Byte Unsigned Fixed Width Integer
  index, sesm_session_id = miax_miaxoptions_mpf_mach_v1_1.sesm_session_id.dissect(buffer, index, packet, parent)

  -- Highest Sequence Number: 8 Byte Unsigned Fixed Width Integer
  index, highest_sequence_number = miax_miaxoptions_mpf_mach_v1_1.highest_sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Response
miax_miaxoptions_mpf_mach_v1_1.login_response.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_mpf_mach_v1_1.fields.login_response, buffer(offset, 0))
    local index = miax_miaxoptions_mpf_mach_v1_1.login_response.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_mpf_mach_v1_1.login_response.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_mpf_mach_v1_1.login_response.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Login Request: The SesM client uses this packet to allow the server to authenticate the client
-- and to convey to the server the last sequenced packet that the client received

miax_miaxoptions_mpf_mach_v1_1.login_request = {}

-- Size: Login Request
miax_miaxoptions_mpf_mach_v1_1.login_request.size =
  miax_miaxoptions_mpf_mach_v1_1.sesm_version.size + 
  miax_miaxoptions_mpf_mach_v1_1.username.size + 
  miax_miaxoptions_mpf_mach_v1_1.computer_id.size + 
  miax_miaxoptions_mpf_mach_v1_1.application_protocol.size + 
  miax_miaxoptions_mpf_mach_v1_1.requested_session.size + 
  miax_miaxoptions_mpf_mach_v1_1.requested_sequence_number.size

-- Display: Login Request
miax_miaxoptions_mpf_mach_v1_1.login_request.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Request
miax_miaxoptions_mpf_mach_v1_1.login_request.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sesm Version: 5 Byte Ascii String
  index, sesm_version = miax_miaxoptions_mpf_mach_v1_1.sesm_version.dissect(buffer, index, packet, parent)

  -- Username: 5 Byte Ascii String
  index, username = miax_miaxoptions_mpf_mach_v1_1.username.dissect(buffer, index, packet, parent)

  -- Computer Id: 8 Byte Ascii String
  index, computer_id = miax_miaxoptions_mpf_mach_v1_1.computer_id.dissect(buffer, index, packet, parent)

  -- Application Protocol: 8 Byte Ascii String
  index, application_protocol = miax_miaxoptions_mpf_mach_v1_1.application_protocol.dissect(buffer, index, packet, parent)

  -- Requested Session: 1 Byte Unsigned Fixed Width Integer
  index, requested_session = miax_miaxoptions_mpf_mach_v1_1.requested_session.dissect(buffer, index, packet, parent)

  -- Requested Sequence Number: 8 Byte Unsigned Fixed Width Integer
  index, requested_sequence_number = miax_miaxoptions_mpf_mach_v1_1.requested_sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Request
miax_miaxoptions_mpf_mach_v1_1.login_request.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_mpf_mach_v1_1.fields.login_request, buffer(offset, 0))
    local index = miax_miaxoptions_mpf_mach_v1_1.login_request.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_mpf_mach_v1_1.login_request.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_mpf_mach_v1_1.login_request.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Refresh Request Message: Sent by the firm over the MPF Retransmission Interface (SesM Unsequenced
-- Data Packet) to request a Last Value Refresh of a particular data set identified by Refresh
-- Message Type.

miax_miaxoptions_mpf_mach_v1_1.refresh_request_message = {}

-- Size: Refresh Request Message
miax_miaxoptions_mpf_mach_v1_1.refresh_request_message.size =
  miax_miaxoptions_mpf_mach_v1_1.refresh_message_type.size

-- Display: Refresh Request Message
miax_miaxoptions_mpf_mach_v1_1.refresh_request_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Refresh Request Message
miax_miaxoptions_mpf_mach_v1_1.refresh_request_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Refresh Message Type: Alphanumeric
  index, refresh_message_type = miax_miaxoptions_mpf_mach_v1_1.refresh_message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Refresh Request Message
miax_miaxoptions_mpf_mach_v1_1.refresh_request_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_mpf_mach_v1_1.fields.refresh_request_message, buffer(offset, 0))
    local index = miax_miaxoptions_mpf_mach_v1_1.refresh_request_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_mpf_mach_v1_1.refresh_request_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_mpf_mach_v1_1.refresh_request_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Synthetic Future Value Message: This is the message format that will be used to disseminate
-- current Synthetic Future values. The specific Synthetic Future value is identified by the
-- Synthetic Future Symbol.

miax_miaxoptions_mpf_mach_v1_1.synthetic_future_value_message = {}

-- Size: Synthetic Future Value Message
miax_miaxoptions_mpf_mach_v1_1.synthetic_future_value_message.size =
  miax_miaxoptions_mpf_mach_v1_1.nanoseconds.size + 
  miax_miaxoptions_mpf_mach_v1_1.synthetic_future_symbol.size + 
  miax_miaxoptions_mpf_mach_v1_1.value.size + 
  miax_miaxoptions_mpf_mach_v1_1.reserved_8.size

-- Display: Synthetic Future Value Message
miax_miaxoptions_mpf_mach_v1_1.synthetic_future_value_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Synthetic Future Value Message
miax_miaxoptions_mpf_mach_v1_1.synthetic_future_value_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: NanoTime
  index, nanoseconds = miax_miaxoptions_mpf_mach_v1_1.timestamp.dissect(buffer, index, packet, parent)

  -- Synthetic Future Symbol: Alphanumeric
  index, synthetic_future_symbol = miax_miaxoptions_mpf_mach_v1_1.synthetic_future_symbol.dissect(buffer, index, packet, parent)

  -- Value: BinaryPrc2U
  index, value = miax_miaxoptions_mpf_mach_v1_1.value.dissect(buffer, index, packet, parent)

  -- Reserved 8: BinaryU
  if show.padding then
    index, reserved_8 = miax_miaxoptions_mpf_mach_v1_1.reserved_8.dissect(buffer, index, packet, parent)
  else
    index = index + miax_miaxoptions_mpf_mach_v1_1.reserved_8.size
  end

  return index
end

-- Dissect: Synthetic Future Value Message
miax_miaxoptions_mpf_mach_v1_1.synthetic_future_value_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_mpf_mach_v1_1.fields.synthetic_future_value_message, buffer(offset, 0))
    local index = miax_miaxoptions_mpf_mach_v1_1.synthetic_future_value_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_mpf_mach_v1_1.synthetic_future_value_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_mpf_mach_v1_1.synthetic_future_value_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Index Value Message: This is the message format that will be used to disseminate current index
-- value. The index value may be the index cash value or the index settlement value, as identified
-- by the Index Symbol.

miax_miaxoptions_mpf_mach_v1_1.index_value_message = {}

-- Size: Index Value Message
miax_miaxoptions_mpf_mach_v1_1.index_value_message.size =
  miax_miaxoptions_mpf_mach_v1_1.nanoseconds.size + 
  miax_miaxoptions_mpf_mach_v1_1.symbol.size + 
  miax_miaxoptions_mpf_mach_v1_1.value.size

-- Display: Index Value Message
miax_miaxoptions_mpf_mach_v1_1.index_value_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Index Value Message
miax_miaxoptions_mpf_mach_v1_1.index_value_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: NanoTime
  index, nanoseconds = miax_miaxoptions_mpf_mach_v1_1.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol: Alphanumeric
  index, symbol = miax_miaxoptions_mpf_mach_v1_1.symbol.dissect(buffer, index, packet, parent)

  -- Value: BinaryPrc2U
  index, value = miax_miaxoptions_mpf_mach_v1_1.value.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Index Value Message
miax_miaxoptions_mpf_mach_v1_1.index_value_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_mpf_mach_v1_1.fields.index_value_message, buffer(offset, 0))
    local index = miax_miaxoptions_mpf_mach_v1_1.index_value_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_mpf_mach_v1_1.index_value_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_mpf_mach_v1_1.index_value_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Symbol Definition Message: This is the message format that will be used to disseminate all
-- Synthetic Future symbol definitions for the current session.

miax_miaxoptions_mpf_mach_v1_1.symbol_definition_message = {}

-- Size: Symbol Definition Message
miax_miaxoptions_mpf_mach_v1_1.symbol_definition_message.size =
  miax_miaxoptions_mpf_mach_v1_1.nanoseconds.size + 
  miax_miaxoptions_mpf_mach_v1_1.synthetic_future_symbol.size + 
  miax_miaxoptions_mpf_mach_v1_1.settlement_date.size + 
  miax_miaxoptions_mpf_mach_v1_1.symbol_status.size + 
  miax_miaxoptions_mpf_mach_v1_1.reserved_16.size

-- Display: Symbol Definition Message
miax_miaxoptions_mpf_mach_v1_1.symbol_definition_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Symbol Definition Message
miax_miaxoptions_mpf_mach_v1_1.symbol_definition_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: NanoTime
  index, nanoseconds = miax_miaxoptions_mpf_mach_v1_1.timestamp.dissect(buffer, index, packet, parent)

  -- Synthetic Future Symbol: Alphanumeric
  index, synthetic_future_symbol = miax_miaxoptions_mpf_mach_v1_1.synthetic_future_symbol.dissect(buffer, index, packet, parent)

  -- Settlement Date: Alphanumeric
  index, settlement_date = miax_miaxoptions_mpf_mach_v1_1.settlement_date.dissect(buffer, index, packet, parent)

  -- Symbol Status: Alphanumeric
  index, symbol_status = miax_miaxoptions_mpf_mach_v1_1.symbol_status.dissect(buffer, index, packet, parent)

  -- Reserved 16: BinaryU
  if show.padding then
    index, reserved_16 = miax_miaxoptions_mpf_mach_v1_1.reserved_16.dissect(buffer, index, packet, parent)
  else
    index = index + miax_miaxoptions_mpf_mach_v1_1.reserved_16.size
  end

  return index
end

-- Dissect: Symbol Definition Message
miax_miaxoptions_mpf_mach_v1_1.symbol_definition_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_mpf_mach_v1_1.fields.symbol_definition_message, buffer(offset, 0))
    local index = miax_miaxoptions_mpf_mach_v1_1.symbol_definition_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_mpf_mach_v1_1.symbol_definition_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_mpf_mach_v1_1.symbol_definition_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- System Time Message: This is the message format that will be used to disseminate the “seconds”
-- part of the timestamp that is applicable to all messages that are sent in the current second.

miax_miaxoptions_mpf_mach_v1_1.system_time_message = {}

-- Size: System Time Message
miax_miaxoptions_mpf_mach_v1_1.system_time_message.size =
  miax_miaxoptions_mpf_mach_v1_1.seconds.size

-- Display: System Time Message
miax_miaxoptions_mpf_mach_v1_1.system_time_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: System Time Message
miax_miaxoptions_mpf_mach_v1_1.system_time_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Seconds: SecTime
  index, seconds = miax_miaxoptions_mpf_mach_v1_1.seconds.dissect(buffer, index, packet, parent)

  -- Store Seconds Value
  miax_miaxoptions_mpf_mach_v1_1.seconds.current = seconds

  if not packet.visited then
    miax_miaxoptions_mpf_mach_v1_1.conversation.current.seconds.last = seconds
  end

  return index
end

-- Dissect: System Time Message
miax_miaxoptions_mpf_mach_v1_1.system_time_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_mpf_mach_v1_1.fields.system_time_message, buffer(offset, 0))
    local index = miax_miaxoptions_mpf_mach_v1_1.system_time_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_mpf_mach_v1_1.system_time_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_mpf_mach_v1_1.system_time_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Data: Branch

miax_miaxoptions_mpf_mach_v1_1.data = {}

-- Dispatch: Data
miax_miaxoptions_mpf_mach_v1_1.data.dispatch = {
  ["1"] = miax_miaxoptions_mpf_mach_v1_1.system_time_message.dissect,
  ["s"] = miax_miaxoptions_mpf_mach_v1_1.symbol_definition_message.dissect,
  ["I"] = miax_miaxoptions_mpf_mach_v1_1.index_value_message.dissect,
  ["Z"] = miax_miaxoptions_mpf_mach_v1_1.synthetic_future_value_message.dissect,
}

-- Dissect: Data
miax_miaxoptions_mpf_mach_v1_1.data.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = miax_miaxoptions_mpf_mach_v1_1.data.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Application Message

miax_miaxoptions_mpf_mach_v1_1.application_message = {}

-- Display: Application Message
miax_miaxoptions_mpf_mach_v1_1.application_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Application Message
miax_miaxoptions_mpf_mach_v1_1.application_message.fields = function(buffer, offset, packet, parent, size_of_application_message)
  local index = offset

  -- Message Type: 1 Byte Ascii String Enum with 4 values
  index, message_type = miax_miaxoptions_mpf_mach_v1_1.message_type.dissect(buffer, index, packet, parent)

  -- Data: Runtime Type with 4 branches
  index = miax_miaxoptions_mpf_mach_v1_1.data.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Application Message
miax_miaxoptions_mpf_mach_v1_1.application_message.dissect = function(buffer, offset, packet, parent, size_of_application_message)
  local index = offset + size_of_application_message

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_miax_miaxoptions_mpf_mach_v1_1.fields.application_message, buffer(offset, 0))
    local decoded, failure = pcall(miax_miaxoptions_mpf_mach_v1_1.application_message.fields, bounded, offset, packet, parent, size_of_application_message)
    if not decoded then
      undecoded(failure, parent, omi_miax_miaxoptions_mpf_mach_v1_1.experts.undecoded, "Application Message does not decode within its "..size_of_application_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_miax_miaxoptions_mpf_mach_v1_1.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Application Message reads "..(failure - offset).." of its "..size_of_application_message.." bytes")
    end
    tree.set_len(parent, size_of_application_message)
    local display = miax_miaxoptions_mpf_mach_v1_1.application_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(miax_miaxoptions_mpf_mach_v1_1.application_message.fields, bounded, offset, packet, parent, size_of_application_message)
    if not decoded then
      undecoded(failure, parent, omi_miax_miaxoptions_mpf_mach_v1_1.experts.undecoded, "Application Message does not decode within its "..size_of_application_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_miax_miaxoptions_mpf_mach_v1_1.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Application Message reads "..(failure - offset).." of its "..size_of_application_message.." bytes")
    end

    return index
  end
end

-----------------------------------------------------------------------
-- Refresh Response Message: Sent by MIAX Options over the MPF Retransmission Interface (SesM
-- Unsequenced Data Packet) carrying one Application Message that satisfies a previous Refresh
-- Request.

miax_miaxoptions_mpf_mach_v1_1.refresh_response_message = {}

-- Calculate size of: Refresh Response Message
miax_miaxoptions_mpf_mach_v1_1.refresh_response_message.size = function(buffer, offset)
  local index = 0

  index = index + miax_miaxoptions_mpf_mach_v1_1.sequence_number.size

  -- Parse runtime size of: Application Message
  local sesm_packet_length = buffer(offset + index - 12, 2):le_uint()
  index = index + sesm_packet_length - 10

  return index
end

-- Display: Refresh Response Message
miax_miaxoptions_mpf_mach_v1_1.refresh_response_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Refresh Response Message
miax_miaxoptions_mpf_mach_v1_1.refresh_response_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence Number: BinaryU
  index, sequence_number = miax_miaxoptions_mpf_mach_v1_1.sequence_number.dissect(buffer, index, packet, parent)

  -- Dependency element: Sesm Packet Length
  local sesm_packet_length = buffer(offset - 4, 2):le_uint()

  -- Runtime Size Of: Application Message
  local size_of_application_message = sesm_packet_length - 10

  -- Application Message: Struct of 2 fields
  index, application_message = miax_miaxoptions_mpf_mach_v1_1.application_message.dissect(buffer, index, packet, parent, size_of_application_message)

  return index
end

-- Dissect: Refresh Response Message
miax_miaxoptions_mpf_mach_v1_1.refresh_response_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_mpf_mach_v1_1.fields.refresh_response_message, buffer(offset, 0))
    local index = miax_miaxoptions_mpf_mach_v1_1.refresh_response_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_mpf_mach_v1_1.refresh_response_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_mpf_mach_v1_1.refresh_response_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Refresh Data: Branch

miax_miaxoptions_mpf_mach_v1_1.refresh_data = {}

-- Dissect: Refresh Data
miax_miaxoptions_mpf_mach_v1_1.refresh_data.dissect = function(buffer, offset, packet, parent, sesm_packet_length)
  -- Dissect Refresh Response Message
  if sesm_packet_length > 3 then
    return miax_miaxoptions_mpf_mach_v1_1.refresh_response_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Refresh Request Message
  if sesm_packet_length == 3 then
    return miax_miaxoptions_mpf_mach_v1_1.refresh_request_message.dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Refresh Message: A Refresh Request from the firm or a Refresh Response from the exchange

miax_miaxoptions_mpf_mach_v1_1.refresh_message = {}

-- Calculate size of: Refresh Message
miax_miaxoptions_mpf_mach_v1_1.refresh_message.size = function(buffer, offset)
  local index = 0

  -- Calculate runtime size of Refresh Data field
  local refresh_data_offset = offset + index
  local refresh_data_type = buffer(refresh_data_offset - 4, 2):le_uint()
  index = index + miax_miaxoptions_mpf_mach_v1_1.refresh_data.size(buffer, refresh_data_offset, refresh_data_type)

  return index
end

-- Display: Refresh Message
miax_miaxoptions_mpf_mach_v1_1.refresh_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Refresh Message
miax_miaxoptions_mpf_mach_v1_1.refresh_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Dependency element: Sesm Packet Length
  local sesm_packet_length = buffer(offset - 4, 2):le_uint()

  -- Refresh Data: Runtime Type with 2 branches
  index = miax_miaxoptions_mpf_mach_v1_1.refresh_data.dissect(buffer, index, packet, parent, sesm_packet_length)

  return index
end

-- Dissect: Refresh Message
miax_miaxoptions_mpf_mach_v1_1.refresh_message.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_mpf_mach_v1_1.fields.refresh_message, buffer(offset, 0))
    local index = miax_miaxoptions_mpf_mach_v1_1.refresh_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    if length == 0 then
      parent:set_hidden(true)
    end
    local display = miax_miaxoptions_mpf_mach_v1_1.refresh_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_mpf_mach_v1_1.refresh_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- End Of Refresh Notification Message: Sent by MIAX Options over the MPF Retransmission Interface
-- (SesM Unsequenced Data Packet) when the refresh response is complete.

miax_miaxoptions_mpf_mach_v1_1.end_of_refresh_notification_message = {}

-- Size: End Of Refresh Notification Message
miax_miaxoptions_mpf_mach_v1_1.end_of_refresh_notification_message.size =
  miax_miaxoptions_mpf_mach_v1_1.refresh_message_type.size

-- Display: End Of Refresh Notification Message
miax_miaxoptions_mpf_mach_v1_1.end_of_refresh_notification_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: End Of Refresh Notification Message
miax_miaxoptions_mpf_mach_v1_1.end_of_refresh_notification_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Refresh Message Type: Alphanumeric
  index, refresh_message_type = miax_miaxoptions_mpf_mach_v1_1.refresh_message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: End Of Refresh Notification Message
miax_miaxoptions_mpf_mach_v1_1.end_of_refresh_notification_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_mpf_mach_v1_1.fields.end_of_refresh_notification_message, buffer(offset, 0))
    local index = miax_miaxoptions_mpf_mach_v1_1.end_of_refresh_notification_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_mpf_mach_v1_1.end_of_refresh_notification_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_mpf_mach_v1_1.end_of_refresh_notification_message.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Unsequenced Message: Branch

miax_miaxoptions_mpf_mach_v1_1.unsequenced_message = {}

-- Dispatch: Unsequenced Message
miax_miaxoptions_mpf_mach_v1_1.unsequenced_message.dispatch = {
  ["E"] = miax_miaxoptions_mpf_mach_v1_1.end_of_refresh_notification_message.dissect,
  ["R"] = miax_miaxoptions_mpf_mach_v1_1.refresh_message.dissect,
}

-- Dissect: Unsequenced Message
miax_miaxoptions_mpf_mach_v1_1.unsequenced_message.dissect = function(buffer, offset, packet, parent, unsequenced_message_type)
  local dissect = miax_miaxoptions_mpf_mach_v1_1.unsequenced_message.dispatch[unsequenced_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Unsequenced Data Packet: Each unsequenced data packet carries one unsequenced message from the
-- higher-level protocol

miax_miaxoptions_mpf_mach_v1_1.unsequenced_data_packet = {}

-- Read runtime size of: Unsequenced Data Packet
miax_miaxoptions_mpf_mach_v1_1.unsequenced_data_packet.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Sesm Packet Length
  local sesm_packet_length = buffer(offset - 3, 2):le_uint()

  return sesm_packet_length - 1
end

-- Display: Unsequenced Data Packet
miax_miaxoptions_mpf_mach_v1_1.unsequenced_data_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Unsequenced Data Packet
miax_miaxoptions_mpf_mach_v1_1.unsequenced_data_packet.fields = function(buffer, offset, packet, parent, size_of_unsequenced_data_packet)
  local index = offset

  -- Unsequenced Message Type: 1 Byte Ascii String Enum with 2 values
  index, unsequenced_message_type = miax_miaxoptions_mpf_mach_v1_1.unsequenced_message_type.dissect(buffer, index, packet, parent)

  -- Unsequenced Message: Runtime Type with 2 branches
  index = miax_miaxoptions_mpf_mach_v1_1.unsequenced_message.dissect(buffer, index, packet, parent, unsequenced_message_type)

  return index
end

-- Dissect: Unsequenced Data Packet
miax_miaxoptions_mpf_mach_v1_1.unsequenced_data_packet.dissect = function(buffer, offset, packet, parent, size_of_unsequenced_data_packet)
  local size_of_unsequenced_data_packet = miax_miaxoptions_mpf_mach_v1_1.unsequenced_data_packet.size(buffer, offset)
  local index = offset + size_of_unsequenced_data_packet

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_miax_miaxoptions_mpf_mach_v1_1.fields.unsequenced_data_packet, buffer(offset, 0))
    local current = miax_miaxoptions_mpf_mach_v1_1.unsequenced_data_packet.fields(buffer, offset, packet, parent, size_of_unsequenced_data_packet)
    tree.set_len(parent, size_of_unsequenced_data_packet)
    local display = miax_miaxoptions_mpf_mach_v1_1.unsequenced_data_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    miax_miaxoptions_mpf_mach_v1_1.unsequenced_data_packet.fields(buffer, offset, packet, parent, size_of_unsequenced_data_packet)

    return index
  end
end

-----------------------------------------------------------------------
-- Sequenced Data Packet: The Server application can choose to use Sequenced data packets to send
-- all messages that must be recoverable by the client in case of a connection loss

miax_miaxoptions_mpf_mach_v1_1.sequenced_data_packet = {}

-- Read runtime size of: Sequenced Data Packet
miax_miaxoptions_mpf_mach_v1_1.sequenced_data_packet.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Sesm Packet Length
  local sesm_packet_length = buffer(offset - 3, 2):le_uint()

  return sesm_packet_length - 1
end

-- Display: Sequenced Data Packet
miax_miaxoptions_mpf_mach_v1_1.sequenced_data_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sequenced Data Packet
miax_miaxoptions_mpf_mach_v1_1.sequenced_data_packet.fields = function(buffer, offset, packet, parent, size_of_sequenced_data_packet)
  local index = offset

  -- Sequence Number: BinaryU
  index, sequence_number = miax_miaxoptions_mpf_mach_v1_1.sequence_number.dissect(buffer, index, packet, parent)

  -- Sequenced Message Type: 1 Byte Ascii String
  index, sequenced_message_type = miax_miaxoptions_mpf_mach_v1_1.sequenced_message_type.dissect(buffer, index, packet, parent)

  -- Sequenced Message
  index, sequenced_message = miax_miaxoptions_mpf_mach_v1_1.sequenced_message.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Sequenced Data Packet
miax_miaxoptions_mpf_mach_v1_1.sequenced_data_packet.dissect = function(buffer, offset, packet, parent, size_of_sequenced_data_packet)
  local size_of_sequenced_data_packet = miax_miaxoptions_mpf_mach_v1_1.sequenced_data_packet.size(buffer, offset)
  local index = offset + size_of_sequenced_data_packet

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_miax_miaxoptions_mpf_mach_v1_1.fields.sequenced_data_packet, buffer(offset, 0))
    local current = miax_miaxoptions_mpf_mach_v1_1.sequenced_data_packet.fields(buffer, offset, packet, parent, size_of_sequenced_data_packet)
    tree.set_len(parent, size_of_sequenced_data_packet)
    local display = miax_miaxoptions_mpf_mach_v1_1.sequenced_data_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    miax_miaxoptions_mpf_mach_v1_1.sequenced_data_packet.fields(buffer, offset, packet, parent, size_of_sequenced_data_packet)

    return index
  end
end

-----------------------------------------------------------------------
-- Sesm Payload: Branch

miax_miaxoptions_mpf_mach_v1_1.sesm_payload = {}

-- Dispatch: Sesm Payload
miax_miaxoptions_mpf_mach_v1_1.sesm_payload.dispatch = {
  ["S"] = miax_miaxoptions_mpf_mach_v1_1.sequenced_data_packet.dissect,
  ["U"] = miax_miaxoptions_mpf_mach_v1_1.unsequenced_data_packet.dissect,
  ["L"] = miax_miaxoptions_mpf_mach_v1_1.login_request.dissect,
  ["R"] = miax_miaxoptions_mpf_mach_v1_1.login_response.dissect,
  ["C"] = miax_miaxoptions_mpf_mach_v1_1.synchronization_complete.dissect,
  ["A"] = miax_miaxoptions_mpf_mach_v1_1.retransmission_request.dissect,
  ["X"] = miax_miaxoptions_mpf_mach_v1_1.logout_request.dissect,
  ["G"] = miax_miaxoptions_mpf_mach_v1_1.goodbye_packet.dissect,
  ["E"] = miax_miaxoptions_mpf_mach_v1_1.sesm_end_of_session.dissect,
  ["0"] = miax_miaxoptions_mpf_mach_v1_1.server_heartbeat.dissect,
  ["1"] = miax_miaxoptions_mpf_mach_v1_1.client_heartbeat.dissect,
  ["T"] = miax_miaxoptions_mpf_mach_v1_1.test_packet.dissect,
}

-- Dissect: Sesm Payload
miax_miaxoptions_mpf_mach_v1_1.sesm_payload.dissect = function(buffer, offset, packet, parent, sesm_packet_type)
  local dissect = miax_miaxoptions_mpf_mach_v1_1.sesm_payload.dispatch[sesm_packet_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Sesm Packet Header

miax_miaxoptions_mpf_mach_v1_1.sesm_packet_header = {}

-- Size: Sesm Packet Header
miax_miaxoptions_mpf_mach_v1_1.sesm_packet_header.size =
  miax_miaxoptions_mpf_mach_v1_1.sesm_packet_length.size + 
  miax_miaxoptions_mpf_mach_v1_1.sesm_packet_type.size

-- Display: Sesm Packet Header
miax_miaxoptions_mpf_mach_v1_1.sesm_packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sesm Packet Header
miax_miaxoptions_mpf_mach_v1_1.sesm_packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sesm Packet Length: 2 Byte Unsigned Fixed Width Integer
  index, sesm_packet_length = miax_miaxoptions_mpf_mach_v1_1.sesm_packet_length.dissect(buffer, index, packet, parent)

  -- Sesm Packet Type: 1 Byte Ascii String Enum with 12 values
  index, sesm_packet_type = miax_miaxoptions_mpf_mach_v1_1.sesm_packet_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Sesm Packet Header
miax_miaxoptions_mpf_mach_v1_1.sesm_packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_mpf_mach_v1_1.fields.sesm_packet_header, buffer(offset, 0))
    local index = miax_miaxoptions_mpf_mach_v1_1.sesm_packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_mpf_mach_v1_1.sesm_packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_mpf_mach_v1_1.sesm_packet_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Sesm Tcp Packet

miax_miaxoptions_mpf_mach_v1_1.sesm_tcp_packet = {}

-- Display: Sesm Tcp Packet
miax_miaxoptions_mpf_mach_v1_1.sesm_tcp_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sesm Tcp Packet
miax_miaxoptions_mpf_mach_v1_1.sesm_tcp_packet.fields = function(buffer, offset, packet, parent, size_of_sesm_tcp_packet)
  local index = offset

  -- Sesm Packet Header: Struct of 2 fields
  index, sesm_packet_header = miax_miaxoptions_mpf_mach_v1_1.sesm_packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Sesm Packet Type
  local sesm_packet_type = buffer(index - 1, 1):string()

  -- Sesm Payload: Runtime Type with 12 branches
  index = miax_miaxoptions_mpf_mach_v1_1.sesm_payload.dissect(buffer, index, packet, parent, sesm_packet_type)

  return index
end

-- Dissect: Sesm Tcp Packet
miax_miaxoptions_mpf_mach_v1_1.sesm_tcp_packet.dissect = function(buffer, offset, packet, parent, size_of_sesm_tcp_packet)
  local index = offset + size_of_sesm_tcp_packet

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_miax_miaxoptions_mpf_mach_v1_1.fields.sesm_tcp_packet, buffer(offset, 0))
    local decoded, failure = pcall(miax_miaxoptions_mpf_mach_v1_1.sesm_tcp_packet.fields, bounded, offset, packet, parent, size_of_sesm_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_miax_miaxoptions_mpf_mach_v1_1.experts.undecoded, "Sesm Tcp Packet does not decode within its "..size_of_sesm_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_miax_miaxoptions_mpf_mach_v1_1.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Sesm Tcp Packet reads "..(failure - offset).." of its "..size_of_sesm_tcp_packet.." bytes")
    end
    tree.set_len(parent, size_of_sesm_tcp_packet)
    local display = miax_miaxoptions_mpf_mach_v1_1.sesm_tcp_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(miax_miaxoptions_mpf_mach_v1_1.sesm_tcp_packet.fields, bounded, offset, packet, parent, size_of_sesm_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_miax_miaxoptions_mpf_mach_v1_1.experts.undecoded, "Sesm Tcp Packet does not decode within its "..size_of_sesm_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_miax_miaxoptions_mpf_mach_v1_1.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Sesm Tcp Packet reads "..(failure - offset).." of its "..size_of_sesm_tcp_packet.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Sesm Tcp Packet
local sesm_tcp_packet_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < miax_miaxoptions_mpf_mach_v1_1.sesm_packet_header.size then
    return -DESEGMENT_ONE_MORE_SEGMENT
  end

  -- Parse runtime size
  local current = buffer(index, 2):le_uint() + 2

  -- Check if enough bytes remain
  if remaining < current then
    return -(current - remaining)
  end

  return remaining, current
end

-----------------------------------------------------------------------
-- Tcp Packet: SesM Packet

miax_miaxoptions_mpf_mach_v1_1.tcp_packet = {}

-- Verify required size of Tcp packet
miax_miaxoptions_mpf_mach_v1_1.tcp_packet.requiredsize = function(buffer)
  return buffer:len() >= miax_miaxoptions_mpf_mach_v1_1.sesm_packet_header.size
end

-- Dissect Tcp Packet
miax_miaxoptions_mpf_mach_v1_1.tcp_packet.dissect = function(buffer, packet, parent)
  -- establish frame context from the conversation's stored values
  local data = miax_miaxoptions_mpf_mach_v1_1.conversation.data(packet)
  if not packet.visited then
    data.seconds.frames[packet.number] = data.seconds.last
  end
  miax_miaxoptions_mpf_mach_v1_1.seconds.current = data.seconds.frames[packet.number]
  miax_miaxoptions_mpf_mach_v1_1.conversation.current = data

  local index = 0

  -- Dependency for Sesm Tcp Packet
  local end_of_payload = buffer:len()

  -- Sesm Tcp Packet: Struct of 2 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_sesm_tcp_packet = sesm_tcp_packet_bytes_remaining(buffer, index, end_of_payload)

    -- Stop where the size cannot hold what it is read from: no frame after it can be found
    if available > 0 and size_of_sesm_tcp_packet < 3 then
      parent:add_proto_expert_info(omi_miax_miaxoptions_mpf_mach_v1_1.experts.sesm_packet_length_too_small, "Sesm Tcp Packet of "..size_of_sesm_tcp_packet.." bytes ends inside its Sesm Packet Header")
      return end_of_payload
    end

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_sesm_tcp_packet):tvb()
      index = miax_miaxoptions_mpf_mach_v1_1.sesm_tcp_packet.dissect(frame, index, packet, parent, size_of_sesm_tcp_packet)
    else
      -- More bytes needed, so set packet information
      packet.desegment_offset = index
      packet.desegment_len = -(available)

      -- Claim the whole buffer: tcp keeps the bytes from desegment_offset for reassembly
      return end_of_payload
    end
  end

  return index
end

-----------------------------------------------------------------------
-- End Of Session: Mach end of session

miax_miaxoptions_mpf_mach_v1_1.end_of_session = {}

-- Display: End Of Session
miax_miaxoptions_mpf_mach_v1_1.end_of_session.display = function(packet, parent, length)
  return "End Of Session"
end


-- Dissect: End Of Session
miax_miaxoptions_mpf_mach_v1_1.end_of_session.dissect = function(buffer, offset, packet, parent)
  local display = miax_miaxoptions_mpf_mach_v1_1.end_of_session.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- Start Of Session: Mach Start of session

miax_miaxoptions_mpf_mach_v1_1.start_of_session = {}

-- Display: Start Of Session
miax_miaxoptions_mpf_mach_v1_1.start_of_session.display = function(packet, parent, length)
  return "Start Of Session"
end


-- Dissect: Start Of Session
miax_miaxoptions_mpf_mach_v1_1.start_of_session.dissect = function(buffer, offset, packet, parent)
  local display = miax_miaxoptions_mpf_mach_v1_1.start_of_session.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- Heartbeat: Mach heartbeat packet

miax_miaxoptions_mpf_mach_v1_1.heartbeat = {}

-- Display: Heartbeat
miax_miaxoptions_mpf_mach_v1_1.heartbeat.display = function(packet, parent, length)
  return "Heartbeat"
end


-- Dissect: Heartbeat
miax_miaxoptions_mpf_mach_v1_1.heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = miax_miaxoptions_mpf_mach_v1_1.heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-----------------------------------------------------------------------
-- Payload: Branch

miax_miaxoptions_mpf_mach_v1_1.payload = {}

-- Dispatch: Payload
miax_miaxoptions_mpf_mach_v1_1.payload.dispatch = {
  [0] = miax_miaxoptions_mpf_mach_v1_1.heartbeat.dissect,
  [1] = miax_miaxoptions_mpf_mach_v1_1.start_of_session.dissect,
  [2] = miax_miaxoptions_mpf_mach_v1_1.end_of_session.dissect,
  [3] = miax_miaxoptions_mpf_mach_v1_1.application_message.dissect,
}

-- Dissect: Payload
miax_miaxoptions_mpf_mach_v1_1.payload.dissect = function(buffer, offset, packet, parent, packet_type)
  local dissect = miax_miaxoptions_mpf_mach_v1_1.payload.dispatch[packet_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-----------------------------------------------------------------------
-- Mach Packet Header: Mach packet header (12 bytes)

miax_miaxoptions_mpf_mach_v1_1.mach_packet_header = {}

-- Size: Mach Packet Header
miax_miaxoptions_mpf_mach_v1_1.mach_packet_header.size =
  miax_miaxoptions_mpf_mach_v1_1.sequence_number.size + 
  miax_miaxoptions_mpf_mach_v1_1.packet_length.size + 
  miax_miaxoptions_mpf_mach_v1_1.packet_type.size + 
  miax_miaxoptions_mpf_mach_v1_1.session_number.size

-- Display: Mach Packet Header
miax_miaxoptions_mpf_mach_v1_1.mach_packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mach Packet Header
miax_miaxoptions_mpf_mach_v1_1.mach_packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence Number: BinaryU
  index, sequence_number = miax_miaxoptions_mpf_mach_v1_1.sequence_number.dissect(buffer, index, packet, parent)

  -- Packet Length: 2 Byte Unsigned Fixed Width Integer
  index, packet_length = miax_miaxoptions_mpf_mach_v1_1.packet_length.dissect(buffer, index, packet, parent)

  -- Packet Type: 1 Byte Unsigned Fixed Width Integer Enum with 4 values
  index, packet_type = miax_miaxoptions_mpf_mach_v1_1.packet_type.dissect(buffer, index, packet, parent)

  -- Session Number: 1 Byte Unsigned Fixed Width Integer
  index, session_number = miax_miaxoptions_mpf_mach_v1_1.session_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Mach Packet Header
miax_miaxoptions_mpf_mach_v1_1.mach_packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_miax_miaxoptions_mpf_mach_v1_1.fields.mach_packet_header, buffer(offset, 0))
    local index = miax_miaxoptions_mpf_mach_v1_1.mach_packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = miax_miaxoptions_mpf_mach_v1_1.mach_packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return miax_miaxoptions_mpf_mach_v1_1.mach_packet_header.fields(buffer, offset, packet, parent)
  end
end

-----------------------------------------------------------------------
-- Mach Message

miax_miaxoptions_mpf_mach_v1_1.mach_message = {}

-- Display: Mach Message
miax_miaxoptions_mpf_mach_v1_1.mach_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Mach Message
miax_miaxoptions_mpf_mach_v1_1.mach_message.fields = function(buffer, offset, packet, parent, size_of_mach_message)
  local index = offset

  -- Mach Packet Header: Struct of 4 fields
  index, mach_packet_header = miax_miaxoptions_mpf_mach_v1_1.mach_packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Packet Type
  local packet_type = buffer(index - 2, 1):uint()

  -- Payload: Runtime Type with 4 branches
  index = miax_miaxoptions_mpf_mach_v1_1.payload.dissect(buffer, index, packet, parent, packet_type)

  return index
end

-- Dissect: Mach Message
miax_miaxoptions_mpf_mach_v1_1.mach_message.dissect = function(buffer, offset, packet, parent, size_of_mach_message)
  local index = offset + size_of_mach_message

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_miax_miaxoptions_mpf_mach_v1_1.fields.mach_message, buffer(offset, 0))
    local decoded, failure = pcall(miax_miaxoptions_mpf_mach_v1_1.mach_message.fields, bounded, offset, packet, parent, size_of_mach_message)
    if not decoded then
      undecoded(failure, parent, omi_miax_miaxoptions_mpf_mach_v1_1.experts.undecoded, "Mach Message does not decode within its "..size_of_mach_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_miax_miaxoptions_mpf_mach_v1_1.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Mach Message reads "..(failure - offset).." of its "..size_of_mach_message.." bytes")
    end
    tree.set_len(parent, size_of_mach_message)
    local display = miax_miaxoptions_mpf_mach_v1_1.mach_message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(miax_miaxoptions_mpf_mach_v1_1.mach_message.fields, bounded, offset, packet, parent, size_of_mach_message)
    if not decoded then
      undecoded(failure, parent, omi_miax_miaxoptions_mpf_mach_v1_1.experts.undecoded, "Mach Message does not decode within its "..size_of_mach_message.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_miax_miaxoptions_mpf_mach_v1_1.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Mach Message reads "..(failure - offset).." of its "..size_of_mach_message.." bytes")
    end

    return index
  end
end

-----------------------------------------------------------------------
-- Udp Packet

miax_miaxoptions_mpf_mach_v1_1.udp_packet = {}

-- Verify required size of Udp packet
miax_miaxoptions_mpf_mach_v1_1.udp_packet.requiredsize = function(buffer)
  return buffer:len() >= miax_miaxoptions_mpf_mach_v1_1.mach_packet_header.size
end

-- Dissect Udp Packet
miax_miaxoptions_mpf_mach_v1_1.udp_packet.dissect = function(buffer, packet, parent)
  -- establish frame context from the conversation's stored values
  local data = miax_miaxoptions_mpf_mach_v1_1.conversation.data(packet)
  if not packet.visited then
    data.seconds.frames[packet.number] = data.seconds.last
  end
  miax_miaxoptions_mpf_mach_v1_1.seconds.current = data.seconds.frames[packet.number]
  miax_miaxoptions_mpf_mach_v1_1.conversation.current = data

  local index = 0

  -- Dependency for Mach Message
  local end_of_payload = buffer:len()

  -- Mach Message: Struct of 2 fields
  local message_index = 0
  while index < end_of_payload do
    message_index = message_index + 1
    local start_of_entry = index

    -- Stop where the payload ends inside the next size
    if index + 8 + 2 > end_of_payload then
      parent:add_proto_expert_info(omi_miax_miaxoptions_mpf_mach_v1_1.experts.undecoded, "Packet Length runs past the end of the payload")
      break
    end

    -- Dependency element: Packet Length
    local packet_length = buffer(index + 8, 2):le_uint()

    -- Stop where the size cannot hold what it is read from
    if packet_length < 12 then
      parent:add_proto_expert_info(omi_miax_miaxoptions_mpf_mach_v1_1.experts.packet_length_too_small, "Mach Message of "..packet_length.." bytes ends inside its Mach Packet Header")
      break
    end

    -- Runtime Size Of: Mach Message
    index, mach_message = miax_miaxoptions_mpf_mach_v1_1.mach_message.dissect(buffer, index, packet, parent, packet_length)

    -- Stop where the entry read nothing, which would never reach the end
    if index <= start_of_entry then
      break
    end
  end

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_miax_miaxoptions_mpf_mach_v1_1.init()
  miax_miaxoptions_mpf_mach_v1_1.seconds.current = nil
  miax_miaxoptions_mpf_mach_v1_1.conversation.current = nil
  miax_miaxoptions_mpf_mach_v1_1.conversation.flows = {}
end

-- Dissector for Miax MiaxOptions Mpf Mach 1.1
function omi_miax_miaxoptions_mpf_mach_v1_1.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_miax_miaxoptions_mpf_mach_v1_1.name

  if packet.port_type == 3 then
    -- Dissect protocol
    local protocol = tree.add(parent, omi_miax_miaxoptions_mpf_mach_v1_1, buffer(), omi_miax_miaxoptions_mpf_mach_v1_1.description, "("..buffer:len().." Bytes)")
    return miax_miaxoptions_mpf_mach_v1_1.udp_packet.dissect(buffer, packet, protocol)
  end

  if packet.port_type == 2 then
    -- Dissect protocol
    local protocol = tree.add(parent, omi_miax_miaxoptions_mpf_mach_v1_1, buffer(), omi_miax_miaxoptions_mpf_mach_v1_1.description, "("..buffer:len().." Bytes)")
    return miax_miaxoptions_mpf_mach_v1_1.tcp_packet.dissect(buffer, packet, protocol)
  end
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Udp Packet: would its message dispatch accept this frame?
miax_miaxoptions_mpf_mach_v1_1.udp_packet.fingerprint = function(buffer)
  if buffer:len() < 11 then
    return false
  end

  local packet_type = buffer(10, 1):uint()

  -- Heartbeat
  if packet_type == 0 then
    return true
  end

  -- Start Of Session
  if packet_type == 1 then
    return true
  end

  -- End Of Session
  if packet_type == 2 then
    return true
  end

  -- Application Message
  if packet_type == 3 then
    return true
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Miax MiaxOptions Mpf Mach 1.1 (Udp)
local function omi_miax_miaxoptions_mpf_mach_v1_1_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not miax_miaxoptions_mpf_mach_v1_1.udp_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this udp udp packet message dispatch
  if not miax_miaxoptions_mpf_mach_v1_1.udp_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_miax_miaxoptions_mpf_mach_v1_1
  omi_miax_miaxoptions_mpf_mach_v1_1.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Miax MiaxOptions Mpf Mach 1.1 (Tcp)
local function omi_miax_miaxoptions_mpf_mach_v1_1_tcp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not miax_miaxoptions_mpf_mach_v1_1.tcp_packet.requiredsize(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_miax_miaxoptions_mpf_mach_v1_1
  omi_miax_miaxoptions_mpf_mach_v1_1.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristics for Miax MiaxOptions Mpf Mach 1.1
omi_miax_miaxoptions_mpf_mach_v1_1:register_heuristic("udp", omi_miax_miaxoptions_mpf_mach_v1_1_udp_heuristic)
omi_miax_miaxoptions_mpf_mach_v1_1:register_heuristic("tcp", omi_miax_miaxoptions_mpf_mach_v1_1_tcp_heuristic)

-- Register Miax MiaxOptions Mpf Mach 1.1 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_miax_miaxoptions_mpf_mach_v1_1)

-- Register Miax MiaxOptions Mpf Mach 1.1 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_miax_miaxoptions_mpf_mach_v1_1)
